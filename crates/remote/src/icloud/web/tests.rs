//! The store against a fake CloudKit Web Services: the calls it makes,
//! answered as the real service answered them in the spike
//! (docs/design/sync.md, iCloud › Through the web).

use std::collections::{BTreeMap, HashMap, HashSet};
use std::io::{BufRead, BufReader, Read, Write};
use std::net::{Ipv4Addr, TcpListener, TcpStream};
use std::sync::atomic::{AtomicUsize, Ordering};
use std::sync::{Arc, Mutex};

use shellwing_vault::{Backend, FolderState, MemoryKeys, Vault};

use super::*;
use crate::icloud::ICloud;

const ACCOUNT: &str = "_0123456789abcdef0123456789abcdef";
const API_TOKEN: &str = "api-token";

#[derive(Clone)]
struct Stored {
    tag: u64,
    data: Vec<u8>,
    /// Kept as an asset, not in `data`.
    asset: bool,
}

/// CloudKit, as far as the store knows it, in memory.
struct Fake {
    base: String,
    zone: bool,
    records: BTreeMap<String, Stored>,
    /// Every change, in order: (sequence, name, deleted).
    log: Vec<(u64, String, bool)>,
    sequence: u64,
    /// The web auth tokens that work: each answer gives another, and the
    /// ones before keep working (measured).
    valid: HashSet<String>,
    /// Apple ended the sign-in: no token works.
    signed_out: bool,
    /// The next sync token given is not taken, once.
    forget_token: bool,
    /// The feed gives at most this many changes a call (0: all).
    page: usize,
    /// Answer this many writes `409 TRY_AGAIN_LATER`.
    busy: usize,
    /// Uploaded bytes, by receipt.
    uploads: HashMap<String, Vec<u8>>,
    /// A request to an upload or download address came with a token.
    token_leaked: bool,
    requests: Vec<String>,
    /// Operations in each `records/modify`.
    modify_requests: Vec<usize>,
}

impl Fake {
    fn new(base: String) -> Fake {
        Fake {
            base,
            zone: false,
            records: BTreeMap::new(),
            log: Vec::new(),
            sequence: 0,
            valid: HashSet::from(["web-a".to_string(), "web-b".to_string()]),
            signed_out: false,
            forget_token: false,
            page: 0,
            busy: 0,
            uploads: HashMap::new(),
            token_leaked: false,
            requests: Vec::new(),
            modify_requests: Vec::new(),
        }
    }

    /// One operation of a `records/modify`: its record's answer.
    fn modify(&mut self, op: &Value) -> Value {
        let rec = &op["record"];
        let name = rec["recordName"].as_str().expect("name").to_string();
        if !self.zone {
            return error("ZONE_NOT_FOUND");
        }
        let kind = op["operationType"].as_str().expect("operation");
        let now = self.records.get(&name).map(|s| s.tag);
        let conflict = match kind {
            "create" => now.is_some(),
            "replace" => {
                now.map(|t| t.to_string()) != rec["recordChangeTag"].as_str().map(str::to_string)
            }
            "forceReplace" | "forceDelete" => false,
            other => panic!("operation {other}"),
        };
        if conflict {
            let mut e = error("CONFLICT");
            e["recordName"] = json!(name);
            return e;
        }
        let seq = self.next();
        if kind == "forceDelete" {
            if self.records.remove(&name).is_some() {
                self.log.push((seq, name.clone(), true));
            }
            return json!({"recordName": name, "deleted": true});
        }
        let fields = &rec["fields"];
        let (data, asset) = if let Some(b) = fields["data"]["value"].as_str() {
            assert!(fields.get("asset").is_none(), "one of the two");
            (BASE64.decode(b).expect("base64"), false)
        } else {
            let receipt = fields["asset"]["value"]["receipt"]
                .as_str()
                .expect("receipt");
            (self.uploads.remove(receipt).expect("uploaded"), true)
        };
        self.records.insert(
            name.clone(),
            Stored {
                tag: seq,
                data,
                asset,
            },
        );
        self.log.push((seq, name.clone(), false));
        json!({"recordName": name, "recordChangeTag": seq.to_string()})
    }

    fn next(&mut self) -> u64 {
        self.sequence += 1;
        self.sequence
    }

    fn record_json(&self, name: &str, r: &Stored) -> Value {
        let fields = if r.asset {
            let id = query_encoded(name);
            json!({"asset": {"value": {
                "downloadURL": format!("{}/download/{id}/${{f}}", self.base),
                "size": r.data.len(),
            }}})
        } else {
            json!({"data": {"value": BASE64.encode(&r.data), "type": "BYTES"}})
        };
        json!({
            "recordName": name, "recordType": RECORD_TYPE,
            "recordChangeTag": r.tag.to_string(), "fields": fields, "deleted": false,
        })
    }
}

struct Http {
    method: String,
    path: String,
    query: HashMap<String, String>,
    body: Vec<u8>,
}

fn read_request(stream: &mut TcpStream) -> Option<Http> {
    let mut reader = BufReader::new(stream.try_clone().ok()?);
    let mut line = String::new();
    reader.read_line(&mut line).ok()?;
    let mut parts = line.split_whitespace();
    let (method, target) = (parts.next()?.to_string(), parts.next()?.to_string());
    let mut size = 0usize;
    loop {
        let mut header = String::new();
        reader.read_line(&mut header).ok()?;
        let header = header.trim();
        if header.is_empty() {
            break;
        }
        let (k, v) = header.split_once(':')?;
        if k.eq_ignore_ascii_case("content-length") {
            size = v.trim().parse().ok()?;
        }
    }
    let mut body = vec![0; size];
    reader.read_exact(&mut body).ok()?;
    let (path, query) = target.split_once('?').unwrap_or((&target, ""));
    let query = query
        .split('&')
        .filter_map(|p| p.split_once('='))
        .map(|(k, v)| (k.to_string(), query_decoded(v)))
        .collect();
    Some(Http {
        method,
        path: path.to_string(),
        query,
        body,
    })
}

fn reply(stream: &mut TcpStream, status: u16, token: Option<&str>, body: &[u8]) {
    let extra = token
        .map(|t| format!("X-Apple-CloudKit-Web-Auth-Token: {t}\r\n"))
        .unwrap_or_default();
    let head = format!(
        "HTTP/1.1 {status} X\r\nContent-Length: {}\r\nContent-Type: application/json\r\n{extra}Connection: close\r\n\r\n",
        body.len()
    );
    let _ = stream.write_all(head.as_bytes());
    let _ = stream.write_all(body);
}

fn error(code: &str) -> Value {
    json!({"uuid": "u", "serverErrorCode": code, "reason": code})
}

/// Writes being answered now, and the most there were at once: never two
/// (CloudKit refuses the second).
#[derive(Default)]
struct Writes {
    now: AtomicUsize,
    most: AtomicUsize,
}

fn serve(fake: &Mutex<Fake>, writes: &Writes, stream: &mut TcpStream) {
    let Some(r) = read_request(stream) else {
        return;
    };
    // Uploads and downloads: Apple's content servers, no token.
    if r.path.starts_with("/upload/") || r.path.starts_with("/download/") {
        let mut f = fake.lock().expect("fake");
        if r.query.contains_key("ckWebAuthToken") || r.query.contains_key("ckAPIToken") {
            f.token_leaked = true;
        }
        if let Some(n) = r.path.strip_prefix("/upload/") {
            let receipt = format!("receipt-{n}");
            f.uploads.insert(receipt.clone(), r.body.clone());
            let body = json!({"singleFile": {"receipt": receipt, "size": r.body.len(), "fileChecksum": "c"}});
            return reply(stream, 200, None, body.to_string().as_bytes());
        }
        let rest = r.path.trim_start_matches("/download/");
        let name = query_decoded(rest.split('/').next().unwrap_or_default());
        let data = f.records.get(&name).map(|s| s.data.clone());
        return match data {
            Some(d) => reply(stream, 200, None, &d),
            None => reply(stream, 404, None, b""),
        };
    }
    let write = r.path.ends_with("/records/modify") || r.path.ends_with("/zones/modify");
    if write {
        let now = writes.now.fetch_add(1, Ordering::SeqCst) + 1;
        writes.most.fetch_max(now, Ordering::SeqCst);
        // Long enough for a second write to come in meanwhile.
        std::thread::sleep(std::time::Duration::from_millis(15));
    }
    let (status, body, token) = answer(fake, &r);
    if write {
        writes.now.fetch_sub(1, Ordering::SeqCst);
    }
    reply(
        stream,
        status,
        token.as_deref(),
        body.to_string().as_bytes(),
    );
}

fn answer(fake: &Mutex<Fake>, r: &Http) -> (u16, Value, Option<String>) {
    let mut f = fake.lock().expect("fake");
    let path = r
        .path
        .trim_start_matches("/database/1/c/development/")
        .to_string();
    f.requests.push(format!("{} {path}", r.method));
    assert_eq!(
        r.query.get("ckAPIToken").map(String::as_str),
        Some(API_TOKEN)
    );
    let sent = r.query.get("ckWebAuthToken").cloned().unwrap_or_default();
    if f.signed_out || !f.valid.contains(&sent) {
        let mut body = error("AUTHENTICATION_REQUIRED");
        body["redirectURL"] = json!("https://idmsa.apple.com/IDMSWebAuth/auth?oauth_token=x");
        return (421, body, None);
    }
    let n = f.next();
    let next = format!("web-{n}");
    f.valid.insert(next.clone());
    let token = Some(next);
    let body: Value = serde_json::from_slice(&r.body).unwrap_or(Value::Null);
    let reply = |status: u16, body: Value| (status, body, token.clone());
    match (r.method.as_str(), path.as_str()) {
        ("GET", "public/users/caller") => reply(200, json!({"userRecordName": ACCOUNT})),
        ("POST", "private/zones/modify") => {
            f.zone = true;
            reply(200, json!({"zones": [{"zoneID": {"zoneName": ZONE}}]}))
        }
        ("POST", "private/records/changes") => {
            if !f.zone {
                return reply(404, error("ZONE_NOT_FOUND"));
            }
            let since = match body["syncToken"].as_str() {
                None => 0,
                Some(t) => {
                    if f.forget_token {
                        f.forget_token = false;
                        return reply(400, error("BAD_REQUEST"));
                    }
                    t.trim_start_matches("sync-").parse().expect("sync token")
                }
            };
            let page = if f.page == 0 { usize::MAX } else { f.page };
            let after: Vec<_> = f.log.iter().filter(|(s, ..)| *s > since).cloned().collect();
            let taken: Vec<_> = after.iter().take(page).cloned().collect();
            let upto = taken.last().map_or(since, |(s, ..)| *s);
            // A record once, as it is now, as CloudKit gives it.
            let mut names: Vec<&(u64, String, bool)> = Vec::new();
            for change in taken.iter().rev() {
                if !names.iter().any(|(_, n, _)| *n == change.1) {
                    names.push(change);
                }
            }
            names.reverse();
            let records: Vec<Value> = names
                .into_iter()
                .map(|(_, name, deleted)| match (deleted, f.records.get(name)) {
                    (false, Some(rec)) => f.record_json(name, rec),
                    _ => json!({"recordName": name, "deleted": true}),
                })
                .collect();
            reply(
                200,
                json!({"records": records, "syncToken": format!("sync-{upto}"), "moreComing": after.len() > taken.len()}),
            )
        }
        ("POST", "private/assets/upload") => {
            let n = f.next();
            let url = format!("{}/upload/{n}", f.base);
            reply(
                200,
                json!({"tokens": [{"recordName": body["tokens"][0]["recordName"], "fieldName": "asset", "url": url}]}),
            )
        }
        ("POST", "private/records/modify") => {
            if f.busy > 0 {
                f.busy -= 1;
                return reply(409, error("TRY_AGAIN_LATER"));
            }
            let operations = body["operations"].as_array().expect("operations").clone();
            f.modify_requests.push(operations.len());
            // Each answered apart, in order, none waiting on another.
            let records: Vec<Value> = operations.iter().map(|op| f.modify(op)).collect();
            reply(200, json!({"records": records}))
        }
        _ => reply(400, error("BAD_REQUEST")),
    }
}

fn fake() -> (Endpoints, Arc<Mutex<Fake>>, Arc<Writes>) {
    let listener = TcpListener::bind((Ipv4Addr::LOCALHOST, 0)).expect("bind");
    let base = format!(
        "http://127.0.0.1:{}",
        listener.local_addr().expect("addr").port()
    );
    let state = Arc::new(Mutex::new(Fake::new(base.clone())));
    let writes = Arc::new(Writes::default());
    let (served, counted) = (state.clone(), writes.clone());
    std::thread::spawn(move || {
        for stream in listener.incoming().flatten() {
            let (fake, writes) = (served.clone(), counted.clone());
            std::thread::spawn(move || {
                let mut stream = stream;
                serve(&fake, &writes, &mut stream);
            });
        }
    });
    let endpoints = Endpoints {
        api: format!("{base}/database/1/c/development"),
        api_token: API_TOKEN.into(),
    };
    (endpoints, state, writes)
}

/// A round that begins later than [`ROUND`](crate::icloud::ROUND) after
/// the last: the engine's next sync.
fn later(c: &ICloud) {
    {
        let mut state = c.state().expect("state");
        if let Some(at) = state.pulled {
            state.pulled = at.checked_sub(crate::icloud::ROUND);
        }
    }
    c.refresh().expect("refresh");
}

fn store(endpoints: &Endpoints, token: &str) -> (WebStore, Token) {
    let token = Token::new(token);
    (
        WebStore::with(endpoints.clone(), token.clone()).expect("store"),
        token,
    )
}

fn temp(name: &str) -> std::path::PathBuf {
    let dir = std::env::temp_dir().join(format!(
        "shellwing-icloud-web-{name}-{}",
        std::process::id()
    ));
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).expect("dir");
    dir
}

#[test]
fn two_devices_share_a_vault_through_the_web() {
    let dir = temp("share");
    let (endpoints, fake, writes) = fake();
    let (a_store, a_token) = store(&endpoints, "web-a");
    let (b_store, _) = store(&endpoints, "web-b");
    let here = ICloud::with(Arc::new(a_store), ACCOUNT);
    let there = ICloud::with(Arc::new(b_store), ACCOUNT);
    let a = Vault::open(&dir.join("a.db"), &MemoryKeys::default()).expect("a");
    let b = Vault::open(&dir.join("b.db"), &MemoryKeys::default()).expect("b");

    assert!(here.list("records").expect("no zone yet: empty").is_empty());
    a.set_password("deploy@web", "from-a").expect("save");
    for i in 0..12 {
        a.set_password(&format!("h{i}@web"), "x").expect("save");
    }
    let key = a.start_sync(&here).expect("start").to_string();
    a.sync(&here).expect("sync a");
    assert!(
        fake.lock().expect("fake").zone,
        "the first save made the zone"
    );
    assert_eq!(b.folder_state(&there).expect("state"), FolderState::Other);
    b.join(&there, &key).expect("join");
    b.sync(&there).expect("sync b");
    let password = |v: &Vault, h: &str| v.password(h).expect("read").map(|p| p.to_string());
    assert_eq!(password(&b, "h11@web").as_deref(), Some("x"));

    b.set_password("deploy@web", "from-b").expect("edit");
    b.sync(&there).expect("sync b");
    later(&here);
    a.sync(&here).expect("sync a");
    assert_eq!(password(&a, "deploy@web").as_deref(), Some("from-b"));

    // Each answer gave the next token, which is what the device holds now.
    let now = a_token.current();
    assert!(now.starts_with("web-") && now != "web-a", "renewed: {now}");
    assert!(fake.lock().expect("fake").valid.contains(&now));
    assert_eq!(
        writes.most.load(Ordering::SeqCst),
        1,
        "never two writes at once"
    );
}

#[test]
fn eight_saves_at_once_go_one_after_another() {
    let (endpoints, _fake, writes) = fake();
    let (s, _) = store(&endpoints, "web-a");
    let s = Arc::new(s);
    std::thread::scope(|scope| {
        for i in 0..8 {
            let s = s.clone();
            scope.spawn(move || {
                let saved = s
                    .save(&format!("records/p{i}.sw"), b"x", &Expect::Absent)
                    .expect("save");
                assert!(matches!(saved, Saved::Done(_)));
            });
        }
    });
    assert_eq!(writes.most.load(Ordering::SeqCst), 1);
}

#[test]
fn records_are_saved_many_in_a_request_each_answered_apart() {
    let (endpoints, fake, _writes) = fake();
    let (s, _) = store(&endpoints, "web-a");
    let save = |name: &str, expect: Expect| Save {
        name: name.into(),
        data: b"ours".to_vec(),
        expect,
    };
    // The first makes the zone, then all three go in one request.
    let saved = s
        .save_all(&[
            save("records/a.sw", Expect::Absent),
            save("records/b.sw", Expect::Absent),
            save("records/c.sw", Expect::Absent),
        ])
        .expect("saved");
    assert!(
        saved.iter().all(|s| matches!(s, Saved::Done(_))),
        "{saved:?}"
    );
    let Saved::Done(b) = saved[1].clone() else {
        unreachable!()
    };
    // A create of a name there, a replace of a stale tag: refused, apart
    // from the one between them.
    let saved = s
        .save_all(&[
            save("records/a.sw", Expect::Absent),
            save("records/b.sw", Expect::Version(b)),
            save("records/c.sw", Expect::Version(version("1"))),
        ])
        .expect("saved");
    assert!(
        matches!(saved[..], [Saved::Changed, Saved::Done(_), Saved::Changed]),
        "{saved:?}"
    );
    assert_eq!(fake.lock().expect("fake").modify_requests, [3, 3, 3]);
}

#[test]
fn a_big_vault_goes_up_through_the_web_in_a_few_requests() {
    let (endpoints, fake, _writes) = fake();
    let (s, _) = store(&endpoints, "web-a");
    let here = ICloud::with(Arc::new(s), ACCOUNT);
    let dir = temp("web-batches");
    let a = Vault::open(&dir.join("a.db"), &MemoryKeys::default()).expect("a");
    for i in 0..150 {
        a.set_password(&format!("h{i}@web"), "x").expect("save");
    }
    a.start_sync(&here).expect("start");
    a.sync(&here).expect("sync");
    let requests = fake.lock().expect("fake").modify_requests.clone();
    let records: usize = requests.iter().filter(|n| **n > 1).sum();
    assert_eq!(records, 150, "{requests:?}");
    assert!(requests.len() < 10, "{requests:?}");
    assert_eq!(here.list("records").expect("list").len(), 150);
    let _ = std::fs::remove_dir_all(&dir);
}

#[test]
fn saves_are_conditional_as_on_the_devices() {
    let (endpoints, _fake, _writes) = fake();
    let (s, _) = store(&endpoints, "web-a");
    let Saved::Done(first) = s
        .save("records/a.sw", b"one", &Expect::Absent)
        .expect("create")
    else {
        panic!("not saved");
    };
    assert!(first.fields.is_empty(), "the tag alone");
    assert_eq!(
        s.save("records/a.sw", b"dup", &Expect::Absent)
            .expect("create again"),
        Saved::Changed,
        "a name that exists"
    );
    let Saved::Done(second) = s
        .save("records/a.sw", b"two", &Expect::Version(first.clone()))
        .expect("replace")
    else {
        panic!("not saved");
    };
    assert_eq!(
        s.save("records/a.sw", b"three", &Expect::Version(first))
            .expect("stale"),
        Saved::Changed,
        "a stale tag"
    );
    assert!(matches!(
        s.save("records/a.sw", b"four", &Expect::Any).expect("over"),
        Saved::Done(_)
    ));
    s.delete("records/a.sw").expect("delete");
    s.delete("records/a.sw").expect("gone already: fine");
    let changes = s.changes(None).expect("feed").expect("taken");
    assert_eq!(changes.deleted, vec!["records/a.sw".to_string()]);
    let _ = second;
}

#[test]
fn a_big_file_is_an_asset_and_no_token_goes_to_the_content_servers() {
    let (endpoints, fake, _writes) = fake();
    let (s, _) = store(&endpoints, "web-a");
    let big: Vec<u8> = (0..900_000u32).map(|i| (i % 251) as u8).collect();
    assert!(matches!(
        s.save("attachments/x", &big, &Expect::Absent)
            .expect("save"),
        Saved::Done(_)
    ));
    assert!(fake.lock().expect("fake").records["attachments/x"].asset);
    let (other, _) = store(&endpoints, "web-b");
    let changes = other.changes(None).expect("feed").expect("taken");
    assert_eq!(changes.changed[0].data, big);
    // Smaller again: the bytes, the asset gone.
    let tag = changes.changed[0].version.clone();
    assert!(matches!(
        s.save("attachments/x", b"small", &Expect::Version(tag))
            .expect("save"),
        Saved::Done(_)
    ));
    let f = fake.lock().expect("fake");
    assert!(!f.records["attachments/x"].asset);
    assert!(!f.token_leaked, "no token to an upload or download address");
}

#[test]
fn a_write_refused_for_another_is_tried_again_then_given_up() {
    let (endpoints, fake, _writes) = fake();
    let (s, _) = store(&endpoints, "web-a");
    s.save("records/a.sw", b"one", &Expect::Any)
        .expect("makes the zone");
    fake.lock().expect("fake").busy = 2;
    s.save("records/b.sw", b"two", &Expect::Any)
        .expect("after two waits");
    fake.lock().expect("fake").busy = 10;
    let e = s
        .save("records/c.sw", b"three", &Expect::Any)
        .expect_err("busy");
    assert!(e.to_string().contains("busy"), "{e}");
    // Told apart, for the sync worker to let iCloud be a while.
    assert_eq!(e.kind(), io::ErrorKind::ResourceBusy);
}

#[test]
fn the_feed_pages_and_starts_over_from_a_token_not_taken() {
    let (endpoints, fake, _writes) = fake();
    let (s, _) = store(&endpoints, "web-a");
    assert_eq!(
        s.changes(None).expect("no zone").expect("empty"),
        Changes::default()
    );
    for i in 0..5 {
        s.save(&format!("records/r{i}.sw"), b"x", &Expect::Absent)
            .expect("save");
    }
    fake.lock().expect("fake").page = 2;
    let first = s.changes(None).expect("feed").expect("taken");
    assert_eq!(first.changed.len(), 2);
    assert!(first.more);
    let second = s.changes(Some(&first.token)).expect("feed").expect("taken");
    assert_eq!(second.changed.len(), 2);
    fake.lock().expect("fake").forget_token = true;
    assert_eq!(
        s.changes(Some(&second.token)).expect("feed"),
        None,
        "from nothing"
    );
}

#[test]
fn signed_out_says_to_sign_in_again() {
    let (endpoints, fake, _writes) = fake();
    let (s, _) = store(&endpoints, "web-a");
    assert_eq!(s.account().expect("account"), ACCOUNT);
    fake.lock().expect("fake").signed_out = true;
    let e = s.changes(None).expect_err("signed out");
    assert_eq!(e.kind(), io::ErrorKind::PermissionDenied);
    assert!(e.to_string().contains("sign in again"), "{e}");
}

#[test]
fn no_answer_says_why_and_not_the_token() {
    // A port nobody listens on any more.
    let port = TcpListener::bind((Ipv4Addr::LOCALHOST, 0))
        .expect("bind")
        .local_addr()
        .expect("addr")
        .port();
    let endpoints = Endpoints {
        api: format!("http://127.0.0.1:{port}/d"),
        api_token: API_TOKEN.into(),
    };
    let (s, _) = store(&endpoints, "web-secret");
    let e = s.account().expect_err("nobody there").to_string();
    assert!(!e.contains("web-secret"), "{e}");
    assert!(e.contains("error sending request: "), "and why: {e}");
}

#[test]
fn an_earlier_token_keeps_working() {
    let (endpoints, _fake, _writes) = fake();
    let (s, token) = store(&endpoints, "web-a");
    s.account().expect("first");
    assert_ne!(token.current(), "web-a");
    let (again, _) = store(&endpoints, "web-a");
    assert_eq!(again.account().expect("the first token again"), ACCOUNT);
}

#[test]
fn the_build_picks_the_environment() {
    let apple = Endpoints::apple().expect("offered in debug and release builds");
    let environment = if cfg!(debug_assertions) {
        "/development"
    } else {
        "/production"
    };
    assert!(apple.api.ends_with(environment), "{}", apple.api);
    assert!(offered());
}

#[test]
fn signing_in_starts_at_apples_page() {
    let (endpoints, _fake, _writes) = fake();
    let url = sign_in_address_at(&endpoints).expect("address");
    assert!(url.starts_with("https://idmsa.apple.com/"), "{url}");
}

#[test]
fn the_token_comes_back_in_the_callback() {
    let at = |a: &str| token_from_callback(a);
    assert_eq!(
        at("cloudkit-icloud.com.hivepaas.shellwing://?ckWebAuthToken=11%2Bab%2F%3D_x&ckSession=11%2Bab").as_deref(),
        Some("11+ab/=_x")
    );
    // Pasted as a browser shows it: a `+` left as it is.
    assert_eq!(
        at("cloudkit-icloud.com.hivepaas.shellwing:/?ckSession=s&ckWebAuthToken=11+ab/=")
            .as_deref(),
        Some("11+ab/=")
    );
    assert_eq!(
        at("cloudkit-icloud.com.hivepaas.shellwing://?ckWebAuthToken="),
        None
    );
    assert_eq!(at("https://example.com/"), None);
}

#[test]
fn signing_in_waits_for_what_comes_back() {
    let (endpoints, fake, _writes) = fake();
    assert!(is_callback(
        "cloudkit-icloud.com.hivepaas.shellwing://?ckWebAuthToken=x"
    ));
    assert!(!is_callback("cloudkit-icloud.com.hivepaas.shellwingx://"));
    assert!(!is_callback("web-1"));

    // Through the scheme: the address, its token for this device.
    let sign_in = SignIn::begin_with(endpoints.clone()).expect("begin");
    assert!(
        sign_in
            .browser_url()
            .starts_with("https://idmsa.apple.com/")
    );
    assert!(!deliver(
        "cloudkit-icloud.com.hivepaas.shellwing://?ckSession=s"
    ));
    assert!(deliver(
        "cloudkit-icloud.com.hivepaas.shellwing://?ckWebAuthToken=web-a"
    ));
    let (token, account) = sign_in.wait(&AtomicBool::new(false)).expect("signed in");
    assert_eq!(account, ACCOUNT);
    assert_ne!(token, "web-a", "the newest, from the answer");
    assert!(fake.lock().expect("fake").valid.contains(&token));

    // Pasted: the token alone, around spaces; one iCloud does not take.
    let sign_in = SignIn::begin_with(endpoints.clone()).expect("begin");
    assert!(deliver("  web-b\n"));
    assert_eq!(
        sign_in.wait(&AtomicBool::new(false)).expect("signed in").1,
        ACCOUNT
    );
    let sign_in = SignIn::begin_with(endpoints.clone()).expect("begin");
    assert!(deliver("not-a-token"));
    let e = sign_in.wait(&AtomicBool::new(false)).expect_err("refused");
    assert_eq!(e.kind(), io::ErrorKind::PermissionDenied);

    // Cancelled, and replaced by a newer one.
    let sign_in = SignIn::begin_with(endpoints.clone()).expect("begin");
    let e = sign_in.wait(&AtomicBool::new(true)).expect_err("cancelled");
    assert_eq!(e.kind(), io::ErrorKind::Interrupted);
    let older = SignIn::begin_with(endpoints.clone()).expect("begin");
    let _newer = SignIn::begin_with(endpoints).expect("begin");
    let e = older.wait(&AtomicBool::new(false)).expect_err("replaced");
    assert_eq!(e.kind(), io::ErrorKind::Interrupted);
}
