//! The backend against a fake Drive: the calls it makes, answered as the
//! real API answered them in the spike (docs/design/sync.md, Google Drive).

use std::collections::BTreeMap;
use std::io::{BufRead, BufReader, Read, Write};
use std::net::{Ipv4Addr, TcpListener, TcpStream};
use std::sync::atomic::Ordering;
use std::sync::{Arc, Mutex};

use shellwing_vault::{FolderState, MemoryKeys, Vault};

use super::*;

const ACCOUNT: &str = "acct-1";

#[derive(Clone)]
struct FakeFile {
    title: String,
    etag: String,
    created: String,
    modified: String,
    data: Vec<u8>,
}

/// Google, as far as the backend knows it, in memory.
struct Fake {
    files: BTreeMap<String, FakeFile>,
    /// What changed, oldest first: number, file, removed.
    log: Vec<(u64, String, bool)>,
    /// Makes ids, ETags and times.
    counter: u64,
    access_number: u64,
    valid_access: String,
    /// The refresh token was taken back.
    revoked: bool,
    /// What a sign-in grants.
    granted: String,
    account: String,
    /// Answer 503 to this many requests to the API.
    busy: usize,
    requests: Vec<String>,
    /// The fields of the last form posted for a token.
    token_form: HashMap<String, String>,
}

impl Default for Fake {
    fn default() -> Fake {
        Fake {
            files: BTreeMap::new(),
            log: Vec::new(),
            counter: 0,
            access_number: 0,
            valid_access: String::new(),
            revoked: false,
            granted: SCOPE.into(),
            account: ACCOUNT.into(),
            busy: 0,
            requests: Vec::new(),
            token_form: HashMap::new(),
        }
    }
}

impl Fake {
    fn next(&mut self) -> u64 {
        self.counter += 1;
        self.counter
    }

    fn time(n: u64) -> String {
        format!("2026-12-04T00:00:00.{n:06}Z")
    }

    fn changed(&mut self, id: &str, removed: bool) {
        let n = self.next();
        self.log.push((n, id.to_string(), removed));
    }

    /// Puts a file there as another device would.
    fn put(&mut self, title: &str, data: &[u8]) -> String {
        let n = self.next();
        let id = format!("f{n}");
        self.files.insert(
            id.clone(),
            FakeFile {
                title: title.into(),
                etag: format!("\"e{n}\""),
                created: Fake::time(n),
                modified: Fake::time(n),
                data: data.to_vec(),
            },
        );
        self.changed(&id, false);
        id
    }

    fn file_json(id: &str, f: &FakeFile) -> serde_json::Value {
        serde_json::json!({
            "id": id, "title": f.title, "etag": f.etag,
            "createdDate": f.created, "modifiedDate": f.modified,
            "labels": { "trashed": false },
        })
    }
}

struct Http {
    method: String,
    path: String,
    query: HashMap<String, String>,
    headers: HashMap<String, String>,
    body: Vec<u8>,
}

fn read_request(stream: &mut TcpStream) -> Option<Http> {
    let mut reader = BufReader::new(stream.try_clone().ok()?);
    let mut line = String::new();
    reader.read_line(&mut line).ok()?;
    let mut parts = line.split_whitespace();
    let (method, target) = (parts.next()?.to_string(), parts.next()?.to_string());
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
    let (path, query) = target.split_once('?').unwrap_or((&target, ""));
    let query = query
        .split('&')
        .filter_map(|p| p.split_once('='))
        .map(|(k, v)| (k.to_string(), crate::server::query_decoded(v)))
        .collect();
    Some(Http {
        method,
        path: path.to_string(),
        query,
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

fn reply(stream: &mut TcpStream, status: u16, body: &[u8]) {
    let head = format!(
        "HTTP/1.1 {status} X\r\nContent-Length: {}\r\nContent-Type: application/json\r\nConnection: close\r\n\r\n",
        body.len()
    );
    let _ = stream.write_all(head.as_bytes());
    let _ = stream.write_all(body);
}

fn reply_json(stream: &mut TcpStream, status: u16, value: serde_json::Value) {
    reply(stream, status, value.to_string().as_bytes());
}

/// The metadata and the content of a multipart upload.
fn multipart(body: &[u8], content_type: &str) -> (serde_json::Value, Vec<u8>) {
    let boundary = content_type
        .split("boundary=")
        .nth(1)
        .expect("boundary")
        .to_string();
    let text = body.to_vec();
    let find = |hay: &[u8], needle: &[u8], from: usize| {
        hay[from..]
            .windows(needle.len())
            .position(|w| w == needle)
            .map(|p| p + from)
            .expect("part")
    };
    let first = find(&text, b"\r\n\r\n", 0) + 4;
    let end_meta = find(&text, format!("\r\n--{boundary}").as_bytes(), first);
    let meta = serde_json::from_slice(&text[first..end_meta]).expect("metadata");
    let second = find(&text, b"\r\n\r\n", end_meta) + 4;
    let end = find(&text, format!("\r\n--{boundary}--").as_bytes(), second);
    (meta, text[second..end].to_vec())
}

fn serve(fake: &Mutex<Fake>, stream: &mut TcpStream) {
    let Some(r) = read_request(stream) else {
        return;
    };
    let mut f = fake.lock().expect("fake");
    f.requests.push(format!("{} {}", r.method, r.path));
    if r.method == "POST" && r.path == "/token" {
        let fields = form(&r.body);
        f.token_form = fields.clone();
        match fields.get("grant_type").map(String::as_str) {
            Some("authorization_code") => {
                let n = f.next();
                f.valid_access = format!("access-{n}");
                let body = serde_json::json!({
                    "access_token": f.valid_access, "refresh_token": "refresh-1",
                    "expires_in": 3599, "scope": f.granted,
                });
                return reply_json(stream, 200, body);
            }
            Some("refresh_token") => {
                if f.revoked || fields.get("refresh_token").map(String::as_str) != Some("refresh-1")
                {
                    return reply_json(
                        stream,
                        400,
                        serde_json::json!({ "error": "invalid_grant" }),
                    );
                }
                f.access_number += 1;
                f.valid_access = format!("access-r{}", f.access_number);
                let body = serde_json::json!({
                    "access_token": f.valid_access, "expires_in": 3599, "scope": f.granted,
                });
                return reply_json(stream, 200, body);
            }
            _ => return reply(stream, 400, b"{}"),
        }
    }
    if r.method == "POST" && r.path == "/revoke" {
        f.revoked = true;
        return reply(stream, 200, b"{}");
    }
    if r.headers.get("authorization") != Some(&format!("Bearer {}", f.valid_access)) {
        return reply(stream, 401, b"{}");
    }
    if f.busy > 0 {
        f.busy -= 1;
        return reply(stream, 503, b"{}");
    }
    let path = r.path.as_str();
    match (r.method.as_str(), path) {
        ("GET", "/drive/v3/about") => {
            let body = serde_json::json!({ "user": { "emailAddress": "me@example.com", "permissionId": f.account } });
            reply_json(stream, 200, body)
        }
        ("GET", "/drive/v2/changes/startPageToken") => {
            let next = f.counter + 1;
            reply_json(
                stream,
                200,
                serde_json::json!({ "startPageToken": next.to_string() }),
            )
        }
        ("GET", "/drive/v2/files") => {
            let items: Vec<_> = f
                .files
                .iter()
                .map(|(id, file)| Fake::file_json(id, file))
                .collect();
            reply_json(stream, 200, serde_json::json!({ "items": items }))
        }
        ("GET", "/drive/v2/changes") => {
            let from: u64 = r
                .query
                .get("pageToken")
                .and_then(|t| t.parse().ok())
                .unwrap_or(0);
            let mut latest: BTreeMap<&str, bool> = BTreeMap::new();
            for (n, id, removed) in &f.log {
                if *n >= from {
                    latest.insert(id, *removed);
                }
            }
            let items: Vec<_> = latest
                .iter()
                .map(|(id, removed)| match (removed, f.files.get(*id)) {
                    (false, Some(file)) => serde_json::json!({ "fileId": id, "deleted": false, "file": Fake::file_json(id, file) }),
                    _ => serde_json::json!({ "fileId": id, "deleted": true }),
                })
                .collect();
            let next = (f.counter + 1).to_string();
            reply_json(
                stream,
                200,
                serde_json::json!({ "items": items, "newStartPageToken": next }),
            )
        }
        ("POST", "/upload/drive/v2/files") => {
            let kind = r.headers.get("content-type").cloned().unwrap_or_default();
            let (meta, data) = multipart(&r.body, &kind);
            assert_eq!(
                meta["parents"][0]["id"], "appDataFolder",
                "into the hidden folder"
            );
            let title = meta["title"].as_str().expect("title").to_string();
            let id = f.put(&title, &data);
            let body = Fake::file_json(&id, &f.files[&id]);
            reply_json(stream, 200, body)
        }
        ("PUT", p) if p.starts_with("/upload/drive/v2/files/") => {
            let id = &p["/upload/drive/v2/files/".len()..];
            let wanted = r.headers.get("if-match").cloned();
            match (f.files.get(id).cloned(), wanted) {
                // As Drive does: an If-Match on a file gone is 412 too.
                (None, Some(_)) => reply(stream, 412, br#"{"error":{"code":412}}"#),
                (None, None) => reply(stream, 404, b"{}"),
                (Some(file), Some(tag)) if file.etag != tag => {
                    reply(stream, 412, br#"{"error":{"code":412}}"#)
                }
                (Some(mut file), _) => {
                    let n = f.next();
                    file.etag = format!("\"e{n}\"");
                    file.modified = Fake::time(n);
                    file.data = r.body.clone();
                    f.files.insert(id.to_string(), file.clone());
                    f.changed(id, false);
                    reply_json(stream, 200, Fake::file_json(id, &file))
                }
            }
        }
        ("GET", p) if p.starts_with("/drive/v2/files/") => {
            let id = &p["/drive/v2/files/".len()..];
            match f.files.get(id) {
                Some(file) => reply_json(stream, 200, Fake::file_json(id, file)),
                None => reply(stream, 404, b"{}"),
            }
        }
        ("GET", p) if p.starts_with("/drive/v3/files/") => {
            let id = &p["/drive/v3/files/".len()..];
            assert_eq!(r.query.get("alt").map(String::as_str), Some("media"));
            match f.files.get(id) {
                Some(file) => reply(stream, 200, &file.data.clone()),
                None => reply(stream, 404, b"{}"),
            }
        }
        ("DELETE", p) if p.starts_with("/drive/v3/files/") => {
            let id = p["/drive/v3/files/".len()..].to_string();
            if f.files.remove(&id).is_some() {
                f.changed(&id, true);
                reply(stream, 204, b"")
            } else {
                reply(stream, 404, b"{}")
            }
        }
        _ => reply(stream, 404, b"{}"),
    }
}

fn fake() -> (Endpoints, Arc<Mutex<Fake>>) {
    let listener = TcpListener::bind((Ipv4Addr::LOCALHOST, 0)).expect("bind");
    let base = format!(
        "http://127.0.0.1:{}",
        listener.local_addr().expect("addr").port()
    );
    let state = Arc::new(Mutex::new(Fake::default()));
    let served = state.clone();
    std::thread::spawn(move || {
        for stream in listener.incoming().flatten() {
            let served = served.clone();
            std::thread::spawn(move || {
                let mut stream = stream;
                serve(&served, &mut stream);
            });
        }
    });
    let endpoints = Endpoints {
        auth: format!("{base}/auth"),
        token: format!("{base}/token"),
        revoke: format!("{base}/revoke"),
        api: base,
    };
    (endpoints, state)
}

fn test_client() -> OAuthClient {
    OAuthClient {
        id: "client".into(),
        secret: "secret".into(),
    }
}

fn refresh_auth() -> Auth {
    Auth::Refresh {
        client: test_client(),
        refresh_token: "refresh-1".into(),
    }
}

fn drive(endpoints: &Endpoints) -> Drive {
    Drive::open_with(endpoints.clone(), refresh_auth(), ACCOUNT).expect("open")
}

#[test]
fn two_devices_share_a_vault_through_drive() {
    let dir = std::env::temp_dir().join(format!("shellwing-gdrive-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).expect("dir");
    let (endpoints, _) = fake();
    let here = drive(&endpoints);
    let there = drive(&endpoints);
    let a = Vault::open(&dir.join("a.db"), &MemoryKeys::default()).expect("a");
    let b = Vault::open(&dir.join("b.db"), &MemoryKeys::default()).expect("b");

    assert!(here.list("records").expect("empty").is_empty());
    assert_eq!(here.read("format.json").expect("none"), None);
    a.set_password("deploy@web", "from-a").expect("save");
    let key = a.start_sync(&here).expect("start").to_string();
    a.sync(&here).expect("sync a");
    assert_eq!(b.folder_state(&there).expect("state"), FolderState::Other);
    b.join(&there, &key).expect("join");
    b.sync(&there).expect("sync b");
    let password = |v: &Vault| {
        v.password("deploy@web")
            .expect("read")
            .map(|p| p.to_string())
    };
    assert_eq!(password(&b).as_deref(), Some("from-a"));

    b.set_password("deploy@web", "from-b").expect("change");
    b.sync(&there).expect("sync b");
    a.sync(&here).expect("sync a");
    assert_eq!(password(&a).as_deref(), Some("from-b"));
    let _ = std::fs::remove_dir_all(&dir);
}

#[test]
fn a_write_over_what_another_device_changed_is_refused() {
    let (endpoints, _) = fake();
    let one = drive(&endpoints);
    let two = drive(&endpoints);
    assert!(one.replace("records/a.sw", b"one").expect("new"));
    assert_eq!(two.list("records").expect("list"), ["a.sw"]);
    assert!(two.replace("records/a.sw", b"two").expect("as seen"));
    // The feed now has their write; this device has not read it, so a write
    // over it is still refused (the real Drive showed this: the ETag a write
    // is conditional on is the one read, not the newest listed).
    one.list("records").expect("list");
    assert!(
        !one.replace("records/a.sw", b"three").expect("stale"),
        "its ETag is old"
    );
    assert_eq!(
        one.read("records/a.sw").expect("read").as_deref(),
        Some(&b"two"[..]),
        "theirs, not what was kept"
    );
    assert!(one.replace("records/a.sw", b"three").expect("seen now"));
    // As a round goes: the listing, then the reads.
    two.list("records").expect("list");
    assert_eq!(
        two.read("records/a.sw").expect("read").as_deref(),
        Some(&b"three"[..])
    );
}

#[test]
fn a_file_another_device_removed_is_made_again() {
    let (endpoints, _) = fake();
    let one = drive(&endpoints);
    let two = drive(&endpoints);
    one.write("records/a.sw", b"one").expect("write");
    assert_eq!(two.list("records").expect("list"), ["a.sw"]);
    one.remove("records/a.sw").expect("remove");
    one.remove("records/a.sw").expect("already gone");
    // Drive answers 412 to an If-Match on a file gone: looked at, it is gone.
    assert!(!two.replace("records/a.sw", b"two").expect("gone"));
    assert_eq!(two.read("records/a.sw").expect("read"), None);
    assert!(two.replace("records/a.sw", b"two").expect("made again"));
    assert_eq!(one.list("records").expect("list"), ["a.sw"]);
    assert_eq!(
        one.read("records/a.sw").expect("read").as_deref(),
        Some(&b"two"[..])
    );
}

#[test]
fn two_files_of_one_name_are_shown_as_copies() {
    let (endpoints, fake) = fake();
    let older = fake
        .lock()
        .expect("fake")
        .put("records/0189abcdef0123456789abcd.sw", b"first");
    let newer = fake
        .lock()
        .expect("fake")
        .put("records/0189abcdef0123456789abcd.sw", b"second");
    fake.lock().expect("fake").put("format.json", b"old");
    fake.lock().expect("fake").put("format.json", b"new");
    let d = drive(&endpoints);
    assert_eq!(
        d.list("records").expect("list"),
        [
            "0189abcdef0123456789abcd (drive ".to_string() + &newer + ").sw",
            "0189abcdef0123456789abcd.sw".to_string(),
        ],
        "the oldest keeps the name"
    );
    assert_eq!(
        d.read("records/0189abcdef0123456789abcd.sw")
            .expect("read")
            .as_deref(),
        Some(&b"first"[..])
    );
    let copy = format!("records/0189abcdef0123456789abcd (drive {newer}).sw");
    assert_eq!(
        d.read(&copy).expect("read").as_deref(),
        Some(&b"second"[..])
    );
    // The engine removes a copy once it has merged it.
    d.remove(&copy).expect("remove");
    assert_eq!(
        d.list("records").expect("list"),
        ["0189abcdef0123456789abcd.sw"]
    );
    assert!(fake.lock().expect("fake").files.contains_key(&older));
    // Of a file with one writer, the newest is the one.
    assert_eq!(
        d.read("format.json").expect("read").as_deref(),
        Some(&b"new"[..])
    );
}

/// A round with nothing new costs one call to the changes feed.
#[test]
fn what_did_not_change_is_not_fetched_again() {
    let (endpoints, fake) = fake();
    let d = drive(&endpoints);
    d.write("format.json", b"{}").expect("write");
    d.write("records/a.sw", b"one").expect("write");
    d.list("records").expect("list");
    d.read("records/a.sw").expect("read");
    fake.lock().expect("fake").requests.clear();
    assert_eq!(d.list("records").expect("list"), ["a.sw"]);
    assert_eq!(
        d.read("records/a.sw").expect("read").as_deref(),
        Some(&b"one"[..])
    );
    assert_eq!(
        d.read("format.json").expect("read").as_deref(),
        Some(&b"{}"[..])
    );
    assert_eq!(
        fake.lock().expect("fake").requests,
        ["GET /drive/v2/changes"],
        "one call, nothing read again"
    );
}

#[test]
fn another_account_is_refused() {
    let (endpoints, _) = fake();
    let d = Drive::open_with(endpoints, refresh_auth(), "someone-else").expect("open");
    let e = d.list("records").expect_err("refused");
    assert_eq!(e.kind(), io::ErrorKind::PermissionDenied);
    assert!(e.to_string().contains("another Google account"), "{e}");
}

#[test]
fn a_token_is_renewed_and_a_device_signed_out_is_told() {
    let (endpoints, fake) = fake();
    let d = drive(&endpoints);
    d.write("records/a.sw", b"one").expect("write");
    // The access token stops working before its time: one more is asked for.
    fake.lock().expect("fake").valid_access = "changed".into();
    d.state().expect("state").access =
        Some(("stale".into(), Instant::now() + Duration::from_secs(600)));
    assert_eq!(d.list("records").expect("renewed"), ["a.sw"]);

    fake.lock().expect("fake").revoked = true;
    fake.lock().expect("fake").valid_access = "gone".into();
    let e = d.list("records").expect_err("signed out");
    assert_eq!(e.kind(), io::ErrorKind::PermissionDenied);
    assert!(e.to_string().contains("signed this device out"), "{e}");
}

#[test]
fn drive_busy_is_asked_again() {
    let (endpoints, fake) = fake();
    let d = drive(&endpoints);
    d.write("records/a.sw", b"one").expect("write");
    fake.lock().expect("fake").busy = 2;
    assert_eq!(d.list("records").expect("after two 503"), ["a.sw"]);
    fake.lock().expect("fake").busy = 10;
    let e = d.list("records").expect_err("still busy");
    assert!(e.to_string().contains("busy"), "{e}");
}

fn knock(port: u16, target: &str) -> String {
    let mut s = TcpStream::connect(("127.0.0.1", port)).expect("connect");
    write!(s, "GET {target} HTTP/1.1\r\nHost: x\r\n\r\n").expect("send");
    let mut answer = String::new();
    let _ = s.read_to_string(&mut answer);
    answer
}

fn value_in(url: &str, name: &str) -> String {
    url.split(['?', '&'])
        .find_map(|p| p.strip_prefix(&format!("{name}=")))
        .map(crate::server::query_decoded)
        .unwrap_or_default()
}

/// Signs in through the fake: the browser comes back to the port.
fn sign_in(endpoints: &Endpoints) -> io::Result<(String, Account)> {
    let sign_in = SignIn::begin_with(endpoints.clone(), test_client()).expect("begin");
    let url = sign_in.browser_url().to_string();
    assert!(url.starts_with(&endpoints.auth), "{url}");
    assert_eq!(value_in(&url, "scope"), SCOPE, "that scope alone");
    assert_eq!(value_in(&url, "code_challenge_method"), "S256");
    assert_eq!(value_in(&url, "access_type"), "offline");
    assert!(!url.contains(&sign_in.loopback.verifier));
    let redirect = value_in(&url, "redirect_uri");
    let port: u16 = redirect
        .strip_prefix("http://127.0.0.1:")
        .expect("loopback")
        .parse()
        .expect("port");
    let state = value_in(&url, "state");
    let cancel = AtomicBool::new(false);
    let waiting = std::thread::spawn(move || sign_in.wait(&cancel));
    assert!(knock(port, "/?code=stolen&state=wrong").starts_with("HTTP/1.1 400"));
    let answer = knock(port, &format!("/?code=the-code&state={state}"));
    assert!(answer.starts_with("HTTP/1.1 200"), "{answer}");
    waiting.join().expect("thread")
}

#[test]
fn signing_in_gives_the_token_and_the_account() {
    let (endpoints, _) = fake();
    let (token, account) = sign_in(&endpoints).expect("signed in");
    assert_eq!(token, "refresh-1");
    assert_eq!(
        account,
        Account {
            email: "me@example.com".into(),
            id: ACCOUNT.into()
        }
    );
}

#[test]
fn signing_in_without_the_folder_ticked_is_refused() {
    let (endpoints, fake) = fake();
    fake.lock().expect("fake").granted = "openid".into();
    let e = sign_in(&endpoints).expect_err("not allowed");
    assert_eq!(e.kind(), io::ErrorKind::PermissionDenied);
    assert!(e.to_string().contains("leave its box ticked"), "{e}");
}

#[test]
fn signing_in_can_be_called_off() {
    let (endpoints, _) = fake();
    let sign_in = SignIn::begin_with(endpoints, test_client()).expect("begin");
    let cancel = Arc::new(AtomicBool::new(false));
    let called_off = cancel.clone();
    let waiting = std::thread::spawn(move || sign_in.wait(&called_off));
    cancel.store(true, Ordering::Relaxed);
    let e = waiting.join().expect("thread").expect_err("off");
    assert_eq!(e.kind(), io::ErrorKind::Interrupted);
}

#[test]
fn signing_out_takes_the_token_back() {
    let (endpoints, fake) = fake();
    revoke_at(&endpoints, "refresh-1").expect("revoke");
    assert!(fake.lock().expect("fake").revoked);
}

/// Against the real Drive, with a test account's refresh token for the
/// desktop client (`SHELLWING_GDRIVE_REFRESH`), in a build made with the
/// client's secret: two devices share a vault, and a stale write is refused.
/// Leaves the hidden folder empty. Skipped without them.
#[test]
fn against_the_real_drive() {
    let Ok(refresh) = std::env::var("SHELLWING_GDRIVE_REFRESH") else {
        return;
    };
    if !offered() {
        return;
    }
    let open = || Drive::open(&refresh, "").expect("open");
    let (here, there) = (open(), open());
    // Whatever an earlier run left.
    for name in here.list("records").expect("list") {
        here.remove(&format!("records/{name}")).expect("clean");
    }
    here.remove("format.json").expect("clean");

    let dir = std::env::temp_dir().join(format!("shellwing-real-drive-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).expect("dir");
    let a = Vault::open(&dir.join("a.db"), &MemoryKeys::default()).expect("a");
    let b = Vault::open(&dir.join("b.db"), &MemoryKeys::default()).expect("b");
    a.set_password("deploy@web", "from-a").expect("save");
    let key = a.start_sync(&here).expect("start").to_string();
    a.sync(&here).expect("sync a");
    b.join(&there, &key).expect("join");
    b.sync(&there).expect("sync b");
    assert_eq!(
        b.password("deploy@web")
            .expect("read")
            .map(|p| p.to_string())
            .as_deref(),
        Some("from-a")
    );

    assert!(here.replace("records/stale.sw", b"one").expect("new"));
    // Drive tells of others' changes a few seconds late.
    std::thread::sleep(Duration::from_secs(5));
    assert!(
        there
            .list("records")
            .expect("list")
            .contains(&"stale.sw".to_string())
    );
    assert!(there.replace("records/stale.sw", b"two").expect("as seen"));
    assert!(
        !here.replace("records/stale.sw", b"three").expect("stale"),
        "If-Match"
    );

    // Between syncs, the feed is asked whether another device changed
    // anything: the other's write is seen once the feed tells of it.
    here.list("records").expect("list");
    assert!(there.replace("records/look.sw", b"one").expect("new"));
    let started = Instant::now();
    while !here.has_changes().expect("can tell").expect("asked") {
        assert!(started.elapsed() < Duration::from_secs(60), "never seen");
        std::thread::sleep(Duration::from_secs(1));
    }
    eprintln!("another device's write seen after {:?}", started.elapsed());
    assert!(
        !here.has_changes().expect("can tell").expect("asked"),
        "once"
    );

    for name in here.list("records").expect("list") {
        here.remove(&format!("records/{name}")).expect("clean");
    }
    for name in here.list("attachments").expect("list") {
        here.remove(&format!("attachments/{name}")).expect("clean");
    }
    for name in here.list("devices").expect("list") {
        here.remove(&format!("devices/{name}")).expect("clean");
    }
    here.remove("format.json").expect("clean");
    let _ = std::fs::remove_dir_all(&dir);
}

/// The platform's tokens (Android's Google Play services), as a fake: the
/// one Google takes, and a new one when asked again.
struct PlatformTokens {
    fake: Arc<Mutex<Fake>>,
    asked: Mutex<Vec<bool>>,
}

impl AccessTokens for PlatformTokens {
    fn access_token(&self, again: bool) -> io::Result<String> {
        self.asked.lock().expect("asked").push(again);
        let mut f = self.fake.lock().expect("fake");
        if again || f.valid_access.is_empty() {
            let n = f.next();
            f.valid_access = format!("platform-{n}");
        }
        Ok(f.valid_access.clone())
    }
}

#[test]
fn the_platforms_tokens_are_used_and_asked_again_when_refused() {
    let (endpoints, fake) = fake();
    let tokens = Arc::new(PlatformTokens {
        fake: fake.clone(),
        asked: Mutex::new(Vec::new()),
    });
    let d = Drive::open_with(endpoints, Auth::Platform(tokens.clone()), ACCOUNT).expect("open");
    d.write("records/a.sw", b"one").expect("write");
    assert_eq!(d.list("records").expect("list"), ["a.sw"]);
    assert_eq!(
        *tokens.asked.lock().expect("asked"),
        [false],
        "one token, kept"
    );

    // Google stops taking it: the platform is asked for another, not that one.
    fake.lock().expect("fake").valid_access = "changed elsewhere".into();
    assert_eq!(d.list("records").expect("list"), ["a.sw"]);
    assert_eq!(*tokens.asked.lock().expect("asked"), [false, true]);
}

#[test]
fn no_refresh_token_and_no_platform_is_signed_out() {
    set_platform_tokens(None);
    let e = Drive::open("", ACCOUNT).err().expect("refused");
    assert_eq!(e.kind(), io::ErrorKind::PermissionDenied);
}

#[test]
fn an_app_signs_in_through_its_own_scheme() {
    let (endpoints, fake) = fake();
    let ios = OAuthClient {
        id: "1-abc.apps.googleusercontent.com".into(),
        secret: String::new(),
    };
    let sign_in = AppSignIn::begin_with(endpoints.clone(), ios).expect("begin");
    assert_eq!(sign_in.scheme(), "com.googleusercontent.apps.1-abc");
    let url = sign_in.browser_url().to_string();
    assert!(url.starts_with(&endpoints.auth), "{url}");
    assert_eq!(
        value_in(&url, "redirect_uri"),
        "com.googleusercontent.apps.1-abc:/oauth2redirect"
    );
    assert_eq!(value_in(&url, "scope"), SCOPE);
    assert!(!url.contains(&sign_in.verifier));
    let state = value_in(&url, "state");

    let back = |query: &str| format!("com.googleusercontent.apps.1-abc:/oauth2redirect?{query}");
    assert!(
        sign_in.finish(&back("code=c&state=wrong")).is_err(),
        "another request's"
    );
    assert!(
        sign_in.finish("evil:/oauth2redirect?code=c").is_err(),
        "somewhere else"
    );
    let refused = sign_in
        .finish(&back(&format!("error=access_denied&state={state}")))
        .expect_err("refused");
    assert_eq!(refused.kind(), io::ErrorKind::PermissionDenied);

    let (token, account) = sign_in
        .finish(&back(&format!("code=the-code&state={state}")))
        .expect("signed in");
    assert_eq!(token, "refresh-1");
    assert_eq!(account.id, ACCOUNT);
    let sent = fake.lock().expect("fake").token_form.clone();
    assert_eq!(
        sent.get("client_id").map(String::as_str),
        Some("1-abc.apps.googleusercontent.com")
    );
    assert!(
        !sent.contains_key("client_secret"),
        "no secret for a client that has none"
    );
    assert_eq!(
        sent.get("redirect_uri").map(String::as_str),
        Some("com.googleusercontent.apps.1-abc:/oauth2redirect")
    );
}

/// Starting over in a Drive another vault syncs in: its records and
/// pairing go, and this vault's `format.json` is the one shown, over a
/// leftover copy too.
#[test]
fn a_vault_starts_over_in_a_drive_another_synced() {
    let dir = std::env::temp_dir().join(format!("shellwing-gdrive-over-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).expect("dir");
    let (endpoints, fake) = fake();
    let other = Vault::open(&dir.join("other.db"), &MemoryKeys::default()).expect("other");
    other.set_password("deploy@old", "old").expect("save");
    other.start_sync(&drive(&endpoints)).expect("start");
    other.sync(&drive(&endpoints)).expect("sync");
    // A leftover copy of it, as two devices starting at once leave.
    {
        let mut f = fake.lock().expect("fake");
        let format = f
            .files
            .values()
            .find(|x| x.title == "format.json")
            .map(|x| x.data.clone())
            .expect("format.json");
        f.put("format.json", &format);
    }
    fake.lock().expect("fake").put("pairing/req.json", b"{}");

    let here = drive(&endpoints);
    let v = Vault::open(&dir.join("v.db"), &MemoryKeys::default()).expect("v");
    assert_eq!(v.folder_state(&here).expect("state"), FolderState::Other);
    v.start_over_at(&here).expect("start over");
    v.sync(&here).expect("sync");
    let names: Vec<String> = fake
        .lock()
        .expect("fake")
        .files
        .values()
        .map(|f| f.title.clone())
        .collect();
    // Written over: the newest is this vault's (a leftover older copy may
    // stay behind it, never shown).
    assert!(names.iter().any(|n| n == "format.json"), "{names:?}");
    assert!(
        !names.iter().any(|n| n.starts_with("pairing/")),
        "{names:?}"
    );
    assert_eq!(
        v.folder_state(&drive(&endpoints)).expect("state"),
        FolderState::Ours
    );
    let _ = std::fs::remove_dir_all(&dir);
}

#[test]
fn another_devices_change_is_seen_and_this_ones_own_is_not() {
    // Asked between syncs (Drive's changes feed): true only for what another device did.
    let (endpoints, _) = fake();
    let here = drive(&endpoints);
    let there = drive(&endpoints);
    assert!(
        matches!(here.has_changes(), Some(Ok(false))),
        "not listed yet"
    );
    here.list("records").expect("list");
    there.list("records").expect("list");
    let look = |d: &dyn Backend| d.has_changes().expect("can tell").expect("asked");
    assert!(!look(&here), "nothing yet");

    // This device's own writes and removals are no change to it.
    assert!(here.replace("records/a.sw", b"one").expect("new"));
    assert!(here.replace("records/b.sw", b"two").expect("new"));
    assert!(!look(&here), "its own writes");
    here.remove("records/b.sw").expect("remove");
    assert!(!look(&here), "its own removal");

    // Another device's are, once.
    assert!(look(&there), "a new file, from the other");
    assert!(!look(&there), "seen already");
    assert!(there.replace("records/a.sw", b"three").expect("as seen"));
    assert!(look(&here), "changed by the other");
    assert!(!look(&here));
    there.remove("records/a.sw").expect("remove");
    assert!(look(&here), "removed by the other");
    assert_eq!(here.list("records").expect("list"), Vec::<String>::new());
}

#[test]
fn a_quiet_round_after_a_look_asks_nothing_more() {
    // As the sync worker goes: it asks whether anything changed, then
    // syncs; the round takes that answer. One request, where each listing
    // asked the feed before.
    let dir = std::env::temp_dir().join(format!("shellwing-Drive-quiet-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).expect("dir");
    let (endpoints, fake) = fake();
    let here = drive(&endpoints);
    let a = Vault::open(&dir.join("a.db"), &MemoryKeys::default()).expect("a");
    a.set_password("deploy@web", "from-a").expect("save");
    a.start_sync(&here).expect("start");
    a.sync(&here).expect("sync");
    let asked = || fake.lock().expect("fake").requests.len();
    let before = asked();
    assert!(matches!(here.has_changes(), Some(Ok(false))));
    a.sync(&here).expect("sync");
    let mut answerer = shellwing_vault::Answerer::new("d");
    shellwing_vault::transact(&here, |b| answerer.poll(&a, b)).expect("poll");
    assert_eq!(
        asked() - before,
        1,
        "{:?}",
        fake.lock().expect("fake").requests
    );

    // Without a look just before, a round asks the feed once all the same.
    std::thread::sleep(FRESH);
    let before = asked();
    a.sync(&here).expect("sync");
    assert_eq!(
        asked() - before,
        1,
        "{:?}",
        fake.lock().expect("fake").requests
    );
    let _ = std::fs::remove_dir_all(&dir);
}

#[test]
fn a_busy_drive_says_so_when_looked_at() {
    let (endpoints, fake) = fake();
    let here = drive(&endpoints);
    here.list("records").expect("list");
    fake.lock().expect("fake").busy = 10;
    let e = here.has_changes().expect("can tell").expect_err("busy");
    assert_eq!(e.kind(), io::ErrorKind::ResourceBusy, "{e}");
}
