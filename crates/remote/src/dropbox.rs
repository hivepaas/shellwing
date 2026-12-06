//! Dropbox: the app folder in a Dropbox account (docs/design/sync.md,
//! Dropbox).
//!
//! **Where.** The app folder (`Apps/shellwing/`): the app is registered
//! with access to it alone, and paths are given from it (`/records/<id>.sw`).
//! Every client of the one app key sees the same folder, so a person's
//! devices meet in it; writing to a path makes its folders.
//!
//! **Listing** is `list_folder`, recursive, the first time, then what
//! changed since its cursor. Each file comes with its `rev`.
//!
//! **Writes.** A new file is an upload in `add` mode, refused (409) when
//! the name is taken; a file known here is written in `update` mode with
//! the rev this device last read or wrote, refused when another device
//! wrote it since. Dropbox takes one write at a time in an account, and
//! answers 429 to writes sent together: so writes here go one after
//! another, and the records of a sync go up as upload sessions, several at
//! once, committed together by one `finish_batch_v2`
//! ([`Backend::replace_all`]), each with its own condition.
//!
//! **A deleted file comes back** when written in `update` mode with its
//! last rev (measured). The feed lists the deletion: a name it says is
//! gone is written in `add` mode from then on.
//!
//! **Changes told at once.** `list_folder/longpoll` waits for a change
//! after a cursor, and answers as one comes ([`Backend::watch`]): a sync
//! then comes within seconds, where the minute's would have.
//!
//! **Signing in** is the authorization code flow with PKCE, the browser
//! coming back to a loopback port registered on the app ([`SignIn`]): the
//! app is a public client, with no secret. Dropbox's refresh token does not
//! change at a refresh.

use std::collections::HashMap;
use std::io;
use std::sync::atomic::{AtomicBool, AtomicUsize, Ordering};
use std::sync::{Mutex, MutexGuard};
use std::time::{Duration, Instant};

use reqwest::{Client, RequestBuilder, Response, StatusCode};
use serde::Deserialize;
use serde_json::{Value, json};
use shellwing_vault::{Backend, Watching};

use base64::Engine;
use base64::engine::general_purpose::URL_SAFE_NO_PAD;
use sha2::{Digest, Sha256};

use crate::server::{Loopback, client, query_encoded, query_value, random_text, runtime};
use crate::{kept_read, poisoned, short};

/// The app `shellwing` on the Dropbox App Console: scoped, App folder
/// access, a public client (PKCE, no secret).
const APP_KEY: &str = "7d21bd39oqieqpw";
/// The loopback ports registered as redirects on the app
/// (`http://localhost:<port>/`), tried in turn: Dropbox takes no other,
/// not even another port of `localhost`.
const PORTS: &[u16] = &[52819, 52820, 52821];
/// Where the phones' browser comes back to: the app's own scheme, as for
/// OneDrive, registered on the app too.
pub const APP_REDIRECT: &str = crate::onedrive::APP_REDIRECT;
/// The scope without which there is nothing to sync.
const WRITE_SCOPE: &str = "files.content.write";

/// How long before an access token runs out a new one is asked for.
const ACCESS_MARGIN: Duration = Duration::from_secs(60);
/// Waits before asking again when Dropbox is busy (429, 5xx) and says not
/// how long; after the last, the round ends and the next sync tries again.
#[cfg(not(test))]
const BUSY_WAITS: [Duration; 4] = [
    Duration::from_secs(1),
    Duration::from_secs(2),
    Duration::from_secs(4),
    Duration::from_secs(8),
];
#[cfg(test)]
const BUSY_WAITS: [Duration; 4] = [Duration::from_millis(5); 4];
/// The longest `Retry-After` waited for within a round.
const LONGEST_WAIT: Duration = Duration::from_secs(30);
/// Within this, a read of a file outside a listing (`format.json`) trusts
/// the listing as last asked: a round asks once.
const FRESH: Duration = Duration::from_secs(2);
/// Reads at once: 32 at a time read 189 files in 8.8 s with no 429
/// (measured); writes keep out of it.
const READS_AT_ONCE: usize = 16;
/// Upload sessions sent at once: 200 went up in 15 s, 16 at a time, with no
/// 429 (measured). They are content only; the commit writes.
const SESSIONS_AT_ONCE: usize = 16;
/// How long the longpoll asks Dropbox to wait for a change, in seconds: its
/// least (30 to 480 are taken), so that a connection a network dropped
/// quietly is found out soon.
const LONGPOLL_SECS: u64 = 30;

/// The most entries `finish_batch_v2` commits at once.
const BATCH: usize = 1000;

/// Where Dropbox answers: its own addresses, or a fake one in the tests.
#[derive(Clone)]
struct Endpoints {
    auth: String,
    token: String,
    /// `https://api.dropboxapi.com/2`.
    api: String,
    /// `https://content.dropboxapi.com/2`: uploads and downloads.
    content: String,
    /// `https://notify.dropboxapi.com/2`: the longpoll.
    notify: String,
}

impl Endpoints {
    fn dropbox() -> Endpoints {
        Endpoints {
            auth: "https://www.dropbox.com/oauth2/authorize".into(),
            token: "https://api.dropboxapi.com/oauth2/token".into(),
            api: "https://api.dropboxapi.com/2".into(),
            content: "https://content.dropboxapi.com/2".into(),
            notify: "https://notify.dropboxapi.com/2".into(),
        }
    }
}

/// The Dropbox account signed in.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Account {
    /// Its address, to show.
    pub email: String,
    /// Its id (`dbid:…`), which an address change leaves as it is.
    pub id: String,
}

#[derive(Deserialize)]
struct Tokens {
    access_token: String,
    #[serde(default)]
    refresh_token: Option<String>,
    #[serde(default)]
    expires_in: u64,
    /// The scopes granted, space-separated.
    #[serde(default)]
    scope: String,
}

#[derive(Deserialize)]
struct TokenError {
    #[serde(default)]
    error: String,
}

#[derive(Deserialize)]
struct Me {
    account_id: String,
    #[serde(default)]
    email: String,
}

/// An entry of a listing, or what a write or a look-up answers.
#[derive(Deserialize)]
struct Entry {
    #[serde(default, rename = ".tag")]
    tag: String,
    #[serde(default)]
    path_lower: Option<String>,
    #[serde(default)]
    rev: String,
}

#[derive(Deserialize)]
struct Page {
    #[serde(default)]
    entries: Vec<Entry>,
    cursor: String,
    #[serde(default)]
    has_more: bool,
}

#[derive(Deserialize)]
struct Cursor {
    cursor: String,
}

/// What the longpoll says: whether something changed, and how long to wait
/// before asking again, when Dropbox wants that.
#[derive(Deserialize)]
struct Longpoll {
    #[serde(default)]
    changes: bool,
    #[serde(default)]
    backoff: Option<u64>,
}

#[derive(Deserialize)]
struct Session {
    session_id: String,
}

/// What Dropbox says when the app was not allowed what it needs.
fn not_allowed() -> io::Error {
    io::Error::new(
        io::ErrorKind::PermissionDenied,
        "shellwing was not allowed its folder in Dropbox: sign in again and allow it",
    )
}

/// What Dropbox says when a refresh token stopped working: signed out, or
/// access taken back.
fn signed_out() -> io::Error {
    io::Error::new(
        io::ErrorKind::PermissionDenied,
        "Dropbox signed this device out: connect again in Settings › Sync",
    )
}

fn full() -> io::Error {
    io::Error::other("the Dropbox account's storage is full")
}

fn sent(e: reqwest::Error) -> io::Error {
    io::Error::other(short(&e.to_string()))
}

/// A name in the app folder as Dropbox takes it: `/records/<id>.sw`.
fn path_of(name: &str) -> String {
    format!("/{name}")
}

/// JSON as the `Dropbox-API-Arg` header takes it: anything past ASCII
/// escaped, as a header must be.
fn arg_header(value: &Value) -> String {
    let mut out = String::new();
    for c in value.to_string().chars() {
        if c.is_ascii() {
            out.push(c);
        } else {
            let mut units = [0u16; 2];
            for u in c.encode_utf16(&mut units) {
                out.push_str(&format!("\\u{u:04x}"));
            }
        }
    }
    out
}

/// A sign-in under way (desktop): a registered port listening, and the
/// address to open.
pub struct SignIn {
    loopback: Loopback,
    endpoints: Endpoints,
    client: String,
    browser_url: String,
}

impl SignIn {
    /// Starts listening. Nothing has reached Dropbox yet.
    pub fn begin() -> io::Result<SignIn> {
        SignIn::begin_with(Endpoints::dropbox(), APP_KEY, PORTS)
    }

    fn begin_with(endpoints: Endpoints, client: &str, ports: &[u16]) -> io::Result<SignIn> {
        let loopback = Loopback::bind_registered(ports)?;
        let browser_url = format!(
            "{}?client_id={}&response_type=code&redirect_uri={}&code_challenge={}&code_challenge_method=S256&token_access_type=offline&state={}",
            endpoints.auth,
            query_encoded(client),
            query_encoded(&loopback.redirect),
            loopback.challenge,
            loopback.state,
        );
        Ok(SignIn {
            loopback,
            endpoints,
            client: client.to_string(),
            browser_url,
        })
    }

    /// What to open in the browser.
    pub fn browser_url(&self) -> &str {
        &self.browser_url
    }

    /// Waits for the browser, exchanges its code, and asks whose account it
    /// is. Gives the refresh token, the place's secret. Blocks: not for the
    /// UI thread.
    pub fn wait(self, cancel: &AtomicBool) -> io::Result<(String, Account)> {
        let code = self.loopback.wait_for_code(cancel)?;
        exchange(
            &self.endpoints,
            &self.client,
            &code,
            &self.loopback.verifier,
            &self.loopback.redirect,
        )
    }
}

/// A sign-in under way on a phone: open [`AppSignIn::browser_url`] in a
/// browser tab, and give the address it came back to ([`APP_REDIRECT`]) to
/// [`AppSignIn::finish`]. Another app could claim the scheme too, but not
/// use a code it caught: the verifier stays here.
pub struct AppSignIn {
    endpoints: Endpoints,
    client: String,
    verifier: String,
    state: String,
    browser_url: String,
}

impl AppSignIn {
    /// Nothing has reached Dropbox yet.
    pub fn begin() -> io::Result<AppSignIn> {
        AppSignIn::begin_with(Endpoints::dropbox(), APP_KEY)
    }

    fn begin_with(endpoints: Endpoints, client: &str) -> io::Result<AppSignIn> {
        // 32 bytes: 43 characters, the least RFC 7636 takes.
        let verifier = random_text(32)?;
        let state = random_text(16)?;
        let challenge = URL_SAFE_NO_PAD.encode(Sha256::digest(verifier.as_bytes()));
        let browser_url = format!(
            "{}?client_id={}&response_type=code&redirect_uri={}&code_challenge={challenge}&code_challenge_method=S256&token_access_type=offline&state={state}",
            endpoints.auth,
            query_encoded(client),
            query_encoded(APP_REDIRECT),
        );
        Ok(AppSignIn {
            endpoints,
            client: client.to_string(),
            verifier,
            state,
            browser_url,
        })
    }

    /// What to open in the browser tab.
    pub fn browser_url(&self) -> &str {
        &self.browser_url
    }

    /// Takes the address the browser came back to: exchanges its code, and
    /// asks whose account it is. Gives the refresh token, the place's
    /// secret. Blocks: not for the UI thread.
    pub fn finish(&self, address: &str) -> io::Result<(String, Account)> {
        let query = address
            .strip_prefix(APP_REDIRECT)
            .and_then(|rest| rest.strip_prefix('?'))
            .ok_or_else(|| io::Error::other("signing in came back somewhere else"))?;
        if query_value(query, "state").as_deref() != Some(self.state.as_str()) {
            return Err(io::Error::other(
                "signing in came back from another request",
            ));
        }
        if let Some(error) = query_value(query, "error") {
            return Err(match error.as_str() {
                "access_denied" => not_allowed(),
                _ => io::Error::other(format!("Dropbox said {error}")),
            });
        }
        let code =
            query_value(query, "code").ok_or_else(|| io::Error::other("Dropbox gave no code"))?;
        exchange(
            &self.endpoints,
            &self.client,
            &code,
            &self.verifier,
            APP_REDIRECT,
        )
    }
}

/// Whether `scope` (as a token answer gives it) lets the app write its
/// folder. An answer without scopes is taken as the app's.
fn may_write(scope: &str) -> bool {
    scope.is_empty() || scope.split_whitespace().any(|s| s == WRITE_SCOPE)
}

/// The browser's code for a refresh token, and whose account it is.
fn exchange(
    endpoints: &Endpoints,
    client_id: &str,
    code: &str,
    verifier: &str,
    redirect: &str,
) -> io::Result<(String, Account)> {
    let runtime = runtime()?;
    let http = client(&runtime)?;
    let request = http.post(&endpoints.token).form(&[
        ("client_id", client_id),
        ("grant_type", "authorization_code"),
        ("code", code),
        ("redirect_uri", redirect),
        ("code_verifier", verifier),
    ]);
    let answer = runtime
        .block_on(async move { request.send().await })
        .map_err(sent)?;
    if !answer.status().is_success() {
        let status = answer.status().as_u16();
        let why: TokenError = runtime
            .block_on(async move { answer.json().await })
            .unwrap_or(TokenError {
                error: String::new(),
            });
        return Err(match why.error.as_str() {
            "access_denied" => not_allowed(),
            _ => io::Error::other(format!("Dropbox answered {status} to signing in")),
        });
    }
    let tokens: Tokens = runtime
        .block_on(async move { answer.json().await })
        .map_err(sent)?;
    if !may_write(&tokens.scope) {
        return Err(not_allowed());
    }
    let refresh = tokens
        .refresh_token
        .ok_or_else(|| io::Error::other("Dropbox gave no token to keep"))?;
    let me = current_account(&runtime, &http, endpoints, &tokens.access_token)?;
    Ok((
        refresh,
        Account {
            email: me.email,
            id: me.account_id,
        },
    ))
}

/// `users/get_current_account`, which takes `null`.
fn current_account(
    runtime: &tokio::runtime::Runtime,
    http: &Client,
    endpoints: &Endpoints,
    access_token: &str,
) -> io::Result<Me> {
    let request = rpc(
        http.post(format!("{}/users/get_current_account", endpoints.api))
            .bearer_auth(access_token),
        &Value::Null,
    );
    let answer = runtime
        .block_on(async move { request.send().await })
        .map_err(sent)?;
    match answer.status() {
        s if s.is_success() => runtime
            .block_on(async move { answer.json().await })
            .map_err(sent),
        StatusCode::UNAUTHORIZED | StatusCode::FORBIDDEN => Err(not_allowed()),
        s => Err(io::Error::other(format!(
            "Dropbox answered {} when asked whose account it is",
            s.as_u16()
        ))),
    }
}

/// An RPC call's body: JSON, `null` for none.
fn rpc(request: RequestBuilder, arg: &Value) -> RequestBuilder {
    request
        .header("Content-Type", "application/json")
        .body(arg.to_string())
}

/// Tells Dropbox this device is signing out: the refresh token stops
/// working. Blocks: not for the UI thread.
pub fn revoke(refresh_token: &str) -> io::Result<()> {
    revoke_at(&Endpoints::dropbox(), APP_KEY, refresh_token)
}

fn revoke_at(endpoints: &Endpoints, client_id: &str, refresh_token: &str) -> io::Result<()> {
    let backend = Dropbox::open_with(endpoints.clone(), client_id, refresh_token, "")?;
    // Revoking an access token takes its refresh token with it.
    let access = match backend.access(None) {
        Ok(a) => a,
        // Already not working, which is what was wanted.
        Err(e) if e.kind() == io::ErrorKind::PermissionDenied => return Ok(()),
        Err(e) => return Err(e),
    };
    let answer = backend.send(rpc(
        backend
            .http
            .post(format!("{}/auth/token/revoke", endpoints.api))
            .bearer_auth(access),
        &Value::Null,
    ))?;
    if answer.status().is_success() || answer.status() == StatusCode::UNAUTHORIZED {
        Ok(())
    } else {
        Err(io::Error::other(format!(
            "Dropbox answered {} to signing out",
            answer.status().as_u16()
        )))
    }
}

#[derive(Default)]
struct State {
    access: Option<(String, Instant)>,
    /// Whose Dropbox this is has been asked, once.
    checked: bool,
    /// Where the listing goes on from; None: not listed yet.
    cursor: Option<String>,
    /// When the listing was last asked.
    pulled: Option<Instant>,
    /// Every file in the app folder, by its name, with its rev.
    files: HashMap<String, String>,
    /// What was read, by name, with the rev it had.
    kept: HashMap<String, (String, Vec<u8>)>,
    /// The rev of what this device last read or wrote of each file: what a
    /// write over it is conditional on. Not what the listing says since,
    /// which may be another device's write this one never read.
    seen: HashMap<String, String>,
}

impl State {
    /// The rev a write over `name` is conditional on; None: a new name.
    fn rev_of(&self, name: &str) -> Option<String> {
        let listed = self.files.get(name)?;
        Some(self.seen.get(name).unwrap_or(listed).clone())
    }

    /// Forgets `name`, and what is under it when it is a folder.
    fn drop_file(&mut self, name: &str) {
        let under = format!("{name}/");
        let gone = |n: &String| n == name || n.starts_with(&under);
        self.files.retain(|n, _| !gone(n));
        self.kept.retain(|n, _| !gone(n));
        self.seen.retain(|n, _| !gone(n));
    }

    /// Takes in an entry as a listing or an answer gives it.
    fn take(&mut self, entry: Entry) {
        let Some(name) = entry
            .path_lower
            .as_deref()
            .and_then(|p| p.strip_prefix('/'))
            .map(str::to_string)
        else {
            return;
        };
        match entry.tag.as_str() {
            "deleted" => self.drop_file(&name),
            // An upload's answer has no tag.
            "file" | "" if !entry.rev.is_empty() => {
                if self
                    .kept
                    .get(&name)
                    .is_some_and(|(rev, _)| *rev != entry.rev)
                {
                    self.kept.remove(&name);
                }
                self.files.insert(name, entry.rev);
            }
            _ => {}
        }
    }
}

/// The backend of the app folder in a Dropbox account.
pub struct Dropbox {
    endpoints: Endpoints,
    client: String,
    refresh_token: String,
    /// The account this place was signed in to; another is refused.
    account_id: String,
    runtime: tokio::runtime::Runtime,
    http: Client,
    state: Mutex<State>,
    /// Held while a token is renewed, so writes several at once renew once.
    renewing: Mutex<()>,
    /// Held while the listing is asked, so it is asked once at a time.
    pulling: Mutex<()>,
    /// Held while writing: Dropbox takes one write at a time in an account,
    /// and answers 429 to more.
    writing: Mutex<()>,
}

/// How a write went.
enum Wrote {
    Done,
    /// Another device wrote the name since this one looked.
    Refused,
}

impl Dropbox {
    /// Holds `refresh_token`. Making it does not reach Dropbox yet.
    pub fn open(refresh_token: &str, account_id: &str) -> io::Result<Dropbox> {
        Dropbox::open_with(Endpoints::dropbox(), APP_KEY, refresh_token, account_id)
    }

    fn open_with(
        endpoints: Endpoints,
        client_id: &str,
        refresh_token: &str,
        account_id: &str,
    ) -> io::Result<Dropbox> {
        if refresh_token.is_empty() {
            return Err(signed_out());
        }
        let runtime = runtime()?;
        let http = client(&runtime)?;
        Ok(Dropbox {
            endpoints,
            client: client_id.to_string(),
            refresh_token: refresh_token.to_string(),
            account_id: account_id.to_string(),
            runtime,
            http,
            state: Mutex::new(State::default()),
            renewing: Mutex::new(()),
            pulling: Mutex::new(()),
            writing: Mutex::new(()),
        })
    }

    fn state(&self) -> io::Result<MutexGuard<'_, State>> {
        self.state.lock().map_err(poisoned)
    }

    fn send(&self, request: RequestBuilder) -> io::Result<Response> {
        self.runtime
            .block_on(async move { request.send().await })
            .map_err(sent)
    }

    fn json<T: serde::de::DeserializeOwned>(&self, answer: Response) -> io::Result<T> {
        self.runtime
            .block_on(async move { answer.json().await })
            .map_err(sent)
    }

    fn bytes(&self, answer: Response) -> io::Result<Vec<u8>> {
        self.runtime
            .block_on(async move { answer.bytes().await })
            .map(|b| b.to_vec())
            .map_err(sent)
    }

    /// An access token, a new one once it is about to run out. `refused`:
    /// Dropbox refused that one, so not it.
    fn access(&self, refused: Option<&str>) -> io::Result<String> {
        let usable = |state: &State| {
            state
                .access
                .as_ref()
                .filter(|(t, until)| Instant::now() < *until && Some(t.as_str()) != refused)
                .map(|(t, _)| t.clone())
        };
        if let Some(t) = usable(&*self.state()?) {
            return Ok(t);
        }
        let _one = self.renewing.lock().map_err(poisoned)?;
        // Renewed by another meanwhile.
        if let Some(t) = usable(&*self.state()?) {
            return Ok(t);
        }
        let answer = self.send(self.http.post(&self.endpoints.token).form(&[
            ("client_id", self.client.as_str()),
            ("grant_type", "refresh_token"),
            ("refresh_token", self.refresh_token.as_str()),
        ]))?;
        if !answer.status().is_success() {
            let status = answer.status();
            let why: TokenError = self.json(answer).unwrap_or(TokenError {
                error: String::new(),
            });
            return Err(match why.error.as_str() {
                "invalid_grant" => signed_out(),
                _ => io::Error::other(format!("Dropbox answered {} to a token", status.as_u16())),
            });
        }
        let tokens: Tokens = self.json(answer)?;
        if !may_write(&tokens.scope) {
            return Err(not_allowed());
        }
        let life = Duration::from_secs(tokens.expires_in.max(120)) - ACCESS_MARGIN;
        self.state()?.access = Some((tokens.access_token.clone(), Instant::now() + life));
        Ok(tokens.access_token)
    }

    /// A call with the token: `build` makes the request to `url`. A 401
    /// asks for another token, once; Dropbox busy is asked again after the
    /// wait it says, a few times.
    fn authorized(
        &self,
        url: &str,
        build: impl Fn(RequestBuilder) -> RequestBuilder,
    ) -> io::Result<Response> {
        let attempt = |token: &str| self.send(build(self.http.post(url).bearer_auth(token)));
        let mut waits = BUSY_WAITS.iter();
        loop {
            let token = self.access(None)?;
            let mut answer = attempt(&token)?;
            if answer.status() == StatusCode::UNAUTHORIZED {
                answer = attempt(&self.access(Some(&token))?)?;
            }
            if !busy(&answer) {
                return Ok(answer);
            }
            let Some(wait) = waits.next() else {
                return Ok(answer);
            };
            std::thread::sleep(retry_after(&answer).unwrap_or(*wait));
        }
    }

    /// An RPC endpoint (`files/list_folder`) with a JSON argument.
    fn call(&self, endpoint: &str, arg: &Value) -> io::Result<Response> {
        let url = format!("{}/{endpoint}", self.endpoints.api);
        self.authorized(&url, |r| rpc(r, arg))
    }

    /// A content endpoint (`files/upload`): the argument in its header, the
    /// file as the body.
    fn content(&self, endpoint: &str, arg: &Value, data: &[u8]) -> io::Result<Response> {
        let url = format!("{}/{endpoint}", self.endpoints.content);
        let arg = arg_header(arg);
        self.authorized(&url, |r| {
            r.header("Dropbox-API-Arg", arg.as_str())
                .header("Content-Type", "application/octet-stream")
                .body(data.to_vec())
        })
    }

    /// Why an answer is not a success, in words.
    fn refused(&self, answer: Response) -> io::Error {
        let status = answer.status();
        let body = self.bytes(answer).unwrap_or_default();
        let text = String::from_utf8_lossy(&body);
        if text.contains("insufficient_space") {
            return full();
        }
        match status {
            StatusCode::UNAUTHORIZED => signed_out(),
            StatusCode::FORBIDDEN => not_allowed(),
            s if busy_status(s) => {
                io::Error::other("Dropbox is busy: trying again at the next sync")
            }
            s => io::Error::other(format!("Dropbox answered {}: {}", s.as_u16(), short(&text))),
        }
    }

    /// A 409's reason (`path/conflict/file/..`), and the answer's body.
    fn conflict(&self, answer: Response) -> io::Result<String> {
        #[derive(Deserialize)]
        struct Failed {
            #[serde(default)]
            error_summary: String,
        }
        let failed: Failed = self.json(answer)?;
        Ok(failed.error_summary)
    }

    /// Refuses another account than the place's.
    fn check_account(&self) -> io::Result<()> {
        if self.state()?.checked {
            return Ok(());
        }
        if !self.account_id.is_empty() {
            let answer = self.call("users/get_current_account", &Value::Null)?;
            if !answer.status().is_success() {
                return Err(self.refused(answer));
            }
            let me: Me = self.json(answer)?;
            if me.account_id != self.account_id {
                return Err(io::Error::new(
                    io::ErrorKind::PermissionDenied,
                    "this device is signed in to another Dropbox account than its place's: connect again in Settings › Sync",
                ));
            }
        }
        self.state()?.checked = true;
        Ok(())
    }

    /// Brings the files up to date: the whole folder the first time, what
    /// changed since afterwards. `always`: ask even if it was just asked.
    fn pull(&self, always: bool) -> io::Result<()> {
        self.check_account()?;
        let fresh = |state: &State| state.pulled.is_some_and(|at| at.elapsed() < FRESH);
        if !always && fresh(&*self.state()?) {
            return Ok(());
        }
        let _one = self.pulling.lock().map_err(poisoned)?;
        // Asked by another meanwhile.
        if !always && fresh(&*self.state()?) {
            return Ok(());
        }
        let cursor = self.state()?.cursor.clone();
        self.listing(cursor)?;
        self.state()?.pulled = Some(Instant::now());
        Ok(())
    }

    /// Reads the listing from `cursor` (None: the whole folder) to its end.
    fn listing(&self, cursor: Option<String>) -> io::Result<()> {
        let whole = cursor.is_none();
        let mut answer = match &cursor {
            Some(c) => self.call("files/list_folder/continue", &json!({ "cursor": c }))?,
            None => self.call(
                "files/list_folder",
                &json!({ "path": "", "recursive": true, "include_deleted": false, "limit": 2000 }),
            )?,
        };
        let mut entries = Vec::new();
        let cursor = loop {
            if answer.status() == StatusCode::CONFLICT && !whole {
                // The cursor is no longer good (`reset`): list again.
                self.state()?.cursor = None;
                return self.listing(None);
            }
            if !answer.status().is_success() {
                return Err(self.refused(answer));
            }
            let page: Page = self.json(answer)?;
            entries.extend(page.entries);
            if !page.has_more {
                break page.cursor;
            }
            answer = self.call(
                "files/list_folder/continue",
                &json!({ "cursor": page.cursor }),
            )?;
        };
        let mut state = self.state()?;
        if whole {
            state.files.clear();
        }
        for entry in entries {
            state.take(entry);
        }
        let State {
            files, kept, seen, ..
        } = &mut *state;
        kept.retain(|n, _| files.contains_key(n));
        seen.retain(|n, _| files.contains_key(n));
        state.cursor = Some(cursor);
        Ok(())
    }

    /// Waits for changes after the latest cursor, calling `changed` at each,
    /// until `stop` or a failure. `catch_up`: listened before, so what
    /// changed meanwhile went untold: `changed` once listening again.
    fn longpoll(
        &self,
        changed: &shellwing_vault::Changed,
        stop: &AtomicBool,
        catch_up: bool,
        connected: &AtomicBool,
    ) -> io::Result<()> {
        // The same listing as the sync's, so its changes are the ones told.
        let answer = self.call(
            "files/list_folder/get_latest_cursor",
            &json!({ "path": "", "recursive": true, "include_deleted": false }),
        )?;
        if !answer.status().is_success() {
            return Err(self.refused(answer));
        }
        let mut cursor = self.json::<Cursor>(answer)?.cursor;
        connected.store(true, Ordering::Relaxed);
        if catch_up {
            changed();
        }
        // A client of its own: Dropbox holds the longpoll for its timeout
        // and up to 90 s more (its documentation), longer than a request
        // is let take elsewhere.
        let http = {
            let _in = self.runtime.enter();
            Client::builder()
                .connect_timeout(crate::TIMEOUT)
                .timeout(Duration::from_secs(LONGPOLL_SECS + 120))
                .build()
                .map_err(sent)?
        };
        let url = format!("{}/files/list_folder/longpoll", self.endpoints.notify);
        loop {
            // No token: the cursor is enough.
            let request = http
                .post(&url)
                .json(&json!({ "cursor": cursor, "timeout": LONGPOLL_SECS }));
            let answer = self.runtime.block_on(async move {
                let sent = request.send();
                tokio::pin!(sent);
                loop {
                    tokio::select! {
                        answer = &mut sent => return Some(answer),
                        () = tokio::time::sleep(crate::WATCH_POLL) => {
                            if stop.load(Ordering::Relaxed) {
                                return None;
                            }
                        }
                    }
                }
            });
            let Some(answer) = answer else {
                return Ok(());
            };
            let answer = answer.map_err(sent)?;
            if !answer.status().is_success() {
                // A cursor no longer good (`reset`) among them: listened to
                // again from the latest, after a sync catches up.
                return Err(self.refused(answer));
            }
            let said: Longpoll = self.json(answer)?;
            if said.changes {
                changed();
                cursor = self.past(cursor)?;
            }
            if let Some(seconds) = said.backoff {
                let until = Instant::now() + Duration::from_secs(seconds);
                while Instant::now() < until {
                    if stop.load(Ordering::Relaxed) {
                        return Ok(());
                    }
                    std::thread::sleep(crate::WATCH_POLL);
                }
            }
        }
    }

    /// The cursor after what changed since `cursor`: what the longpoll
    /// waits after next. The changes themselves are the sync's to take.
    fn past(&self, mut cursor: String) -> io::Result<String> {
        loop {
            let answer = self.call("files/list_folder/continue", &json!({ "cursor": cursor }))?;
            if !answer.status().is_success() {
                return Err(self.refused(answer));
            }
            let page: Page = self.json(answer)?;
            cursor = page.cursor;
            if !page.has_more {
                return Ok(cursor);
            }
        }
    }

    /// Notes the file as Dropbox described it after this device wrote it.
    fn wrote(&self, entry: Entry, name: &str, data: &[u8]) -> io::Result<()> {
        let mut state = self.state()?;
        if kept_read(name) {
            state
                .kept
                .insert(name.to_string(), (entry.rev.clone(), data.to_vec()));
        }
        state.seen.insert(name.to_string(), entry.rev.clone());
        state.files.insert(name.to_string(), entry.rev);
        Ok(())
    }

    /// Asks Dropbox about `name` now, which another device wrote or
    /// removed: its rev, and what was kept of it dropped; or gone.
    fn look_up(&self, name: &str) -> io::Result<()> {
        let answer = self.call("files/get_metadata", &json!({ "path": path_of(name) }))?;
        match answer.status() {
            s if s.is_success() => {
                let entry: Entry = self.json(answer)?;
                let mut state = self.state()?;
                state.kept.remove(name);
                state.seen.remove(name);
                state.take(entry);
                Ok(())
            }
            StatusCode::CONFLICT => {
                self.state()?.drop_file(name);
                Ok(())
            }
            _ => Err(self.refused(answer)),
        }
    }

    /// The mode a write of `name` takes: over the rev this device knows, or
    /// new.
    fn mode(rev: Option<&str>) -> Value {
        match rev {
            Some(rev) => json!({ ".tag": "update", "update": rev }),
            None => json!("add"),
        }
    }

    /// Uploads `name` in `mode`, one write at a time.
    fn upload(&self, name: &str, mode: Value, data: &[u8]) -> io::Result<Wrote> {
        let arg = json!({ "path": path_of(name), "mode": mode, "autorename": false, "mute": true });
        let answer = {
            let _one = self.writing.lock().map_err(poisoned)?;
            self.content("files/upload", &arg, data)?
        };
        match answer.status() {
            s if s.is_success() => {
                self.wrote(self.json(answer)?, name, data)?;
                Ok(Wrote::Done)
            }
            StatusCode::CONFLICT => {
                let why = self.conflict(answer)?;
                if why.contains("insufficient_space") {
                    return Err(full());
                }
                if !why.starts_with("path/conflict") {
                    return Err(io::Error::other(format!("Dropbox refused {name}: {why}")));
                }
                self.look_up(name)?;
                Ok(Wrote::Refused)
            }
            _ => Err(self.refused(answer)),
        }
    }

    /// Sends `data` as an upload session, closed: content only, written by
    /// the commit.
    fn session(&self, data: &[u8]) -> io::Result<String> {
        let answer = self.content(
            "files/upload_session/start",
            &json!({ "close": true }),
            data,
        )?;
        if !answer.status().is_success() {
            return Err(self.refused(answer));
        }
        Ok(self.json::<Session>(answer)?.session_id)
    }

    /// Writes several files at once, each only if it is as this device
    /// last saw it: upload sessions sent several at a time, then committed
    /// together. An answer each, in order.
    fn commit_all(&self, files: &[(String, Vec<u8>)]) -> io::Result<Vec<bool>> {
        let sessions = at_once(SESSIONS_AT_ONCE, files.len(), |i| self.session(&files[i].1))?;
        let modes: Vec<Value> = {
            let state = self.state()?;
            files
                .iter()
                .map(|(name, _)| Dropbox::mode(state.rev_of(name).as_deref()))
                .collect()
        };
        let entries: Vec<Value> = files
            .iter()
            .zip(&sessions)
            .zip(modes)
            .map(|(((name, data), id), mode)| {
                json!({
                    "cursor": { "session_id": id, "offset": data.len() },
                    "commit": { "path": path_of(name), "mode": mode, "autorename": false, "mute": true },
                })
            })
            .collect();
        let answer = {
            let _one = self.writing.lock().map_err(poisoned)?;
            self.call(
                "files/upload_session/finish_batch_v2",
                &json!({ "entries": entries }),
            )?
        };
        if !answer.status().is_success() {
            return Err(self.refused(answer));
        }
        #[derive(Deserialize)]
        struct Committed {
            entries: Vec<Value>,
        }
        let committed: Committed = self.json(answer)?;
        if committed.entries.len() != files.len() {
            return Err(io::Error::other(
                "Dropbox answered for other files than were written",
            ));
        }
        let mut answers = Vec::with_capacity(files.len());
        for ((name, data), entry) in files.iter().zip(committed.entries) {
            let tag = |v: &Value| v.get(".tag").and_then(Value::as_str).map(str::to_string);
            match tag(&entry).as_deref() {
                Some("success") => {
                    let written: Entry = serde_json::from_value(entry)
                        .map_err(|e| io::Error::other(e.to_string()))?;
                    self.wrote(written, name, data)?;
                    answers.push(true);
                }
                _ => {
                    let failure = entry.get("failure").cloned().unwrap_or_default();
                    let path = failure.get("path").and_then(tag);
                    match (tag(&failure).as_deref(), path.as_deref()) {
                        (Some("path"), Some("conflict")) => {
                            self.look_up(name)?;
                            answers.push(false);
                        }
                        (Some("path"), Some("insufficient_space")) => return Err(full()),
                        // Busy, or a session lost: this one on its own.
                        _ => answers.push(self.replace(name, data)?),
                    }
                }
            }
        }
        Ok(answers)
    }
}

/// `f` of 0 to `count`, `n` at a time; the answers in order, or the first
/// error.
fn at_once<R: Send>(
    n: usize,
    count: usize,
    f: impl Fn(usize) -> io::Result<R> + Sync,
) -> io::Result<Vec<R>> {
    let next = AtomicUsize::new(0);
    let answers: Mutex<Vec<Option<io::Result<R>>>> = Mutex::new((0..count).map(|_| None).collect());
    std::thread::scope(|s| {
        for _ in 0..n.min(count) {
            s.spawn(|| {
                loop {
                    let i = next.fetch_add(1, Ordering::Relaxed);
                    if i >= count {
                        break;
                    }
                    let answer = f(i);
                    let failed = answer.is_err();
                    if let Ok(mut all) = answers.lock() {
                        all[i] = Some(answer);
                    }
                    if failed {
                        // The others stop at their next.
                        next.store(count, Ordering::Relaxed);
                        break;
                    }
                }
            });
        }
    });
    let answers = answers.into_inner().map_err(poisoned)?;
    if let Some(e) = answers.iter().position(|a| matches!(a, Some(Err(_)))) {
        return match answers.into_iter().nth(e) {
            Some(Some(Err(e))) => Err(e),
            _ => Err(io::Error::other("a write was lost")),
        };
    }
    answers
        .into_iter()
        .map(|a| a.unwrap_or_else(|| Err(io::Error::other("a write was not sent"))))
        .collect()
}

/// Whether a status asks to be asked again later.
fn busy_status(s: StatusCode) -> bool {
    s == StatusCode::TOO_MANY_REQUESTS || s.is_server_error()
}

fn busy(answer: &Response) -> bool {
    busy_status(answer.status())
}

/// How long Dropbox asked to wait, at most [`LONGEST_WAIT`].
fn retry_after(answer: &Response) -> Option<Duration> {
    let seconds: f64 = answer
        .headers()
        .get("retry-after")?
        .to_str()
        .ok()?
        .trim()
        .parse()
        .ok()?;
    Some(Duration::from_secs_f64(seconds.max(0.0)).min(LONGEST_WAIT))
}

impl Backend for Dropbox {
    fn parallel(&self) -> usize {
        READS_AT_ONCE
    }

    /// The longpoll, on a thread of its own with a Dropbox of its own: what
    /// syncs is not held up by it.
    fn watch(&self, changed: shellwing_vault::Changed) -> Option<Watching> {
        let (watching, stop) = Watching::new();
        let (endpoints, client) = (self.endpoints.clone(), self.client.clone());
        let (refresh_token, account_id) = (self.refresh_token.clone(), self.account_id.clone());
        let live = watching.live_flag();
        std::thread::Builder::new()
            .name("shellwing-dropbox-longpoll".into())
            .spawn(move || {
                crate::keep_watching(&stop, &live, |catch_up, connected| {
                    Dropbox::open_with(endpoints.clone(), &client, &refresh_token, &account_id)?
                        .longpoll(&changed, &stop, catch_up, connected)
                })
            })
            .ok()?;
        Some(watching)
    }

    fn batch(&self) -> usize {
        BATCH
    }

    fn list(&self, dir: &str) -> io::Result<Vec<String>> {
        self.pull(true)?;
        let prefix = format!("{dir}/");
        Ok(self
            .state()?
            .files
            .keys()
            .filter_map(|n| n.strip_prefix(&prefix))
            .filter(|name| !name.contains('/'))
            .map(str::to_string)
            .collect())
    }

    fn read(&self, name: &str) -> io::Result<Option<Vec<u8>>> {
        self.pull(false)?;
        {
            let mut state = self.state()?;
            let Some(rev) = state.files.get(name).cloned() else {
                return Ok(None);
            };
            if let Some((had, bytes)) = state.kept.get(name).cloned()
                && had == rev
            {
                state.seen.insert(name.to_string(), rev);
                return Ok(Some(bytes));
            }
        }
        let url = format!("{}/files/download", self.endpoints.content);
        let arg = arg_header(&json!({ "path": path_of(name) }));
        let answer = self.authorized(&url, |r| r.header("Dropbox-API-Arg", arg.as_str()))?;
        match answer.status() {
            StatusCode::CONFLICT => {
                self.state()?.drop_file(name);
                Ok(None)
            }
            s if s.is_success() => {
                // What was read, as it is now: maybe newer than the listing.
                let result = answer
                    .headers()
                    .get("dropbox-api-result")
                    .and_then(|v| v.to_str().ok())
                    .and_then(|v| serde_json::from_str::<Entry>(v).ok())
                    .ok_or_else(|| io::Error::other("Dropbox said not which version it gave"))?;
                let bytes = self.bytes(answer)?;
                let mut state = self.state()?;
                if kept_read(name) {
                    state
                        .kept
                        .insert(name.to_string(), (result.rev.clone(), bytes.clone()));
                }
                state.seen.insert(name.to_string(), result.rev.clone());
                state.files.insert(name.to_string(), result.rev);
                Ok(Some(bytes))
            }
            _ => Err(self.refused(answer)),
        }
    }

    fn write(&self, name: &str, data: &[u8]) -> io::Result<()> {
        match self.upload(name, json!("overwrite"), data)? {
            Wrote::Done => Ok(()),
            Wrote::Refused => Err(io::Error::other(format!(
                "Dropbox kept refusing to write {name}"
            ))),
        }
    }

    fn remove(&self, name: &str) -> io::Result<()> {
        self.pull(false)?;
        if !self.state()?.files.contains_key(name) {
            return Ok(());
        }
        let answer = {
            let _one = self.writing.lock().map_err(poisoned)?;
            self.call("files/delete_v2", &json!({ "path": path_of(name) }))?
        };
        // 409 `path_lookup/not_found`: gone already, as was wanted.
        if !answer.status().is_success() && answer.status() != StatusCode::CONFLICT {
            return Err(self.refused(answer));
        }
        self.state()?.drop_file(name);
        Ok(())
    }

    fn replace(&self, name: &str, data: &[u8]) -> io::Result<bool> {
        self.pull(false)?;
        let rev = self.state()?.rev_of(name);
        Ok(matches!(
            self.upload(name, Dropbox::mode(rev.as_deref()), data)?,
            Wrote::Done
        ))
    }

    fn replace_all(&self, files: &[(String, Vec<u8>)]) -> io::Result<Vec<bool>> {
        match files {
            [] => Ok(Vec::new()),
            [(name, data)] => Ok(vec![self.replace(name, data)?]),
            _ => {
                self.pull(false)?;
                self.commit_all(files)
            }
        }
    }
}

#[cfg(test)]
mod tests;
