//! The backend against a fake Dropbox: the calls it makes, answered as the
//! real API answered them in the spike (docs/design/sync.md, Dropbox).

use std::collections::{BTreeMap, HashMap, HashSet};
use std::io::{BufRead, BufReader, Read, Write};
use std::net::{Ipv4Addr, TcpListener, TcpStream};
use std::sync::{Arc, Mutex};

use shellwing_vault::{FolderState, MemoryKeys, Vault};

use super::*;

const ACCOUNT: &str = "dbid:AAAAfake";

#[derive(Clone)]
struct FakeFile {
    rev: String,
    data: Vec<u8>,
}

/// Dropbox, as far as the backend knows it, in memory.
struct Fake {
    /// By path in the app folder, lower case: `records/a.sw`.
    files: BTreeMap<String, FakeFile>,
    /// The last rev of each file deleted: an `update` over it writes it
    /// again, as Dropbox does.
    deleted: HashMap<String, String>,
    /// What changed, oldest first: number, path.
    log: Vec<(u64, String)>,
    counter: u64,
    /// Upload sessions sent, not committed yet.
    sessions: HashMap<String, Vec<u8>>,
    /// The access tokens given.
    valid_access: HashSet<String>,
    /// The refresh tokens that work: Dropbox's stay as they are.
    valid_refresh: HashSet<String>,
    account: String,
    granted: String,
    /// Answer 429 `too_many_write_operations` to this many writes.
    busy: usize,
    /// Cursors older than this are `reset`.
    reset_before: u64,
    requests: Vec<String>,
    /// The longpoll asks to wait this long before the next, once.
    backoff: Option<u64>,
}

impl Fake {
    fn new() -> Fake {
        Fake {
            files: BTreeMap::new(),
            deleted: HashMap::new(),
            log: Vec::new(),
            counter: 0,
            sessions: HashMap::new(),
            valid_access: HashSet::new(),
            valid_refresh: HashSet::from(["refresh-1".into(), "refresh-2".into()]),
            account: ACCOUNT.into(),
            granted: "account_info.read files.content.read files.content.write files.metadata.read"
                .into(),
            busy: 0,
            reset_before: 0,
            requests: Vec::new(),
            backoff: None,
        }
    }

    fn next(&mut self) -> u64 {
        self.counter += 1;
        self.counter
    }

    /// Puts a file there as another device would.
    fn put(&mut self, name: &str, data: &[u8]) -> String {
        let n = self.next();
        let rev = format!("{n:015x}");
        self.files.insert(
            name.into(),
            FakeFile {
                rev: rev.clone(),
                data: data.to_vec(),
            },
        );
        self.deleted.remove(name);
        self.log.push((n, name.into()));
        rev
    }

    fn remove(&mut self, name: &str) {
        if let Some(f) = self.files.remove(name) {
            self.deleted.insert(name.into(), f.rev);
            let n = self.next();
            self.log.push((n, name.into()));
        }
    }

    fn metadata(name: &str, f: &FakeFile) -> Value {
        json!({
            ".tag": "file", "name": name.rsplit('/').next(),
            "path_lower": format!("/{name}"), "path_display": format!("/{name}"),
            "rev": f.rev, "size": f.data.len(),
        })
    }

    /// A commit of `data` to `path` in `mode`, as an upload or a batch
    /// entry: the file's metadata, or the error's summary.
    fn commit(&mut self, path: &str, mode: &Value, data: &[u8]) -> Result<Value, String> {
        let name = path.trim_start_matches('/').to_lowercase();
        let tag = mode
            .as_str()
            .or_else(|| mode.get(".tag").and_then(Value::as_str))
            .unwrap_or("add");
        match tag {
            "add" => {
                if let Some(f) = self.files.get(&name) {
                    // The same bytes: nothing changes.
                    if f.data == data {
                        return Ok(Fake::metadata(&name, f));
                    }
                    return Err("path/conflict/file/".into());
                }
            }
            "update" => {
                let wanted = mode.get("update").and_then(Value::as_str).unwrap_or("");
                let now = self
                    .files
                    .get(&name)
                    .map(|f| f.rev.clone())
                    .or_else(|| self.deleted.get(&name).cloned());
                if now.as_deref() != Some(wanted) {
                    return Err("path/conflict/file/".into());
                }
            }
            "overwrite" => {}
            other => panic!("mode {other}"),
        }
        self.put(&name, data);
        Ok(Fake::metadata(&name, &self.files[&name]))
    }
}

struct Http {
    path: String,
    headers: HashMap<String, String>,
    body: Vec<u8>,
}

fn read_request(stream: &mut TcpStream) -> Option<Http> {
    let mut reader = BufReader::new(stream.try_clone().ok()?);
    let mut line = String::new();
    reader.read_line(&mut line).ok()?;
    let mut parts = line.split_whitespace();
    let (method, target) = (parts.next()?.to_string(), parts.next()?.to_string());
    assert_eq!(method, "POST", "Dropbox's calls are all POST");
    let mut headers = HashMap::new();
    loop {
        let mut header = String::new();
        reader.read_line(&mut header).ok()?;
        let header = header.trim();
        if header.is_empty() {
            break;
        }
        let (k, v) = header.split_once(':')?;
        headers.insert(k.to_lowercase(), v.trim().to_string());
    }
    let size: usize = headers
        .get("content-length")
        .and_then(|v| v.parse().ok())
        .unwrap_or(0);
    let mut body = vec![0; size];
    reader.read_exact(&mut body).ok()?;
    Some(Http {
        path: target,
        headers,
        body,
    })
}

fn form(body: &[u8]) -> HashMap<String, String> {
    String::from_utf8_lossy(body)
        .split('&')
        .filter_map(|p| p.split_once('='))
        .map(|(k, v)| (k.to_string(), crate::server::query_decoded(v)))
        .collect()
}

fn reply_with(stream: &mut TcpStream, status: u16, extra: &str, body: &[u8]) {
    let head = format!(
        "HTTP/1.1 {status} X\r\nContent-Length: {}\r\nContent-Type: application/json\r\n{extra}Connection: close\r\n\r\n",
        body.len()
    );
    let _ = stream.write_all(head.as_bytes());
    let _ = stream.write_all(body);
}

fn reply_json(stream: &mut TcpStream, status: u16, value: Value) {
    reply_with(stream, status, "", value.to_string().as_bytes());
}

fn error(stream: &mut TcpStream, status: u16, summary: &str) {
    reply_json(
        stream,
        status,
        json!({ "error_summary": summary, "error": {} }),
    );
}

fn serve(fake: &Mutex<Fake>, stream: &mut TcpStream) {
    let Some(r) = read_request(stream) else {
        return;
    };
    if r.path == "/2/files/list_folder/longpoll" {
        return longpoll(fake, stream, &r.body);
    }
    let mut f = fake.lock().expect("fake");
    f.requests.push(r.path.clone());
    if r.path == "/oauth2/token" {
        let fields = form(&r.body);
        assert!(!fields.contains_key("client_secret"), "a public client");
        match fields.get("grant_type").map(String::as_str) {
            Some("authorization_code") => {
                assert!(fields.contains_key("code_verifier"), "PKCE");
                let redirect = fields.get("redirect_uri").cloned().unwrap_or_default();
                assert!(
                    (redirect.starts_with("http://localhost:") && redirect.ends_with('/'))
                        || redirect == APP_REDIRECT,
                    "as registered: {redirect}"
                );
            }
            Some("refresh_token") => {
                let token = fields.get("refresh_token").cloned().unwrap_or_default();
                if !f.valid_refresh.contains(&token) {
                    return reply_json(stream, 400, json!({ "error": "invalid_grant" }));
                }
            }
            _ => return reply_json(stream, 400, json!({ "error": "unsupported_grant_type" })),
        }
        let n = f.next();
        let access = format!("access-{n}");
        f.valid_access.insert(access.clone());
        let mut body = json!({
            "access_token": access, "token_type": "bearer", "expires_in": 14400,
            "scope": f.granted, "account_id": f.account,
        });
        if fields.get("grant_type").map(String::as_str) == Some("authorization_code") {
            body["refresh_token"] = json!("refresh-1");
        }
        return reply_json(stream, 200, body);
    }
    let bearer = r
        .headers
        .get("authorization")
        .and_then(|a| a.strip_prefix("Bearer "))
        .unwrap_or_default()
        .to_string();
    if !f.valid_access.contains(&bearer) {
        return error(stream, 401, "expired_access_token/");
    }
    let arg: Value = r
        .headers
        .get("dropbox-api-arg")
        .map(|a| serde_json::from_str(a).expect("an argument of JSON"))
        .unwrap_or(Value::Null);
    let body: Value =
        if r.headers.get("content-type").map(String::as_str) == Some("application/json") {
            serde_json::from_slice(&r.body).expect("a body of JSON")
        } else {
            Value::Null
        };
    let writes = [
        "/2/files/upload",
        "/2/files/upload_session/finish_batch_v2",
        "/2/files/delete_v2",
    ];
    if writes.contains(&r.path.as_str()) && f.busy > 0 {
        f.busy -= 1;
        return reply_with(
            stream,
            429,
            "Retry-After: 0\r\n",
            json!({ "error_summary": "too_many_write_operations/" })
                .to_string()
                .as_bytes(),
        );
    }
    match r.path.as_str() {
        "/2/users/get_current_account" => {
            assert_eq!(body, Value::Null);
            let me = json!({ "account_id": f.account, "email": "me@example.com" });
            reply_json(stream, 200, me)
        }
        "/2/auth/token/revoke" => {
            f.valid_refresh.clear();
            f.valid_access.clear();
            reply_json(stream, 200, Value::Null)
        }
        "/2/files/list_folder/get_latest_cursor" => {
            assert_eq!(body["recursive"], json!(true));
            reply_json(stream, 200, json!({ "cursor": format!("{}:0", f.counter) }))
        }
        "/2/files/list_folder" => {
            assert_eq!(body["recursive"], json!(true));
            let entries: Vec<Value> = f
                .files
                .iter()
                .map(|(name, file)| Fake::metadata(name, file))
                .collect();
            // Pages of two, to be gone through.
            let more = entries.len() > 2;
            let first: Vec<Value> = entries.iter().take(2).cloned().collect();
            let cursor = format!("{}:{}", f.counter, if more { 2 } else { 0 });
            reply_json(
                stream,
                200,
                json!({ "entries": first, "cursor": cursor, "has_more": more }),
            )
        }
        "/2/files/list_folder/continue" => {
            let cursor = body["cursor"].as_str().unwrap_or_default();
            let (from, skip) = cursor.split_once(':').unwrap_or((cursor, "0"));
            let from: u64 = from.parse().unwrap_or(0);
            let skip: usize = skip.parse().unwrap_or(0);
            if from < f.reset_before {
                return error(stream, 409, "reset/");
            }
            if skip > 0 {
                // The rest of a first listing.
                let entries: Vec<Value> = f
                    .files
                    .iter()
                    .skip(skip)
                    .map(|(n, file)| Fake::metadata(n, file))
                    .collect();
                return reply_json(
                    stream,
                    200,
                    json!({ "entries": entries, "cursor": format!("{from}:0"), "has_more": false }),
                );
            }
            let mut changed: BTreeMap<String, ()> = BTreeMap::new();
            for (n, name) in &f.log {
                if *n > from {
                    changed.insert(name.clone(), ());
                }
            }
            let entries: Vec<Value> = changed
                .keys()
                .map(|name| match f.files.get(name) {
                    Some(file) => Fake::metadata(name, file),
                    None => json!({ ".tag": "deleted", "path_lower": format!("/{name}") }),
                })
                .collect();
            let cursor = format!("{}:0", f.counter);
            reply_json(
                stream,
                200,
                json!({ "entries": entries, "cursor": cursor, "has_more": false }),
            )
        }
        "/2/files/get_metadata" => {
            let name = body["path"]
                .as_str()
                .unwrap_or_default()
                .trim_start_matches('/');
            match f.files.get(name) {
                Some(file) => reply_json(stream, 200, Fake::metadata(name, file)),
                None => error(stream, 409, "path/not_found/"),
            }
        }
        "/2/files/download" => {
            let name = arg["path"]
                .as_str()
                .unwrap_or_default()
                .trim_start_matches('/');
            match f.files.get(name) {
                Some(file) => {
                    let result = format!("Dropbox-API-Result: {}\r\n", Fake::metadata(name, file));
                    let data = file.data.clone();
                    reply_with(stream, 200, &result, &data)
                }
                None => error(stream, 409, "path/not_found/"),
            }
        }
        "/2/files/upload" => {
            assert_eq!(arg["autorename"], json!(false));
            let path = arg["path"].as_str().unwrap_or_default().to_string();
            match f.commit(&path, &arg["mode"], &r.body) {
                Ok(meta) => reply_json(stream, 200, meta),
                Err(summary) => error(stream, 409, &summary),
            }
        }
        "/2/files/upload_session/start" => {
            assert_eq!(arg["close"], json!(true));
            let n = f.next();
            let id = format!("session-{n}");
            f.sessions.insert(id.clone(), r.body.clone());
            reply_json(stream, 200, json!({ "session_id": id }))
        }
        "/2/files/upload_session/finish_batch_v2" => {
            let mut answers = Vec::new();
            for entry in body["entries"].as_array().expect("entries") {
                let id = entry["cursor"]["session_id"].as_str().unwrap_or_default();
                let data = f.sessions.remove(id).expect("a session sent");
                assert_eq!(entry["cursor"]["offset"], json!(data.len()));
                let commit = &entry["commit"];
                let path = commit["path"].as_str().unwrap_or_default().to_string();
                answers.push(match f.commit(&path, &commit["mode"], &data) {
                    Ok(mut meta) => {
                        meta[".tag"] = json!("success");
                        meta
                    }
                    Err(_) => json!({
                        ".tag": "failure",
                        "failure": { ".tag": "path", "path": { ".tag": "conflict", "conflict": { ".tag": "file" } } },
                    }),
                });
            }
            reply_json(stream, 200, json!({ "entries": answers }))
        }
        "/2/files/delete_v2" => {
            let name = body["path"]
                .as_str()
                .unwrap_or_default()
                .trim_start_matches('/');
            match f.files.get(name).cloned() {
                Some(file) => {
                    f.remove(name);
                    reply_json(
                        stream,
                        200,
                        json!({ "metadata": Fake::metadata(name, &file) }),
                    )
                }
                None => error(stream, 409, "path_lookup/not_found/"),
            }
        }
        other => panic!("not a call the fake knows: {other}"),
    }
}

/// The longpoll, as Dropbox's: no token, and an answer once something
/// changed after the cursor, or after a while (seconds at Dropbox; a little
/// here) that nothing did. The fake is not held meanwhile.
fn longpoll(fake: &Mutex<Fake>, stream: &mut TcpStream, body: &[u8]) {
    let body: Value = serde_json::from_slice(body).expect("a body of JSON");
    let cursor = body["cursor"].as_str().unwrap_or_default();
    let from: u64 = cursor
        .split_once(':')
        .map_or(cursor, |(n, _)| n)
        .parse()
        .unwrap_or(0);
    let timeout = body["timeout"].as_u64().unwrap_or(0);
    assert!(
        (30..=480).contains(&timeout),
        "Dropbox takes 30 to 480: {timeout}"
    );
    fake.lock()
        .expect("fake")
        .requests
        .push("/2/files/list_folder/longpoll".into());
    let end = Instant::now() + Duration::from_millis(1500);
    loop {
        {
            let mut f = fake.lock().expect("fake");
            if from < f.reset_before {
                return error(stream, 409, "reset/");
            }
            if f.counter > from || Instant::now() >= end {
                let mut said = json!({ "changes": f.counter > from });
                if let Some(b) = f.backoff.take() {
                    said["backoff"] = json!(b);
                }
                return reply_json(stream, 200, said);
            }
        }
        std::thread::sleep(Duration::from_millis(20));
    }
}

fn fake() -> (Endpoints, Arc<Mutex<Fake>>) {
    let listener = TcpListener::bind((Ipv4Addr::LOCALHOST, 0)).expect("bind");
    let base = format!(
        "http://127.0.0.1:{}",
        listener.local_addr().expect("addr").port()
    );
    let state = Arc::new(Mutex::new(Fake::new()));
    let served = state.clone();
    std::thread::spawn(move || {
        for stream in listener.incoming().flatten() {
            let fake = served.clone();
            std::thread::spawn(move || {
                let mut stream = stream;
                serve(&fake, &mut stream);
            });
        }
    });
    let endpoints = Endpoints {
        auth: format!("{base}/oauth2/authorize"),
        token: format!("{base}/oauth2/token"),
        api: format!("{base}/2"),
        content: format!("{base}/2"),
        notify: format!("{base}/2"),
    };
    (endpoints, state)
}

fn dropbox(endpoints: &Endpoints, token: &str) -> Dropbox {
    Dropbox::open_with(endpoints.clone(), "client", token, ACCOUNT).expect("open")
}

/// Two devices, each holding its own refresh token, as each signed in.
fn devices(endpoints: &Endpoints) -> (Dropbox, Dropbox) {
    (
        dropbox(endpoints, "refresh-1"),
        dropbox(endpoints, "refresh-2"),
    )
}

fn count(fake: &Mutex<Fake>, path: &str) -> usize {
    fake.lock()
        .expect("fake")
        .requests
        .iter()
        .filter(|r| *r == path)
        .count()
}

fn temp(name: &str) -> std::path::PathBuf {
    let dir = std::env::temp_dir().join(format!("shellwing-dropbox-{name}-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).expect("dir");
    dir
}

#[test]
fn two_devices_share_a_vault_through_dropbox() {
    let dir = temp("share");
    let (endpoints, fake) = fake();
    let (here, there) = devices(&endpoints);
    let a = Vault::open(&dir.join("a.db"), &MemoryKeys::default()).expect("a");
    let b = Vault::open(&dir.join("b.db"), &MemoryKeys::default()).expect("b");

    assert!(here.list("records").expect("empty").is_empty());
    assert_eq!(here.read("format.json").expect("none"), None);
    a.set_password("deploy@web", "from-a").expect("save");
    for i in 0..12 {
        a.set_password(&format!("h{i}@web"), "x").expect("save");
    }
    let key = a.start_sync(&here).expect("start").to_string();
    a.sync(&here).expect("sync a");
    assert_eq!(b.folder_state(&there).expect("state"), FolderState::Other);
    b.join(&there, &key).expect("join");
    b.sync(&there).expect("sync b");
    let password = |v: &Vault, h: &str| v.password(h).expect("read").map(|p| p.to_string());
    assert_eq!(password(&b, "deploy@web").as_deref(), Some("from-a"));
    assert_eq!(password(&b, "h11@web").as_deref(), Some("x"));

    b.set_password("deploy@web", "from-b").expect("edit");
    b.sync(&there).expect("sync b");
    a.sync(&here).expect("sync a");
    assert_eq!(password(&a, "deploy@web").as_deref(), Some("from-b"));
    // The records went up committed together, not one upload each.
    assert!(count(&fake, "/2/files/upload_session/finish_batch_v2") >= 1);
    let records = fake
        .lock()
        .expect("fake")
        .files
        .keys()
        .filter(|n| n.starts_with("records/"))
        .count();
    assert!(
        count(&fake, "/2/files/upload") < records,
        "not a request a record"
    );
    let _ = std::fs::remove_dir_all(&dir);
}

#[test]
fn a_write_over_what_another_device_changed_is_refused() {
    let (endpoints, _) = fake();
    let (here, there) = devices(&endpoints);
    assert!(here.replace("records/a.sw", b"one").expect("new"));
    assert_eq!(
        there.read("records/a.sw").expect("read").as_deref(),
        Some(&b"one"[..])
    );
    assert!(there.replace("records/a.sw", b"two").expect("as read"));
    // Here, the file is as this device wrote it: refused, then theirs.
    assert!(!here.replace("records/a.sw", b"three").expect("stale"));
    assert_eq!(
        here.read("records/a.sw").expect("read").as_deref(),
        Some(&b"two"[..])
    );
    assert!(here.replace("records/a.sw", b"three").expect("now as read"));
}

#[test]
fn a_new_name_another_device_made_first_is_refused() {
    let (endpoints, fake) = fake();
    let (here, there) = devices(&endpoints);
    here.list("records").expect("list");
    there.list("records").expect("list");
    assert!(here.replace("records/b.sw", b"here").expect("new"));
    // There, not listed since: a new name, which Dropbox says is taken.
    assert!(!there.replace("records/b.sw", b"there").expect("taken"));
    assert_eq!(
        there.read("records/b.sw").expect("read").as_deref(),
        Some(&b"here"[..])
    );
    assert_eq!(
        fake.lock().expect("fake").files["records/b.sw"].data,
        b"here"
    );
    // A write without condition goes over it.
    there.write("records/c.sw", b"c").expect("write");
    here.write("records/c.sw", b"c2").expect("write over");
    there.list("records").expect("list");
    assert_eq!(
        there.read("records/c.sw").expect("read").as_deref(),
        Some(&b"c2"[..])
    );
}

#[test]
fn a_batch_refuses_each_stale_entry_alone() {
    let (endpoints, fake) = fake();
    let (here, there) = devices(&endpoints);
    assert!(here.replace("records/s.sw", b"s1").expect("new"));
    there.list("records").expect("list");
    assert!(there.replace("records/s.sw", b"s2").expect("there"));
    // Another device made t.sw; here does not know it yet.
    fake.lock().expect("fake").put("records/t.sw", b"theirs");
    let files = vec![
        ("records/s.sw".to_string(), b"stale".to_vec()),
        ("records/t.sw".to_string(), b"mine".to_vec()),
        ("records/u.sw".to_string(), b"new".to_vec()),
    ];
    // Not listed again: as the engine writes right after its listing.
    here.state.lock().expect("state").pulled = Some(Instant::now());
    let answers = here.replace_all(&files).expect("batch");
    assert_eq!(answers, vec![false, false, true]);
    assert_eq!(count(&fake, "/2/files/upload_session/start"), 3);
    // Refused: theirs is read, not what was kept here.
    assert_eq!(
        here.read("records/s.sw").expect("read").as_deref(),
        Some(&b"s2"[..])
    );
    assert_eq!(
        here.read("records/t.sw").expect("read").as_deref(),
        Some(&b"theirs"[..])
    );
    // And written over once read.
    assert_eq!(
        here.replace_all(&files[..2]).expect("again"),
        vec![true, true]
    );
}

#[test]
fn a_name_the_listing_says_is_gone_is_written_as_new() {
    let (endpoints, fake) = fake();
    let (here, there) = devices(&endpoints);
    assert!(here.replace("records/d.sw", b"one").expect("new"));
    there.list("records").expect("list");
    there.remove("records/d.sw").expect("remove");
    assert!(
        !fake
            .lock()
            .expect("fake")
            .files
            .contains_key("records/d.sw")
    );
    // Listed here: gone, so its name is new again.
    assert!(!here.list("records").expect("list").contains(&"d.sw".into()));
    assert_eq!(here.read("records/d.sw").expect("read"), None);
    assert!(here.replace("records/d.sw", b"two").expect("new again"));
    // Made by another device meanwhile: the add is refused, not written over.
    there.list("records").expect("list");
    there.remove("records/d.sw").expect("remove");
    here.list("records").expect("list");
    fake.lock().expect("fake").put("records/d.sw", b"theirs");
    here.state.lock().expect("state").pulled = Some(Instant::now());
    assert!(!here.replace("records/d.sw", b"mine").expect("taken"));
    // A name gone is removed without a word.
    there.remove("records/gone.sw").expect("not there");
}

#[test]
fn what_did_not_change_is_not_fetched_again() {
    let (endpoints, fake) = fake();
    let (here, _) = devices(&endpoints);
    fake.lock().expect("fake").put("records/e.sw", b"e");
    here.list("records").expect("list");
    here.read("records/e.sw").expect("read");
    let before = count(&fake, "/2/files/download");
    here.list("records").expect("list");
    assert_eq!(
        here.read("records/e.sw").expect("read").as_deref(),
        Some(&b"e"[..])
    );
    assert_eq!(count(&fake, "/2/files/download"), before, "kept");
    fake.lock().expect("fake").put("records/e.sw", b"e2");
    here.list("records").expect("list");
    assert_eq!(
        here.read("records/e.sw").expect("read").as_deref(),
        Some(&b"e2"[..])
    );
    assert_eq!(count(&fake, "/2/files/download"), before + 1);
}

#[test]
fn a_listing_of_many_pages_and_a_cursor_reset_list_everything() {
    let (endpoints, fake) = fake();
    let (here, _) = devices(&endpoints);
    for i in 0..5 {
        fake.lock()
            .expect("fake")
            .put(&format!("records/p{i}.sw"), b"p");
    }
    assert_eq!(here.list("records").expect("list").len(), 5, "all pages");
    // The cursor is no longer good: the folder is listed again.
    let mut f = fake.lock().expect("fake");
    f.reset_before = f.counter + 1;
    f.remove("records/p0.sw");
    drop(f);
    let listed = here.list("records").expect("list again");
    assert_eq!(listed.len(), 4);
    assert!(!listed.contains(&"p0.sw".into()));
}

#[test]
fn the_refresh_token_is_used_as_it_is() {
    let (endpoints, fake) = fake();
    let drive = dropbox(&endpoints, "refresh-1");
    drive.list("records").expect("list");
    // The access token is refused: renewed with the same refresh token.
    fake.lock().expect("fake").valid_access.clear();
    drive.list("records").expect("list");
    assert_eq!(count(&fake, "/oauth2/token"), 2);
    // Signed out there: said so.
    fake.lock().expect("fake").valid_refresh.clear();
    fake.lock().expect("fake").valid_access.clear();
    let e = drive.list("records").expect_err("signed out");
    assert!(e.to_string().contains("signed this device out"), "{e}");
    // A place with no token is signed out at once.
    assert!(Dropbox::open_with(endpoints.clone(), "client", "", ACCOUNT).is_err());
}

#[test]
fn another_account_is_refused() {
    let (endpoints, fake) = fake();
    fake.lock().expect("fake").account = "dbid:someone-else".into();
    let drive = dropbox(&endpoints, "refresh-1");
    let e = drive.list("records").expect_err("another account");
    assert!(e.to_string().contains("another Dropbox account"), "{e}");
}

#[test]
fn dropbox_busy_is_asked_again_after_the_wait_it_says() {
    let (endpoints, fake) = fake();
    let (here, _) = devices(&endpoints);
    fake.lock().expect("fake").busy = 2;
    assert!(here.replace("records/f.sw", b"f").expect("after the waits"));
    fake.lock().expect("fake").busy = 10;
    let e = here.replace("records/g.sw", b"g").expect_err("still busy");
    assert!(e.to_string().contains("busy"), "{e}");
}

#[test]
fn writes_from_several_threads_go_one_at_a_time() {
    let (endpoints, fake) = fake();
    let drive = Arc::new(dropbox(&endpoints, "refresh-1"));
    drive.list("records").expect("list");
    std::thread::scope(|s| {
        for i in 0..8 {
            let drive = drive.clone();
            s.spawn(move || {
                assert!(
                    drive
                        .replace(&format!("records/w{i}.sw"), b"x")
                        .expect("write")
                );
            });
        }
    });
    assert_eq!(fake.lock().expect("fake").files.len(), 8);
    assert_eq!(count(&fake, "/oauth2/token"), 1, "renewed once");
}

#[test]
fn signing_out_revokes_the_token() {
    let (endpoints, fake) = fake();
    revoke_at(&endpoints, "client", "refresh-1").expect("revoke");
    assert_eq!(count(&fake, "/2/auth/token/revoke"), 1);
    assert!(fake.lock().expect("fake").valid_refresh.is_empty());
    // Already signed out: nothing more to do.
    revoke_at(&endpoints, "client", "refresh-1").expect("again");
}

#[test]
fn a_header_argument_is_ascii() {
    let arg = arg_header(&json!({ "path": "/records/é😀.sw" }));
    assert!(arg.is_ascii(), "{arg}");
    let back: Value = serde_json::from_str(&arg).expect("json");
    assert_eq!(back["path"], "/records/é😀.sw");
}

/// A free port on this machine, for a sign-in to listen on.
fn free_port() -> u16 {
    TcpListener::bind((Ipv4Addr::LOCALHOST, 0))
        .expect("bind")
        .local_addr()
        .expect("addr")
        .port()
}

/// The browser coming back to the loopback port: `query`, with the state
/// the sign-in sent unless it has one. Gives the page's answer.
fn come_back(url: &str, query: &str) -> String {
    let params = url.split_once('?').expect("query").1;
    let value = |name: &str| {
        params
            .split('&')
            .find_map(|p| p.strip_prefix(&format!("{name}=")))
            .map(crate::server::query_decoded)
            .expect(name)
    };
    let redirect = value("redirect_uri");
    let port = redirect
        .trim_start_matches("http://localhost:")
        .trim_end_matches('/');
    let mut stream = TcpStream::connect((Ipv4Addr::LOCALHOST, port.parse::<u16>().expect("port")))
        .expect("connect");
    let query = if query.contains("state=") {
        query.to_string()
    } else {
        format!("{query}&state={}", value("state"))
    };
    write!(stream, "GET /?{query} HTTP/1.1\r\nHost: localhost\r\n\r\n").expect("write");
    let mut answer = String::new();
    let _ = stream.read_to_string(&mut answer);
    answer
}

#[test]
fn signing_in_gives_the_token_and_the_account() {
    let (endpoints, _) = fake();
    let port = free_port();
    let sign_in = SignIn::begin_with(endpoints, "client", &[port]).expect("begin");
    let url = sign_in.browser_url().to_string();
    assert!(url.contains("code_challenge_method=S256"));
    assert!(url.contains("token_access_type=offline"));
    // Exactly as registered: the port, and its slash.
    assert!(
        url.contains(&format!(
            "redirect_uri={}",
            query_encoded(&format!("http://localhost:{port}/"))
        )),
        "{url}"
    );
    std::thread::spawn(move || {
        // A page of an earlier sign-in, loaded again: refused, still waiting.
        let stale = come_back(&url, "code=old&state=earlier");
        assert!(stale.starts_with("HTTP/1.1 400"), "{stale}");
        come_back(&url, "code=the-code");
    });
    let cancel = AtomicBool::new(false);
    let (token, account) = sign_in.wait(&cancel).expect("signed in");
    assert_eq!(token, "refresh-1");
    assert_eq!(
        account,
        Account {
            email: "me@example.com".into(),
            id: ACCOUNT.into(),
        }
    );
}

#[test]
fn signing_in_takes_the_next_port_when_one_is_taken() {
    let (endpoints, _) = fake();
    let taken = TcpListener::bind((Ipv4Addr::LOCALHOST, 0)).expect("bind");
    let busy = taken.local_addr().expect("addr").port();
    let free = free_port();
    let sign_in = SignIn::begin_with(endpoints.clone(), "client", &[busy, free]).expect("begin");
    assert!(
        sign_in
            .browser_url()
            .contains(&query_encoded(&format!("http://localhost:{free}/")))
    );
    drop(sign_in);
    let e = SignIn::begin_with(endpoints.clone(), "client", &[busy])
        .err()
        .expect("all taken");
    assert_eq!(e.kind(), io::ErrorKind::AddrInUse, "{e}");
    assert!(e.to_string().contains(&format!("port {busy} ")), "{e}");
    let other = TcpListener::bind((Ipv4Addr::LOCALHOST, 0)).expect("bind");
    let also = other.local_addr().expect("addr").port();
    let e = SignIn::begin_with(endpoints, "client", &[busy, also])
        .err()
        .expect("both taken");
    assert!(
        e.to_string().contains(&format!(
            "ports {busy} and {also} on this computer are taken"
        )),
        "{e}"
    );
}

/// Whether this machine has IPv6's loopback.
fn has_ipv6() -> bool {
    TcpListener::bind((std::net::Ipv6Addr::LOCALHOST, 0)).is_ok()
}

#[test]
fn a_port_another_program_holds_on_ipv6_is_passed_over() {
    if !has_ipv6() {
        return;
    }
    let (endpoints, _) = fake();
    // Held on [::1] alone: 127.0.0.1's is free, but a browser going to
    // `localhost` may reach the other program.
    let theirs = TcpListener::bind((std::net::Ipv6Addr::LOCALHOST, 0)).expect("bind");
    let held = theirs.local_addr().expect("addr").port();
    let free = free_port();
    let sign_in = SignIn::begin_with(endpoints.clone(), "client", &[held, free]).expect("begin");
    assert!(
        sign_in
            .browser_url()
            .contains(&query_encoded(&format!("http://localhost:{free}/"))),
        "{}",
        sign_in.browser_url()
    );
    drop(sign_in);
    let e = SignIn::begin_with(endpoints, "client", &[held])
        .err()
        .expect("taken on IPv6");
    assert_eq!(e.kind(), io::ErrorKind::AddrInUse, "{e}");
}

#[test]
fn a_browser_coming_back_over_ipv6_is_answered() {
    if !has_ipv6() {
        return;
    }
    let (endpoints, _) = fake();
    let sign_in = SignIn::begin_with(endpoints, "client", &[free_port()]).expect("begin");
    let url = sign_in.browser_url().to_string();
    std::thread::spawn(move || {
        let params = url.split_once('?').expect("query").1;
        let value = |name: &str| {
            params
                .split('&')
                .find_map(|p| p.strip_prefix(&format!("{name}=")))
                .map(crate::server::query_decoded)
                .expect(name)
        };
        let port: u16 = value("redirect_uri")
            .trim_start_matches("http://localhost:")
            .trim_end_matches('/')
            .parse()
            .expect("port");
        let mut stream =
            TcpStream::connect((std::net::Ipv6Addr::LOCALHOST, port)).expect("connect over IPv6");
        write!(
            stream,
            "GET /?code=the-code&state={} HTTP/1.1\r\nHost: localhost\r\n\r\n",
            value("state")
        )
        .expect("write");
        let mut answer = String::new();
        let _ = stream.read_to_string(&mut answer);
    });
    let (token, _) = sign_in
        .wait(&AtomicBool::new(false))
        .expect("signed in over IPv6");
    assert_eq!(token, "refresh-1");
}

#[test]
fn signing_in_without_writing_is_refused() {
    let (endpoints, fake) = fake();
    fake.lock().expect("fake").granted = "account_info.read files.content.read".into();
    let sign_in = SignIn::begin_with(endpoints, "client", &[free_port()]).expect("begin");
    let url = sign_in.browser_url().to_string();
    std::thread::spawn(move || come_back(&url, "code=the-code"));
    let e = sign_in
        .wait(&AtomicBool::new(false))
        .expect_err("no writing");
    assert_eq!(e.kind(), io::ErrorKind::PermissionDenied, "{e}");
}

/// Where the browser tab comes back to on a phone, from `url`: `query` with
/// the state the sign-in sent.
fn came_back_to_the_app(url: &str, query: &str) -> String {
    let state = url
        .split_once('?')
        .expect("query")
        .1
        .split('&')
        .find_map(|p| p.strip_prefix("state="))
        .expect("state");
    format!("{APP_REDIRECT}?{query}&state={state}")
}

#[test]
fn signing_in_on_a_phone_comes_back_to_the_app() {
    let (endpoints, _) = fake();
    let sign_in = AppSignIn::begin_with(endpoints.clone(), "client").expect("begin");
    let url = sign_in.browser_url().to_string();
    assert!(url.contains(&format!("redirect_uri={}", query_encoded(APP_REDIRECT))));
    assert!(url.contains("code_challenge_method=S256"));
    assert!(url.contains("token_access_type=offline"));

    // Another request's answer (Microsoft's, say), or one from elsewhere:
    // not this one's, and not taken.
    let other = AppSignIn::begin_with(endpoints.clone(), "client").expect("begin");
    let theirs = came_back_to_the_app(other.browser_url(), "code=the-code");
    assert!(sign_in.finish(&theirs).is_err(), "another request");
    let ours = came_back_to_the_app(&url, "code=the-code");
    assert!(
        sign_in
            .finish(&ours.replace(APP_REDIRECT, "evil://auth"))
            .is_err(),
        "somewhere else"
    );
    // Refused in the browser.
    let e = sign_in
        .finish(&came_back_to_the_app(&url, "error=access_denied"))
        .expect_err("refused");
    assert_eq!(e.kind(), io::ErrorKind::PermissionDenied, "{e}");

    let (token, account) = sign_in.finish(&ours).expect("signed in");
    assert_eq!(token, "refresh-1");
    assert_eq!(account.id, ACCOUNT);
}

/// Against the real Dropbox, with a refresh token of a test account
/// (`SHELLWING_DROPBOX_REFRESH`): two devices share a vault, a stale write
/// is refused, and a batch keeps each entry's condition. Leaves the app
/// folder empty. Skipped without it.
#[test]
fn against_the_real_dropbox() {
    let Ok(refresh) = std::env::var("SHELLWING_DROPBOX_REFRESH") else {
        return;
    };
    let here = Dropbox::open(&refresh, "").expect("open");
    let clean = |d: &Dropbox| {
        for dir in ["records", "attachments", "pairing", "devices"] {
            for name in d.list(dir).expect("list") {
                d.remove(&format!("{dir}/{name}")).expect("clean");
            }
        }
        d.remove("format.json").expect("clean");
    };
    clean(&here);
    let there = Dropbox::open(&refresh, "").expect("open");

    let dir = temp("real");
    let a = Vault::open(&dir.join("a.db"), &MemoryKeys::default()).expect("a");
    let b = Vault::open(&dir.join("b.db"), &MemoryKeys::default()).expect("b");
    a.set_password("deploy@web", "from-a").expect("save");
    for i in 0..20 {
        a.set_password(&format!("h{i}@web"), "x").expect("save");
    }
    let started = Instant::now();
    let key = a.start_sync(&here).expect("start").to_string();
    a.sync(&here).expect("sync a");
    eprintln!("a vault of 21 hosts started in {:?}", started.elapsed());
    let joined = Instant::now();
    b.join(&there, &key).expect("join");
    b.sync(&there).expect("sync b");
    eprintln!("joined and synced in {:?}", joined.elapsed());
    assert_eq!(
        b.password("deploy@web")
            .expect("read")
            .map(|p| p.to_string())
            .as_deref(),
        Some("from-a")
    );

    // The longpoll tells of another device's write, and how soon.
    let heard = Arc::new(AtomicUsize::new(0));
    let counting = heard.clone();
    let watching = here
        .watch(Arc::new(move || {
            counting.fetch_add(1, Ordering::Relaxed);
        }))
        .expect("Dropbox can tell");
    std::thread::sleep(Duration::from_secs(3));
    let wrote = Instant::now();
    there.write("records/told.sw", b"told").expect("write");
    while heard.load(Ordering::Relaxed) == 0 {
        assert!(
            wrote.elapsed() < Duration::from_secs(30),
            "the longpoll told nothing"
        );
        std::thread::sleep(Duration::from_millis(20));
    }
    eprintln!("told by the longpoll in {:?}", wrote.elapsed());
    drop(watching);
    there.remove("records/told.sw").expect("remove");

    assert!(here.replace("records/stale.sw", b"one").expect("new"));
    assert!(
        there
            .list("records")
            .expect("list")
            .contains(&"stale.sw".to_string())
    );
    assert!(there.replace("records/stale.sw", b"two").expect("as seen"));
    assert!(!here.replace("records/stale.sw", b"three").expect("stale"));
    assert!(there.replace("records/taken.sw", b"one").expect("new"));
    here.state.lock().expect("state").pulled = Some(Instant::now());
    let answers = here
        .replace_all(&[
            ("records/taken.sw".into(), b"two".to_vec()),
            ("records/fresh.sw".into(), b"new".to_vec()),
        ])
        .expect("batch");
    assert_eq!(answers, vec![false, true]);
    assert_eq!(
        here.read("records/taken.sw").expect("read").as_deref(),
        Some(&b"one"[..])
    );

    clean(&here);
    let _ = std::fs::remove_dir_all(&dir);
}

/// Waits up to 5 s for `done`.
fn soon(what: &str, done: impl Fn() -> bool) {
    let end = Instant::now() + Duration::from_secs(5);
    while !done() {
        assert!(Instant::now() < end, "{what}");
        std::thread::sleep(Duration::from_millis(20));
    }
}

#[test]
fn the_longpoll_tells_of_changes_until_dropped() {
    let (endpoints, fake) = fake();
    let (reader, writer) = devices(&endpoints);
    let heard = Arc::new(AtomicUsize::new(0));
    let counting = heard.clone();
    let watching = reader
        .watch(Arc::new(move || {
            counting.fetch_add(1, Ordering::Relaxed);
        }))
        .expect("Dropbox can tell");
    let polls = || count(&fake, "/2/files/list_folder/longpoll");
    soon("waiting", || polls() >= 1);
    assert!(watching.live(), "said to tell at once");
    // Nothing changed: the longpoll ends, and is asked again, telling nothing.
    soon("asked again", || polls() >= 2);
    assert_eq!(heard.load(Ordering::Relaxed), 0);

    // Another device writes: told at once, then waiting past it.
    writer.write("records/a.sw", b"one").expect("write");
    soon("told of a write", || heard.load(Ordering::Relaxed) == 1);
    writer.remove("records/a.sw").expect("remove");
    soon("told of a removal", || heard.load(Ordering::Relaxed) == 2);

    // Dropbox asks for a wait: kept, and nothing is lost by it.
    fake.lock().expect("fake").backoff = Some(1);
    let asked = polls();
    soon("the backoff given", || polls() > asked);
    writer.write("records/b.sw", b"two").expect("write");
    soon("told after the backoff", || {
        heard.load(Ordering::Relaxed) == 3
    });

    // The cursor is reset: listened to again from the latest, with a sync
    // to catch up on what changed meanwhile (the write that came with it).
    {
        let mut f = fake.lock().expect("fake");
        f.reset_before = f.counter + 1;
    }
    writer.write("records/c.sw", b"three").expect("write");
    soon("caught up after a reset", || {
        heard.load(Ordering::Relaxed) >= 4
    });
    let now = heard.load(Ordering::Relaxed);
    writer.write("records/d.sw", b"four").expect("write");
    soon("told again", || heard.load(Ordering::Relaxed) > now);

    // Dropped: no more asking.
    drop(watching);
    std::thread::sleep(Duration::from_millis(1500) + crate::WATCH_POLL);
    let before = polls();
    let told = heard.load(Ordering::Relaxed);
    writer.write("records/e.sw", b"five").expect("write");
    std::thread::sleep(Duration::from_secs(2));
    assert_eq!(polls(), before, "not asked again");
    assert_eq!(
        heard.load(Ordering::Relaxed),
        told,
        "nothing after being dropped"
    );
}
