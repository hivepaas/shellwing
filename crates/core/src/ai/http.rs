//! AI clients over MCP's Streamable HTTP, on this computer's loopback
//! (docs/design/ai-http.md), beside `shellwing mcp` and its socket. Off
//! until the person turns it on; the client's token is its bearer.
//!
//! `POST /mcp` takes a message or a batch, each answered by
//! [`mcp::answer`] as a line from the socket is: as JSON, or as a stream of
//! events where the client asked for progress. `DELETE /mcp` ends a session.
//! `GET /mcp/whoami` says which shellwing listens, so that another one
//! finding the port taken can say by whom.

use std::collections::HashMap;
use std::convert::Infallible;
use std::net::Ipv4Addr;
use std::sync::{Arc, Mutex};
use std::time::{Duration, Instant};

use bytes::Bytes;
use http_body_util::combinators::UnsyncBoxBody;
use http_body_util::{BodyExt, Full, Limited, StreamBody};
use hyper::body::{Frame, Incoming};
use hyper::header::{self, HeaderValue};
use hyper::{Method, Request, Response, StatusCode};
use serde_json::{Value, json};
use shellwing_config::AiClient;
use tokio::io::{AsyncReadExt, AsyncWriteExt};
use tokio::net::TcpListener;
use tokio::sync::{mpsc, watch};

use super::{Hub, mcp};

/// A request's body at the most: `write_file` takes 8 MB
/// ([`super::files::MOST_WRITE`]), about 11 MB in base64.
const MOST_BODY: usize = 16 * 1024 * 1024;

/// A session unused this long ends by itself.
const IDLE: Duration = Duration::from_secs(30 * 60);

/// How often a port that could not be taken is tried again.
const RETRY: Duration = Duration::from_secs(30);

/// How long the program holding the port is given to say who it is.
const ASK_WHO: Duration = Duration::from_secs(2);

/// Tokens refused in a minute before each further one waits.
const REFUSED_FREELY: u32 = 10;

const SESSION: &str = "mcp-session-id";
const VERSION: &str = "mcp-protocol-version";

type Body = UnsyncBoxBody<Bytes, Infallible>;

/// What the endpoint is now.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Status {
    Off,
    Listening(u16),
    /// Another shellwing listens there: its config directory's tag
    /// ([`super::socket::config_tag`]).
    TakenByShellwing {
        port: u16,
        config: String,
    },
    /// Another program holds the port.
    TakenByOther(u16),
    /// It could not listen, for another reason.
    Failed {
        port: u16,
        why: String,
    },
}

/// The endpoint, listening where it is asked to, or trying to: turned on,
/// off or to another port with [`Http::set`]. Dropped, it stops.
pub struct Http {
    want: watch::Sender<Option<u16>>,
    status: Arc<Mutex<Status>>,
}

impl Http {
    /// Starts it on `rt`: on `port` of 127.0.0.1, or off (None). `tag` is
    /// this app's config directory's, which `whoami` says.
    pub fn start(
        hub: Arc<Hub>,
        rt: &tokio::runtime::Handle,
        tag: String,
        port: Option<u16>,
    ) -> Http {
        let (want, asked) = watch::channel(port);
        let status = Arc::new(Mutex::new(Status::Off));
        rt.spawn(keep(hub, tag, asked, status.clone()));
        Http { want, status }
    }

    /// Listens on `port`, or stops (None).
    pub fn set(&self, port: Option<u16>) {
        self.want.send_replace(port);
    }

    /// Tries the port again now, without waiting for the next try.
    pub fn retry(&self) {
        self.want.send_modify(|_| {});
    }

    pub fn status(&self) -> Status {
        self.status.lock().map(|s| s.clone()).unwrap_or(Status::Off)
    }
}

/// Keeps the endpoint as asked until [`Http`] is dropped: listening, or
/// saying why not and trying again every [`RETRY`]. Never another port
/// than the one asked: the configs given to clients name it.
async fn keep(
    hub: Arc<Hub>,
    tag: String,
    mut asked: watch::Receiver<Option<u16>>,
    status: Arc<Mutex<Status>>,
) {
    let say = |now: Status| {
        let changed = status.lock().map(|mut s| {
            let changed = *s != now;
            *s = now.clone();
            changed
        });
        if changed.unwrap_or(false) {
            hub.http_status(now);
        }
    };
    loop {
        let Some(port) = *asked.borrow_and_update() else {
            say(Status::Off);
            if asked.changed().await.is_err() {
                return;
            }
            continue;
        };
        match TcpListener::bind((Ipv4Addr::LOCALHOST, port)).await {
            Ok(listener) => {
                say(Status::Listening(port));
                tokio::select! {
                    ended = serve(hub.clone(), listener, port, tag.clone()) => {
                        let why = ended.err().map_or_else(|| "it stopped".to_string(), |e| e.to_string());
                        say(Status::Failed { port, why });
                    }
                    changed = asked.changed() => {
                        if changed.is_err() {
                            return;
                        }
                        continue;
                    }
                }
            }
            Err(e) if e.kind() == std::io::ErrorKind::AddrInUse => say(who_holds(port).await),
            Err(e) => say(Status::Failed {
                port,
                why: e.to_string(),
            }),
        }
        tokio::select! {
            _ = tokio::time::sleep(RETRY) => {}
            changed = asked.changed() => {
                if changed.is_err() {
                    return;
                }
            }
        }
    }
}

/// Who holds `port` on 127.0.0.1, as it says at `/mcp/whoami`.
pub async fn who_holds(port: u16) -> Status {
    let asked = async {
        let mut s = tokio::net::TcpStream::connect((Ipv4Addr::LOCALHOST, port))
            .await
            .ok()?;
        let ask = format!(
            "GET /mcp/whoami HTTP/1.1\r\nHost: 127.0.0.1:{port}\r\nConnection: close\r\n\r\n"
        );
        s.write_all(ask.as_bytes()).await.ok()?;
        let mut said = Vec::new();
        s.take(16 * 1024).read_to_end(&mut said).await.ok()?;
        let said = String::from_utf8_lossy(&said);
        let (_, body) = said.split_once("\r\n\r\n")?;
        let who: Value = serde_json::from_str(body.trim()).ok()?;
        (who["app"] == "shellwing")
            .then(|| who["config"].as_str().map(str::to_string))
            .flatten()
    };
    match tokio::time::timeout(ASK_WHO, asked).await {
        Ok(Some(config)) => Status::TakenByShellwing { port, config },
        _ => Status::TakenByOther(port),
    }
}

/// The first port after `port` free on 127.0.0.1 now, within the next 200.
pub fn free_after(port: u16) -> Option<u16> {
    (port.saturating_add(1)..=port.saturating_add(200))
        .find(|p| std::net::TcpListener::bind((Ipv4Addr::LOCALHOST, *p)).is_ok())
}

/// What every connection to one listener shares.
struct Shared {
    hub: Arc<Hub>,
    port: u16,
    tag: String,
    sessions: Mutex<HashMap<String, Session>>,
    /// Tokens refused lately: since when, how many.
    refused: Mutex<(Instant, u32)>,
}

struct Session {
    client: String,
    last: Instant,
}

impl Shared {
    /// A new session for `client`, counted as connected while it lasts.
    fn open(&self, client: &AiClient) -> String {
        let mut b = [0u8; 16];
        let _ = getrandom::fill(&mut b);
        let id: String = b.iter().map(|x| format!("{x:02x}")).collect();
        let Ok(mut sessions) = self.sessions.lock() else {
            return id;
        };
        let first = !sessions.values().any(|s| s.client == client.id);
        sessions.insert(
            id.clone(),
            Session {
                client: client.id.clone(),
                last: Instant::now(),
            },
        );
        drop(sessions);
        if first {
            self.hub
                .client_connected(&client.id, super::Via::Http, true);
        }
        id
    }

    /// Whether `id` is a session of `client`'s, used now.
    fn touch(&self, id: &str, client: &str) -> bool {
        self.sessions.lock().is_ok_and(|mut sessions| {
            sessions.get_mut(id).is_some_and(|s| {
                let mine = s.client == client;
                if mine {
                    s.last = Instant::now();
                }
                mine
            })
        })
    }

    /// Ends the sessions `ends` picks; a client left with none went.
    fn end(&self, ends: impl Fn(&str, &Session) -> bool) {
        let gone: Vec<String> = {
            let Ok(mut sessions) = self.sessions.lock() else {
                return;
            };
            let ended: Vec<(String, String)> = sessions
                .iter()
                .filter(|(id, s)| ends(id, s))
                .map(|(id, s)| (id.clone(), s.client.clone()))
                .collect();
            for (id, _) in &ended {
                sessions.remove(id);
            }
            let mut gone: Vec<String> = ended
                .into_iter()
                .map(|(_, c)| c)
                .filter(|c| !sessions.values().any(|s| &s.client == c))
                .collect();
            gone.dedup();
            gone
        };
        for client in gone {
            self.hub.client_connected(&client, super::Via::Http, false);
        }
    }

    /// A token refused: after [`REFUSED_FREELY`] in a minute, each waits a
    /// second, so that guessing goes slowly.
    async fn refused(&self) {
        let slow = self.refused.lock().is_ok_and(|mut r| {
            if r.0.elapsed() > Duration::from_secs(60) {
                *r = (Instant::now(), 0);
            }
            r.1 += 1;
            r.1 > REFUSED_FREELY
        });
        if slow {
            tokio::time::sleep(Duration::from_secs(1)).await;
        }
    }
}

impl Drop for Shared {
    /// The listener stopped: its sessions' clients went.
    fn drop(&mut self) {
        self.end(|_, _| true);
    }
}

/// Serves AI clients on `listener` (`port` of 127.0.0.1) until it fails or
/// this is dropped, which ends its connections and sessions too.
pub async fn serve(
    hub: Arc<Hub>,
    listener: TcpListener,
    port: u16,
    tag: String,
) -> std::io::Result<()> {
    let shared = Arc::new(Shared {
        hub,
        port,
        tag,
        sessions: Mutex::default(),
        refused: Mutex::new((Instant::now(), 0)),
    });
    let mut connections = tokio::task::JoinSet::new();
    let idle = shared.clone();
    connections.spawn(async move {
        loop {
            tokio::time::sleep(Duration::from_secs(60)).await;
            idle.end(|_, s| s.last.elapsed() > IDLE);
        }
    });
    loop {
        let (stream, _) = listener.accept().await?;
        while connections.try_join_next().is_some() {}
        let shared = shared.clone();
        connections.spawn(async move {
            let service = hyper::service::service_fn(move |req| {
                let shared = shared.clone();
                async move { Ok::<_, Infallible>(handle(&shared, req).await) }
            });
            let _ = hyper::server::conn::http1::Builder::new()
                .serve_connection(hyper_util::rt::TokioIo::new(stream), service)
                .await;
        });
    }
}

fn said(status: StatusCode, content_type: &str, body: impl Into<Bytes>) -> Response<Body> {
    let mut r = Response::new(Full::new(body.into()).boxed_unsync());
    *r.status_mut() = status;
    r.headers_mut().insert(
        header::CONTENT_TYPE,
        HeaderValue::from_str(content_type).unwrap_or(HeaderValue::from_static("text/plain")),
    );
    r
}

fn text(status: StatusCode, why: &str) -> Response<Body> {
    said(
        status,
        "text/plain; charset=utf-8",
        super::socket::refused_because(why),
    )
}

/// Only this computer, under its own names: a page in a browser always
/// says where it comes from (`Origin`), and one reached through DNS
/// rebinding names another host.
fn from_here(req: &Request<Incoming>, port: u16) -> bool {
    if req.headers().contains_key(header::ORIGIN) {
        return false;
    }
    req.headers()
        .get(header::HOST)
        .and_then(|h| h.to_str().ok())
        .is_some_and(|h| {
            let h = h.to_ascii_lowercase();
            h == format!("127.0.0.1:{port}") || h == format!("localhost:{port}")
        })
}

async fn handle(shared: &Shared, req: Request<Incoming>) -> Response<Body> {
    if !from_here(&req, shared.port) {
        return text(
            StatusCode::FORBIDDEN,
            "only programs on this computer, at 127.0.0.1, may call; never a browser",
        );
    }
    match (req.method(), req.uri().path()) {
        (&Method::GET, "/mcp/whoami") => said(
            StatusCode::OK,
            "application/json",
            json!({"app": "shellwing", "config": shared.tag}).to_string(),
        ),
        (&Method::POST, "/mcp") => post(shared, req).await,
        (&Method::DELETE, "/mcp") => delete(shared, &req).await,
        // Nothing is sent unasked: there is no stream to open.
        (_, "/mcp") => {
            let mut r = text(
                StatusCode::METHOD_NOT_ALLOWED,
                "POST a message, or DELETE the session",
            );
            r.headers_mut()
                .insert(header::ALLOW, HeaderValue::from_static("POST, DELETE"));
            r
        }
        _ => text(StatusCode::NOT_FOUND, "MCP is at /mcp"),
    }
}

/// The client whose token the request bears, else the answer saying why.
async fn client_of(
    shared: &Shared,
    req: &Request<Incoming>,
) -> Result<AiClient, Box<Response<Body>>> {
    let token = req
        .headers()
        .get(header::AUTHORIZATION)
        .and_then(|v| v.to_str().ok())
        .and_then(|v| {
            v.get(..7)
                .filter(|b| b.eq_ignore_ascii_case("bearer "))
                .map(|_| v[7..].trim().to_string())
        })
        .filter(|t| !t.is_empty());
    if let Some(client) = token.as_deref().and_then(|t| shared.hub.client(t)) {
        return Ok(client);
    }
    shared.hub.token_refused(super::Via::Http);
    shared.refused().await;
    let why = if token.is_none() {
        "this client has no token: send the one Settings › AI gave it as `Authorization: Bearer …`"
    } else {
        "this client's token is not known: add the client again in Settings › AI"
    };
    let mut r = text(StatusCode::UNAUTHORIZED, why);
    r.headers_mut()
        .insert(header::WWW_AUTHENTICATE, HeaderValue::from_static("Bearer"));
    Err(Box::new(r))
}

fn session_of(req: &Request<Incoming>) -> Option<String> {
    req.headers()
        .get(SESSION)
        .and_then(|v| v.to_str().ok())
        .map(str::to_string)
}

async fn delete(shared: &Shared, req: &Request<Incoming>) -> Response<Body> {
    let client = match client_of(shared, req).await {
        Ok(c) => c,
        Err(r) => return *r,
    };
    let Some(id) = session_of(req).filter(|id| shared.touch(id, &client.id)) else {
        return text(StatusCode::NOT_FOUND, "no such session");
    };
    shared.end(|s, _| s == id);
    text(StatusCode::OK, "the session ended")
}

async fn post(shared: &Shared, req: Request<Incoming>) -> Response<Body> {
    let client = match client_of(shared, &req).await {
        Ok(c) => c,
        Err(r) => return *r,
    };
    if let Some(v) = req.headers().get(VERSION).and_then(|v| v.to_str().ok())
        && !mcp::VERSIONS.contains(&v)
    {
        return text(
            StatusCode::BAD_REQUEST,
            &format!("MCP {v} is not spoken here: {}", mcp::VERSIONS.join(", ")),
        );
    }
    let session = session_of(&req);
    let body = match Limited::new(req.into_body(), MOST_BODY).collect().await {
        Ok(b) => b.to_bytes(),
        Err(e) if e.is::<http_body_util::LengthLimitError>() => {
            return text(
                StatusCode::PAYLOAD_TOO_LARGE,
                "a request is 16 MB at the most",
            );
        }
        Err(e) => return text(StatusCode::BAD_REQUEST, &e.to_string()),
    };
    let msg: Value = match serde_json::from_slice(&body) {
        Ok(v) => v,
        Err(e) => {
            return said(
                StatusCode::BAD_REQUEST,
                "application/json",
                json!({"jsonrpc": "2.0", "id": null,
                       "error": {"code": -32700, "message": format!("not JSON: {e}")}})
                .to_string(),
            );
        }
    };
    let batch = msg.is_array();
    let msgs = match msg {
        Value::Array(all) => all,
        one => vec![one],
    };
    let opened = if msgs.iter().any(|m| m["method"] == "initialize") {
        Some(shared.open(&client))
    } else {
        match session.as_deref() {
            None => {
                return text(
                    StatusCode::BAD_REQUEST,
                    "no Mcp-Session-Id: initialize first",
                );
            }
            Some(id) if !shared.touch(id, &client.id) => {
                return text(
                    StatusCode::NOT_FOUND,
                    "the session is not known (it ended, or shellwing started again): initialize again",
                );
            }
            Some(_) => None,
        }
    };
    // Notifications and the client's answers get none.
    let asked: Vec<Value> = msgs
        .into_iter()
        .filter(|m| m.get("id").is_some() && m.get("method").is_some())
        .collect();
    let mut r = if asked.is_empty() {
        said(StatusCode::ACCEPTED, "text/plain", "")
    } else {
        answer(&shared.hub, &client, asked, batch).await
    };
    if let Some(id) = opened.and_then(|id| HeaderValue::from_str(&id).ok()) {
        r.headers_mut().insert(SESSION, id);
    }
    r
}

/// The answers to `asked`, each worked out on its own as on the socket:
/// JSON, or a stream of events (its progress, then its answer) where the
/// client asked for progress.
async fn answer(
    hub: &Arc<Hub>,
    client: &AiClient,
    asked: Vec<Value>,
    batch: bool,
) -> Response<Body> {
    let streamed = asked
        .iter()
        .any(|m| m.pointer("/params/_meta/progressToken").is_some());
    let count = asked.len();
    let (progress, progressed) = mpsc::unbounded_channel::<Value>();
    let (answers, mut answered) = mpsc::unbounded_channel::<Value>();
    for msg in asked {
        let (hub, client, progress, answers) = (
            hub.clone(),
            client.clone(),
            progress.clone(),
            answers.clone(),
        );
        tokio::spawn(async move {
            if let Some(a) = mcp::answer(&hub, &client, &msg, &progress).await {
                let _ = answers.send(a);
            }
        });
    }
    drop((progress, answers));
    if !streamed {
        let mut all = Vec::with_capacity(count);
        while let Some(a) = answered.recv().await {
            all.push(a);
        }
        let body = if batch {
            Value::Array(all)
        } else {
            all.into_iter().next().unwrap_or(Value::Null)
        };
        return said(StatusCode::OK, "application/json", body.to_string());
    }
    let events = futures_util::stream::unfold(
        (progressed, answered, count),
        |(mut progressed, mut answered, left)| async move {
            if left == 0 {
                return None;
            }
            // Progress said before the answer it leads to.
            let (msg, left) = tokio::select! {
                biased;
                Some(p) = progressed.recv() => (p, left),
                a = answered.recv() => (a?, left - 1),
            };
            let event = Frame::data(Bytes::from(format!("event: message\ndata: {msg}\n\n")));
            Some((Ok::<_, Infallible>(event), (progressed, answered, left)))
        },
    );
    let mut r = Response::new(StreamBody::new(events).boxed_unsync());
    r.headers_mut().insert(
        header::CONTENT_TYPE,
        HeaderValue::from_static("text/event-stream"),
    );
    r.headers_mut()
        .insert(header::CACHE_CONTROL, HeaderValue::from_static("no-cache"));
    r
}

#[cfg(test)]
mod tests {
    use super::*;
    use shellwing_config::AiState;
    use tokio::runtime::Handle;

    const TOKEN: &str = "shw_t";

    fn hub() -> Arc<Hub> {
        struct None_;
        impl shellwing_ssh::Secrets for None_ {
            fn password(&self, _: &str) -> Option<String> {
                None
            }
            fn passphrase(&self, _: &str) -> Option<String> {
                None
            }
            fn learned(&self, _: shellwing_ssh::Learned) {}
        }
        let (tx, _rx) = async_channel::unbounded();
        let hub = Hub::new(
            Handle::current(),
            Arc::new(None_),
            &shellwing_config::Ssh::default(),
            None,
            tx,
        );
        hub.set_state(AiState {
            clients: vec![AiClient {
                id: "c1".into(),
                kind: "claude-code".into(),
                name: "Some agent".into(),
                token_sha256: super::super::token_hash(TOKEN),
                added_at: 0,
                paused: false,
                folders: vec![],
                http_port: None,
                last_seen: None,
            }],
            ..AiState::default()
        });
        hub
    }

    /// An endpoint on a free port, tagged `tag`: the port.
    async fn endpoint(tag: &str) -> u16 {
        let listener = TcpListener::bind((Ipv4Addr::LOCALHOST, 0))
            .await
            .expect("bind");
        let port = listener.local_addr().expect("addr").port();
        tokio::spawn(serve(hub(), listener, port, tag.to_string()));
        port
    }

    struct Answer {
        status: u16,
        headers: Vec<(String, String)>,
        body: String,
    }

    impl Answer {
        fn header(&self, name: &str) -> Option<&str> {
            self.headers
                .iter()
                .find(|(n, _)| n.eq_ignore_ascii_case(name))
                .map(|(_, v)| v.as_str())
        }
        fn json(&self) -> Value {
            serde_json::from_str(&self.body).expect("JSON")
        }
    }

    /// One request, as a client sends it, with `headers` besides `Host`.
    async fn ask(
        port: u16,
        method: &str,
        path: &str,
        headers: &[(&str, &str)],
        body: &str,
    ) -> Answer {
        let mut s = tokio::net::TcpStream::connect((Ipv4Addr::LOCALHOST, port))
            .await
            .expect("connect");
        let mut req = format!("{method} {path} HTTP/1.1\r\nConnection: close\r\n");
        if !headers.iter().any(|(n, _)| n.eq_ignore_ascii_case("host")) {
            req.push_str(&format!("Host: 127.0.0.1:{port}\r\n"));
        }
        for (n, v) in headers {
            req.push_str(&format!("{n}: {v}\r\n"));
        }
        req.push_str(&format!("Content-Length: {}\r\n\r\n{body}", body.len()));
        s.write_all(req.as_bytes()).await.expect("send");
        let mut got = Vec::new();
        s.read_to_end(&mut got).await.expect("read");
        let got = String::from_utf8_lossy(&got).to_string();
        let (head, body) = got.split_once("\r\n\r\n").expect("a head");
        let mut lines = head.lines();
        let status = lines
            .next()
            .and_then(|l| l.split_whitespace().nth(1))
            .and_then(|c| c.parse().ok())
            .expect("a status");
        let headers: Vec<(String, String)> = lines
            .filter_map(|l| l.split_once(':'))
            .map(|(n, v)| (n.trim().to_string(), v.trim().to_string()))
            .collect();
        // A stream comes chunked: its chunks, joined.
        let chunked = headers
            .iter()
            .any(|(n, v)| n.eq_ignore_ascii_case("transfer-encoding") && v == "chunked");
        let body = if chunked {
            let mut out = String::new();
            let mut rest = body;
            while let Some((size, after)) = rest.split_once("\r\n") {
                let n = usize::from_str_radix(size.trim(), 16).unwrap_or(0);
                if n == 0 {
                    break;
                }
                out.push_str(&after[..n]);
                rest = &after[n + 2..];
            }
            out
        } else {
            body.to_string()
        };
        Answer {
            status,
            headers,
            body,
        }
    }

    const BEARER: (&str, &str) = ("Authorization", "Bearer shw_t");

    async fn initialize(port: u16) -> String {
        let a = ask(
            port,
            "POST",
            "/mcp",
            &[BEARER, ("Content-Type", "application/json")],
            r#"{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18","capabilities":{},"clientInfo":{"name":"t"}}}"#,
        )
        .await;
        assert_eq!(a.status, 200, "{}", a.body);
        assert_eq!(a.json()["result"]["serverInfo"]["name"], "shellwing");
        a.header(SESSION).expect("a session").to_string()
    }

    #[tokio::test]
    async fn a_client_initializes_lists_its_tools_and_ends_its_session() {
        let port = endpoint("here").await;
        let session = initialize(port).await;
        let list = r#"{"jsonrpc":"2.0","id":2,"method":"tools/list"}"#;
        let a = ask(port, "POST", "/mcp", &[BEARER, (SESSION, &session)], list).await;
        assert_eq!(a.status, 200, "{}", a.body);
        assert!(
            a.header("content-type")
                .is_some_and(|c| c.starts_with("application/json"))
        );
        assert!(
            a.json()["result"]["tools"]
                .as_array()
                .is_some_and(|t| t.iter().any(|t| t["name"] == "run"))
        );
        // A batch is answered as one.
        let both = r#"[{"jsonrpc":"2.0","id":3,"method":"ping"},{"jsonrpc":"2.0","id":4,"method":"ping"}]"#;
        let a = ask(port, "POST", "/mcp", &[BEARER, (SESSION, &session)], both).await;
        assert_eq!(a.json().as_array().map(Vec::len), Some(2), "{}", a.body);
        // A notification: accepted, no answer.
        let note = r#"{"jsonrpc":"2.0","method":"notifications/initialized"}"#;
        let a = ask(port, "POST", "/mcp", &[BEARER, (SESSION, &session)], note).await;
        assert_eq!(a.status, 202);

        let a = ask(port, "POST", "/mcp", &[BEARER], list).await;
        assert_eq!(a.status, 400, "no session: {}", a.body);
        let a = ask(port, "DELETE", "/mcp", &[BEARER, (SESSION, &session)], "").await;
        assert_eq!(a.status, 200);
        let a = ask(port, "POST", "/mcp", &[BEARER, (SESSION, &session)], list).await;
        assert_eq!(a.status, 404, "an ended session: {}", a.body);
        let a = ask(port, "GET", "/mcp", &[BEARER], "").await;
        assert_eq!(a.status, 405);
    }

    #[tokio::test]
    async fn a_token_not_known_is_refused() {
        let port = endpoint("here").await;
        let init = r#"{"jsonrpc":"2.0","id":1,"method":"initialize","params":{}}"#;
        let a = ask(port, "POST", "/mcp", &[], init).await;
        assert_eq!(a.status, 401);
        assert!(a.body.contains("has no token"), "{}", a.body);
        assert_eq!(a.header("www-authenticate"), Some("Bearer"));
        let a = ask(
            port,
            "POST",
            "/mcp",
            &[("Authorization", "Bearer shw_nope")],
            init,
        )
        .await;
        assert_eq!(a.status, 401);
        assert!(a.body.contains("not known"), "{}", a.body);
        // One client's session is not another's to use.
        let session = initialize(port).await;
        let list = r#"{"jsonrpc":"2.0","id":2,"method":"tools/list"}"#;
        let a = ask(
            port,
            "POST",
            "/mcp",
            &[("Authorization", "Bearer shw_nope"), (SESSION, &session)],
            list,
        )
        .await;
        assert_eq!(a.status, 401);
    }

    #[tokio::test]
    async fn a_browser_and_other_names_are_refused() {
        let port = endpoint("here").await;
        let init = r#"{"jsonrpc":"2.0","id":1,"method":"initialize","params":{}}"#;
        let a = ask(
            port,
            "POST",
            "/mcp",
            &[BEARER, ("Origin", "https://example.com")],
            init,
        )
        .await;
        assert_eq!(a.status, 403);
        let a = ask(
            port,
            "POST",
            "/mcp",
            &[BEARER, ("Host", &format!("evil.example:{port}"))],
            init,
        )
        .await;
        assert_eq!(a.status, 403, "DNS rebinding");
        let a = ask(
            port,
            "POST",
            "/mcp",
            &[BEARER, ("Host", &format!("localhost:{port}"))],
            init,
        )
        .await;
        assert_eq!(a.status, 200, "{}", a.body);
        assert!(a.header("access-control-allow-origin").is_none());
    }

    #[tokio::test]
    async fn progress_asked_for_comes_as_a_stream() {
        let port = endpoint("here").await;
        let session = initialize(port).await;
        let call = r#"{"jsonrpc":"2.0","id":7,"method":"tools/call","params":{"name":"list_hosts","arguments":{},"_meta":{"progressToken":"p1"}}}"#;
        let a = ask(port, "POST", "/mcp", &[BEARER, (SESSION, &session)], call).await;
        assert_eq!(a.status, 200, "{}", a.body);
        assert_eq!(a.header("content-type"), Some("text/event-stream"));
        let data = a
            .body
            .lines()
            .filter_map(|l| l.strip_prefix("data: "))
            .next_back()
            .expect("an event");
        let answer: Value = serde_json::from_str(data).expect("JSON");
        assert_eq!(answer["id"], 7);
        assert!(answer["result"]["content"].is_array(), "{answer}");
    }

    #[tokio::test]
    async fn an_unknown_version_and_a_large_request_are_refused() {
        let port = endpoint("here").await;
        let session = initialize(port).await;
        let list = r#"{"jsonrpc":"2.0","id":2,"method":"tools/list"}"#;
        let a = ask(
            port,
            "POST",
            "/mcp",
            &[BEARER, (SESSION, &session), (VERSION, "1999-01-01")],
            list,
        )
        .await;
        assert_eq!(a.status, 400);
        let big = "x".repeat(MOST_BODY + 1);
        let a = ask(port, "POST", "/mcp", &[BEARER, (SESSION, &session)], &big).await;
        assert_eq!(a.status, 413);
    }

    /// The endpoint's status, once it is `want`, within a few seconds.
    async fn becomes(http: &Http, want: impl Fn(&Status) -> bool) -> Status {
        for _ in 0..100 {
            let now = http.status();
            if want(&now) {
                return now;
            }
            tokio::time::sleep(Duration::from_millis(50)).await;
        }
        http.status()
    }

    #[tokio::test(flavor = "multi_thread")]
    async fn a_port_taken_is_said_by_whom_and_tried_again() {
        // Another shellwing.
        let theirs = endpoint("their-config").await;
        let http = Http::start(hub(), &Handle::current(), "mine".into(), Some(theirs));
        let now = becomes(&http, |s| *s != Status::Off).await;
        assert_eq!(
            now,
            Status::TakenByShellwing {
                port: theirs,
                config: "their-config".into()
            }
        );
        // Another program, which says nothing.
        let other = std::net::TcpListener::bind((Ipv4Addr::LOCALHOST, 0)).expect("bind");
        let port = other.local_addr().expect("addr").port();
        http.set(Some(port));
        let now = becomes(&http, |s| *s == Status::TakenByOther(port)).await;
        assert_eq!(now, Status::TakenByOther(port));
        // Let go: tried again, it is ours.
        drop(other);
        http.retry();
        let now = becomes(&http, |s| *s == Status::Listening(port)).await;
        assert_eq!(now, Status::Listening(port));
        let a = ask(port, "GET", "/mcp/whoami", &[], "").await;
        assert_eq!(a.json()["config"], "mine");
        // Turned off: the port is let go.
        http.set(None);
        let now = becomes(&http, |s| *s == Status::Off).await;
        assert_eq!(now, Status::Off);
        for _ in 0..100 {
            if std::net::TcpListener::bind((Ipv4Addr::LOCALHOST, port)).is_ok() {
                return;
            }
            tokio::time::sleep(Duration::from_millis(50)).await;
        }
        panic!("the port is still held");
    }

    #[test]
    fn a_free_port_is_found_after_one_taken() {
        let taken = std::net::TcpListener::bind((Ipv4Addr::LOCALHOST, 0)).expect("bind");
        let port = taken.local_addr().expect("addr").port();
        let free = free_after(port).expect("a free port");
        assert!(free > port);
        assert!(std::net::TcpListener::bind((Ipv4Addr::LOCALHOST, free)).is_ok());
    }
}
