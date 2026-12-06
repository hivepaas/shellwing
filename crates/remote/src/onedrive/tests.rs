//! The backend against a fake Microsoft Graph: the calls it makes, answered
//! as the real API answered them in the spike (docs/design/sync.md,
//! OneDrive).

use std::collections::{BTreeMap, HashMap, HashSet};
use std::io::{BufRead, BufReader, Read, Write};
use std::net::{Ipv4Addr, TcpListener, TcpStream};
use std::sync::{Arc, Mutex};

use shellwing_vault::{FolderState, MemoryKeys, Vault};

use super::*;

const ACCOUNT: &str = "0123456789abcdef";
const ROOT: &str = "/drive/root:/Apps/shellwing";

#[derive(Clone)]
struct FakeFile {
    /// Its path in the app folder.
    name: String,
    etag: String,
    data: Vec<u8>,
}

/// Microsoft, as far as the backend knows it, in memory.
struct Fake {
    files: BTreeMap<String, FakeFile>,
    /// What changed, oldest first: number, file id.
    log: Vec<(u64, String)>,
    counter: u64,
    /// The access tokens given, each device its own.
    valid_access: HashSet<String>,
    /// The refresh tokens that work now: each refresh gives another, and
    /// the one spent stops working (stricter than Microsoft, which was seen
    /// to take it once more). Each device signed in with its own.
    valid_refresh: HashSet<String>,
    account: String,
    drive_type: String,
    granted: String,
    /// Answer 429 with `Retry-After: 0` to this many requests to the API.
    busy: usize,
    requests: Vec<String>,
    /// Where content is downloaded from: another port, as OneDrive's
    /// download addresses are another host.
    download: String,
    /// A download came with a token.
    token_downloaded: bool,
}

impl Fake {
    fn new(download: String) -> Fake {
        Fake {
            files: BTreeMap::new(),
            log: Vec::new(),
            counter: 0,
            valid_access: HashSet::new(),
            valid_refresh: HashSet::from(["refresh-1".into(), "refresh-2".into()]),
            account: ACCOUNT.into(),
            drive_type: "personal".into(),
            granted: "Files.ReadWrite.AppFolder User.Read".into(),
            busy: 0,
            requests: Vec::new(),
            download,
            token_downloaded: false,
        }
    }

    fn next(&mut self) -> u64 {
        self.counter += 1;
        self.counter
    }

    fn changed(&mut self, id: &str) {
        let n = self.next();
        self.log.push((n, id.to_string()));
    }

    fn id_of(&self, name: &str) -> Option<String> {
        self.files
            .iter()
            .find(|(_, f)| f.name == name)
            .map(|(id, _)| id.clone())
    }

    /// Puts a file there as another device would.
    fn put(&mut self, name: &str, data: &[u8]) -> String {
        let n = self.next();
        let id = self.id_of(name).unwrap_or_else(|| format!("F!s{n}"));
        self.files.insert(
            id.clone(),
            FakeFile {
                name: name.into(),
                etag: format!("\"{{E{n}}},1\""),
                data: data.to_vec(),
            },
        );
        self.changed(&id);
        id
    }

    fn remove(&mut self, id: &str) {
        self.files.remove(id);
        self.changed(id);
    }

    fn item_json(id: &str, f: &FakeFile) -> serde_json::Value {
        let (folder, name) = match f.name.rsplit_once('/') {
            Some((folder, name)) => (format!("{ROOT}/{folder}"), name.to_string()),
            None => (ROOT.to_string(), f.name.clone()),
        };
        serde_json::json!({
            "id": id, "name": name, "eTag": f.etag,
            "parentReference": { "driveType": "personal", "path": folder },
            "file": { "mimeType": "application/octet-stream" },
        })
    }
}

struct Http {
    method: String,
    /// The path, decoded, and the query as sent.
    path: String,
    query: String,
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
    Some(Http {
        method,
        path: crate::server::query_decoded(path),
        query: query.to_string(),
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

fn reply(stream: &mut TcpStream, status: u16, body: &[u8]) {
    reply_with(stream, status, "", body);
}

fn reply_json(stream: &mut TcpStream, status: u16, value: serde_json::Value) {
    reply(stream, status, value.to_string().as_bytes());
}

fn error(stream: &mut TcpStream, status: u16, code: &str) {
    reply_json(
        stream,
        status,
        serde_json::json!({ "error": { "code": code } }),
    );
}

const APPROOT: &str = "/me/drive/special/approot";

fn serve(fake: &Mutex<Fake>, stream: &mut TcpStream) {
    let Some(r) = read_request(stream) else {
        return;
    };
    let mut f = fake.lock().expect("fake");
    f.requests.push(format!("{} {}", r.method, r.path));
    if r.method == "POST" && r.path == "/token" {
        let fields = form(&r.body);
        assert_eq!(fields.get("scope").map(String::as_str), Some(SCOPES));
        assert!(!fields.contains_key("client_secret"), "a public client");
        let refresh = match fields.get("grant_type").map(String::as_str) {
            Some("authorization_code") => "refresh-1".to_string(),
            Some("refresh_token") => {
                let spent = fields.get("refresh_token").cloned().unwrap_or_default();
                if !f.valid_refresh.remove(&spent) {
                    return reply_json(
                        stream,
                        400,
                        serde_json::json!({ "error": "invalid_grant" }),
                    );
                }
                let n = f.next();
                format!("refresh-r{n}")
            }
            _ => return reply(stream, 400, b"{}"),
        };
        let n = f.next();
        let access = format!("access-{n}");
        f.valid_access.insert(access.clone());
        f.valid_refresh.insert(refresh.clone());
        let body = serde_json::json!({
            "access_token": access, "refresh_token": refresh,
            "expires_in": 3599, "scope": f.granted,
        });
        return reply_json(stream, 200, body);
    }
    let bearer = r
        .headers
        .get("authorization")
        .and_then(|a| a.strip_prefix("Bearer "));
    if !bearer.is_some_and(|t| f.valid_access.contains(t)) {
        return error(stream, 401, "InvalidAuthenticationToken");
    }
    if f.busy > 0 {
        f.busy -= 1;
        return reply_with(stream, 429, "Retry-After: 0\r\n", b"{}");
    }
    let path = r.path.clone();
    match (r.method.as_str(), path.as_str()) {
        ("GET", "/me") => {
            let body = serde_json::json!({ "id": f.account, "mail": "me@example.com", "userPrincipalName": "me@example.com" });
            reply_json(stream, 200, body)
        }
        ("GET", APPROOT) => {
            let body = serde_json::json!({
                "id": "F!sroot", "name": "shellwing",
                "parentReference": { "driveType": f.drive_type, "path": "/drive/root:/Apps" },
                "folder": { "childCount": 0 },
            });
            reply_json(stream, 200, body)
        }
        ("GET", "/me/drive/special/approot/delta") => {
            let from: u64 = r
                .query
                .split('&')
                .find_map(|p| p.strip_prefix("token="))
                .and_then(|t| t.parse().ok())
                .unwrap_or(0);
            let mut items = Vec::new();
            if from == 0 {
                // The app folder itself comes first, as OneDrive gives it.
                items.push(serde_json::json!({
                    "id": "F!sroot", "name": "shellwing",
                    "parentReference": { "path": "/drive/root:/Apps" }, "folder": {},
                }));
            }
            let mut latest: BTreeMap<String, ()> = BTreeMap::new();
            for (n, id) in &f.log {
                if *n > from || from == 0 {
                    latest.insert(id.clone(), ());
                }
            }
            for id in latest.keys() {
                match f.files.get(id) {
                    Some(file) => items.push(Fake::item_json(id, file)),
                    None if from > 0 => items.push(serde_json::json!({
                        "id": id, "deleted": { "state": "deleted" }, "file": {},
                        "parentReference": { "driveType": "personal" },
                    })),
                    None => {}
                }
            }
            let api = format!("http://{}", r.headers["host"]);
            let link = format!("{api}/me/drive/special/approot/delta?token={}", f.counter);
            reply_json(
                stream,
                200,
                serde_json::json!({ "value": items, "@odata.deltaLink": link }),
            )
        }
        ("PUT", p) if p.starts_with(&format!("{APPROOT}:/")) && p.ends_with(":/content") => {
            let name = &p[APPROOT.len() + 2..p.len() - ":/content".len()];
            assert!(
                r.query.contains("conflictBehavior=fail"),
                "a new file is guarded"
            );
            if f.id_of(name).is_some() {
                return error(stream, 409, "nameAlreadyExists");
            }
            let id = f.put(name, &r.body);
            let body = Fake::item_json(&id, &f.files[&id]);
            reply_json(stream, 201, body)
        }
        ("GET", p) if p.starts_with(&format!("{APPROOT}:/")) => {
            let name = &p[APPROOT.len() + 2..];
            match f.id_of(name) {
                Some(id) => {
                    let body = Fake::item_json(&id, &f.files[&id]);
                    reply_json(stream, 200, body)
                }
                None => error(stream, 404, "itemNotFound"),
            }
        }
        ("PUT", p) if p.starts_with("/me/drive/items/") && p.ends_with("/content") => {
            let id = &p["/me/drive/items/".len()..p.len() - "/content".len()];
            let wanted = r.headers.get("if-match").cloned();
            match (f.files.get(id).cloned(), wanted) {
                (None, _) => error(stream, 404, "itemNotFound"),
                (Some(file), Some(tag)) if file.etag != tag => error(stream, 412, "notAllowed"),
                (Some(_), _) => {
                    let name = f.files[id].name.clone();
                    let id = f.put(&name, &r.body);
                    let body = Fake::item_json(&id, &f.files[&id]);
                    reply_json(stream, 200, body)
                }
            }
        }
        ("GET", p) if p.starts_with("/me/drive/items/") && p.ends_with("/content") => {
            let id = &p["/me/drive/items/".len()..p.len() - "/content".len()];
            if !f.files.contains_key(id) {
                return error(stream, 404, "itemNotFound");
            }
            let location = format!("Location: {}/download/{id}\r\n", f.download);
            reply_with(stream, 302, &location, b"")
        }
        ("GET", p) if p.starts_with("/me/drive/items/") => {
            let id = &p["/me/drive/items/".len()..];
            match f.files.get(id) {
                Some(file) => reply_json(stream, 200, Fake::item_json(id, file)),
                None => error(stream, 404, "itemNotFound"),
            }
        }
        ("DELETE", p) if p.starts_with("/me/drive/items/") => {
            let id = p["/me/drive/items/".len()..].to_string();
            if f.files.contains_key(&id) {
                f.remove(&id);
                reply(stream, 204, b"")
            } else {
                error(stream, 404, "itemNotFound")
            }
        }
        _ => error(stream, 404, "itemNotFound"),
    }
}

/// The download host: content by id, refused with a token.
fn serve_download(fake: &Mutex<Fake>, stream: &mut TcpStream) {
    let Some(r) = read_request(stream) else {
        return;
    };
    let mut f = fake.lock().expect("fake");
    if r.headers.contains_key("authorization") {
        f.token_downloaded = true;
        return error(stream, 401, "unauthenticated");
    }
    let id = r.path.trim_start_matches("/download/");
    match f.files.get(id) {
        Some(file) => {
            let etag = format!("ETag: {}\r\n", file.etag);
            let data = file.data.clone();
            reply_with(stream, 200, &etag, &data)
        }
        None => error(stream, 404, "itemNotFound"),
    }
}

/// Where a listener finds the fake it serves, set once both are listening.
type Slot = Arc<Mutex<Option<Arc<Mutex<Fake>>>>>;

fn listen(serve: fn(&Mutex<Fake>, &mut TcpStream)) -> (String, Slot) {
    let listener = TcpListener::bind((Ipv4Addr::LOCALHOST, 0)).expect("bind");
    let base = format!(
        "http://127.0.0.1:{}",
        listener.local_addr().expect("addr").port()
    );
    let slot: Slot = Arc::default();
    let served = slot.clone();
    std::thread::spawn(move || {
        for stream in listener.incoming().flatten() {
            let Some(fake) = served.lock().expect("slot").clone() else {
                continue;
            };
            std::thread::spawn(move || {
                let mut stream = stream;
                serve(&fake, &mut stream);
            });
        }
    });
    (base, slot)
}

fn fake() -> (Endpoints, Arc<Mutex<Fake>>) {
    let (api, api_slot) = listen(serve);
    // Another port: another host to reqwest, which sends no token there.
    let (download, download_slot) = listen(serve_download);
    let state = Arc::new(Mutex::new(Fake::new(download)));
    *api_slot.lock().expect("slot") = Some(state.clone());
    *download_slot.lock().expect("slot") = Some(state.clone());
    let endpoints = Endpoints {
        auth: format!("{api}/authorize"),
        token: format!("{api}/token"),
        api,
    };
    (endpoints, state)
}

fn onedrive(endpoints: &Endpoints, token: &Token) -> OneDrive {
    OneDrive::open_with(endpoints.clone(), "client", token.clone(), ACCOUNT).expect("open")
}

/// Two devices, each holding its own refresh token, as each signed in.
fn devices(endpoints: &Endpoints, fake: &Mutex<Fake>) -> (OneDrive, OneDrive) {
    let _ = fake;
    let here = onedrive(endpoints, &Token::new("refresh-1"));
    let there = onedrive(endpoints, &Token::new("refresh-2"));
    (here, there)
}

fn temp(name: &str) -> std::path::PathBuf {
    let dir =
        std::env::temp_dir().join(format!("shellwing-onedrive-{name}-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).expect("dir");
    dir
}

#[test]
fn two_devices_share_a_vault_through_onedrive() {
    let dir = temp("share");
    let (endpoints, fake) = fake();
    let (here, there) = devices(&endpoints, &fake);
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
    let f = fake.lock().expect("fake");
    assert!(!f.token_downloaded, "the download address gets no token");
    // Known files are written by id, never by path.
    let by_path = |r: &&String| r.starts_with("PUT /me/drive/special/approot:/");
    assert_eq!(
        f.requests.iter().filter(by_path).count(),
        f.files.len(),
        "a path once, to make each file"
    );
    drop(f);
    let _ = std::fs::remove_dir_all(&dir);
}

#[test]
fn a_write_over_what_another_device_changed_is_refused() {
    let (endpoints, fake) = fake();
    let (here, there) = devices(&endpoints, &fake);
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
    let (here, there) = devices(&endpoints, &fake);
    here.list("records").expect("list");
    there.list("records").expect("list");
    assert!(here.replace("records/b.sw", b"here").expect("new"));
    // There, not listed since: a new name, which OneDrive says is taken.
    assert!(!there.replace("records/b.sw", b"there").expect("taken"));
    assert_eq!(
        there.read("records/b.sw").expect("read").as_deref(),
        Some(&b"here"[..])
    );
    assert_eq!(
        fake.lock()
            .expect("fake")
            .files
            .values()
            .filter(|f| f.name == "records/b.sw")
            .count(),
        1,
        "one file of the name"
    );
    // A write without condition goes over it.
    there.write("records/c.sw", b"c").expect("write");
    here.write("records/c.sw", b"c2").expect("write over");
    // A round lists first.
    there.list("records").expect("list");
    assert_eq!(
        there.read("records/c.sw").expect("read").as_deref(),
        Some(&b"c2"[..])
    );
}

#[test]
fn a_file_another_device_removed_is_not_made_again() {
    let (endpoints, fake) = fake();
    let (here, there) = devices(&endpoints, &fake);
    assert!(here.replace("records/d.sw", b"one").expect("new"));
    there.list("records").expect("list");
    there.remove("records/d.sw").expect("remove");
    assert!(!here.replace("records/d.sw", b"two").expect("gone"));
    assert_eq!(here.read("records/d.sw").expect("read"), None);
    assert!(fake.lock().expect("fake").id_of("records/d.sw").is_none());
    // A name gone is removed without a word.
    here.remove("records/d.sw").expect("again");
}

#[test]
fn what_did_not_change_is_not_fetched_again() {
    let (endpoints, fake) = fake();
    let (here, _) = devices(&endpoints, &fake);
    fake.lock().expect("fake").put("records/e.sw", b"e");
    here.list("records").expect("list");
    here.read("records/e.sw").expect("read");
    let fetched = |f: &Mutex<Fake>| {
        f.lock()
            .expect("fake")
            .requests
            .iter()
            .filter(|r| r.ends_with("/content") && r.starts_with("GET"))
            .count()
    };
    let before = fetched(&fake);
    here.list("records").expect("list");
    assert_eq!(
        here.read("records/e.sw").expect("read").as_deref(),
        Some(&b"e"[..])
    );
    assert_eq!(fetched(&fake), before, "kept");
    fake.lock().expect("fake").put("records/e.sw", b"e2");
    here.list("records").expect("list");
    assert_eq!(
        here.read("records/e.sw").expect("read").as_deref(),
        Some(&b"e2"[..])
    );
    assert_eq!(fetched(&fake), before + 1);
}

#[test]
fn the_new_refresh_token_is_kept_and_used() {
    let (endpoints, fake) = fake();
    let token = Token::new("refresh-1");
    let drive = onedrive(&endpoints, &token);
    drive.list("records").expect("list");
    let first = token.current();
    assert_ne!(first, "refresh-1", "a new one, kept");
    // The access token is refused: renewed with the new refresh token,
    // which alone works now.
    fake.lock().expect("fake").valid_access.clear();
    drive.list("records").expect("list");
    assert_ne!(token.current(), first);
    // Signed out there: said so.
    fake.lock().expect("fake").valid_refresh.clear();
    fake.lock().expect("fake").valid_access.clear();
    let e = drive.list("records").expect_err("signed out");
    assert!(e.to_string().contains("signed this device out"), "{e}");
    // A place with no token is signed out at once.
    assert!(OneDrive::open_with(endpoints.clone(), "client", Token::new(""), ACCOUNT).is_err());
}

#[test]
fn tokens_are_renewed_once_when_writing_several_at_once() {
    let (endpoints, fake) = fake();
    let token = Token::new("refresh-1");
    let drive = Arc::new(onedrive(&endpoints, &token));
    drive.list("records").expect("list");
    fake.lock().expect("fake").valid_access.clear();
    std::thread::scope(|s| {
        for i in 0..8 {
            let drive = drive.clone();
            s.spawn(move || {
                assert!(
                    drive
                        .replace(&format!("records/p{i}.sw"), b"x")
                        .expect("write")
                );
            });
        }
    });
    let renewed = fake
        .lock()
        .expect("fake")
        .requests
        .iter()
        .filter(|r| *r == "POST /token")
        .count();
    // One at the start, one after the refusal: a refresh token spent twice
    // would have been refused.
    assert_eq!(renewed, 2);
}

#[test]
fn another_account_is_refused() {
    let (endpoints, fake) = fake();
    fake.lock().expect("fake").account = "someone-else".into();
    let drive = onedrive(&endpoints, &Token::new("refresh-1"));
    let e = drive.list("records").expect_err("another account");
    assert!(e.to_string().contains("another Microsoft account"), "{e}");
}

#[test]
fn an_organizations_onedrive_is_refused() {
    let (endpoints, fake) = fake();
    fake.lock().expect("fake").drive_type = "business".into();
    let drive = onedrive(&endpoints, &Token::new("refresh-1"));
    let e = drive.list("records").expect_err("business");
    assert_eq!(e.kind(), io::ErrorKind::Unsupported, "{e}");
}

#[test]
fn onedrive_busy_is_asked_again_after_the_wait_it_says() {
    let (endpoints, fake) = fake();
    let (here, _) = devices(&endpoints, &fake);
    fake.lock().expect("fake").busy = 2;
    assert!(here.replace("records/f.sw", b"f").expect("after the waits"));
    fake.lock().expect("fake").busy = 10;
    let e = here.replace("records/g.sw", b"g").expect_err("still busy");
    assert!(e.to_string().contains("busy"), "{e}");
}

#[test]
fn the_token_goes_to_no_address_elsewhere() {
    let (endpoints, fake) = fake();
    let (here, _) = devices(&endpoints, &fake);
    here.state.lock().expect("state").link = Some("https://example.com/delta?token=1".into());
    let e = here.list("records").expect_err("elsewhere");
    assert!(e.to_string().contains("elsewhere"), "{e}");
}

/// The browser coming back to the loopback port with a code.
fn come_back(url: &str) {
    let query = url.split_once('?').expect("query").1;
    let value = |name: &str| {
        query
            .split('&')
            .find_map(|p| p.strip_prefix(&format!("{name}=")))
            .map(crate::server::query_decoded)
            .expect(name)
    };
    let redirect = value("redirect_uri");
    assert!(redirect.starts_with("http://localhost:"), "{redirect}");
    let port = redirect.rsplit(':').next().expect("port");
    let mut stream = TcpStream::connect((Ipv4Addr::LOCALHOST, port.parse::<u16>().expect("port")))
        .expect("connect");
    write!(
        stream,
        "GET /?code=the-code&state={} HTTP/1.1\r\nHost: localhost\r\n\r\n",
        value("state")
    )
    .expect("write");
    let mut answer = String::new();
    let _ = stream.read_to_string(&mut answer);
}

#[test]
fn signing_in_gives_the_token_and_the_account() {
    let (endpoints, _) = fake();
    let sign_in = SignIn::begin_with(endpoints, "client").expect("begin");
    let url = sign_in.browser_url().to_string();
    assert!(url.contains("code_challenge_method=S256"));
    assert!(url.contains(&query_encoded(SCOPES)));
    std::thread::spawn(move || come_back(&url));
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
fn signing_in_without_the_folder_or_with_an_organization_is_refused() {
    let (endpoints, fake) = fake();
    fake.lock().expect("fake").granted = "User.Read".into();
    let sign_in = SignIn::begin_with(endpoints.clone(), "client").expect("begin");
    let url = sign_in.browser_url().to_string();
    std::thread::spawn(move || come_back(&url));
    let e = sign_in
        .wait(&AtomicBool::new(false))
        .expect_err("no folder");
    assert_eq!(e.kind(), io::ErrorKind::PermissionDenied, "{e}");

    let mut f = fake.lock().expect("fake");
    f.granted = "Files.ReadWrite.AppFolder User.Read".into();
    f.drive_type = "business".into();
    drop(f);
    let sign_in = SignIn::begin_with(endpoints, "client").expect("begin");
    let url = sign_in.browser_url().to_string();
    std::thread::spawn(move || come_back(&url));
    let e = sign_in.wait(&AtomicBool::new(false)).expect_err("business");
    assert_eq!(e.kind(), io::ErrorKind::Unsupported, "{e}");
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

    // Another request's answer, or one from elsewhere: not taken.
    let other = AppSignIn::begin_with(endpoints.clone(), "client").expect("begin");
    let theirs = came_back_to_the_app(other.browser_url(), "code=the-code");
    assert!(sign_in.finish(&theirs).is_err(), "another request");
    assert!(
        sign_in
            .finish(&theirs.replace(APP_REDIRECT, "evil://auth"))
            .is_err(),
        "somewhere else"
    );
    // Refused in the browser.
    let e = sign_in
        .finish(&came_back_to_the_app(&url, "error=access_denied"))
        .expect_err("refused");
    assert_eq!(e.kind(), io::ErrorKind::PermissionDenied, "{e}");

    let (token, account) = sign_in
        .finish(&came_back_to_the_app(&url, "code=the-code"))
        .expect("signed in");
    assert_eq!(token, "refresh-1");
    assert_eq!(account.id, ACCOUNT);
}

/// Against the real OneDrive, with a refresh token of a test account
/// (`SHELLWING_ONEDRIVE_REFRESH`): two devices share a vault, a stale write
/// is refused, and a name taken is refused. Leaves the app folder empty.
/// Skipped without it.
#[test]
fn against_the_real_onedrive() {
    let Ok(refresh) = std::env::var("SHELLWING_ONEDRIVE_REFRESH") else {
        return;
    };
    let token = Token::new(&refresh);
    let here = OneDrive::open(token.clone(), "").expect("open");
    let clean = |d: &OneDrive| {
        for dir in ["records", "attachments", "pairing", "devices"] {
            for name in d.list(dir).expect("list") {
                d.remove(&format!("{dir}/{name}")).expect("clean");
            }
        }
        d.remove("format.json").expect("clean");
    };
    clean(&here);
    // Another device: a token of its own, from the one renewed here.
    let there = OneDrive::open(Token::new(&token.current()), "").expect("open");

    let dir = temp("real");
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
    // The feed tells of others' changes a few seconds late.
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
    // A name another device made: refused (409), not a second file. Made
    // here as new, as before the feed tells of it.
    assert!(there.replace("records/taken.sw", b"one").expect("new"));
    assert!(
        matches!(
            here.create("records/taken.sw", b"two").expect("taken"),
            Made::Taken
        ),
        "409"
    );
    assert_eq!(
        here.read("records/taken.sw").expect("read").as_deref(),
        Some(&b"one"[..])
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

    // Whether OneDrive would push changes over Socket.IO to an app that has
    // only its folder: Graph documents the drive's root and Files.Read.
    for path in [
        "/me/drive/special/approot/subscriptions/socketIo",
        "/me/drive/root/subscriptions/socketIo",
    ] {
        let answer = here.authorized(Method::GET, path, |r| r).expect("asked");
        eprintln!("{path}: {}", answer.status());
    }

    clean(&here);
    let _ = std::fs::remove_dir_all(&dir);
}

#[test]
fn another_devices_change_is_seen_and_this_ones_own_is_not() {
    // Asked between syncs (OneDrive's delta): true only for what another device did.
    let (endpoints, _) = fake();
    let here = onedrive(&endpoints, &Token::new("refresh-1"));
    let there = onedrive(&endpoints, &Token::new("refresh-2"));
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
    let dir = std::env::temp_dir().join(format!("shellwing-OneDrive-quiet-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).expect("dir");
    let (endpoints, fake) = fake();
    let here = onedrive(&endpoints, &Token::new("refresh-1"));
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
    assert_eq!(asked() - before, 1);
    let _ = std::fs::remove_dir_all(&dir);
}

#[test]
fn a_busy_onedrive_says_so_when_looked_at() {
    let (endpoints, fake) = fake();
    let here = onedrive(&endpoints, &Token::new("refresh-1"));
    here.list("records").expect("list");
    fake.lock().expect("fake").busy = 10;
    let e = here.has_changes().expect("can tell").expect_err("busy");
    assert_eq!(e.kind(), io::ErrorKind::ResourceBusy, "{e}");
}
