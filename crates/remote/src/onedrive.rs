//! OneDrive: the app folder in a Microsoft account's OneDrive
//! (docs/design/sync.md, OneDrive).
//!
//! **Where.** The app folder (`Apps/shellwing/`), through
//! `Files.ReadWrite.AppFolder` alone: shellwing sees nothing else in the
//! drive. Every client of the one app registration sees the same folder, so
//! a person's devices meet in it. The engine's names are paths in it
//! (`records/<id>.sw`); writing to a path makes its folders.
//!
//! **Listing** is the app folder's delta feed: every item the first time,
//! then what changed since. A deleted item comes with its id only, so the
//! files are kept by id.
//!
//! **Writes.** A new file is a `PUT` to its path that fails if the name is
//! taken (409), so two devices never make two files of one name. A file
//! known here is written by its id, with `If-Match` on the ETag this device
//! last read or wrote: never by path, where an `If-Match` over a file
//! another device deleted makes a new one.
//!
//! **Signing in** is the authorization code flow with PKCE: on the desktop
//! the browser comes back to `localhost` ([`SignIn`]); on a phone, to the
//! app's own scheme ([`AppSignIn`]). The app is a public client: no
//! secret. Microsoft gives a new refresh token at each refresh; the one the
//! backend holds is in a [`Token`] the app keeps in place of the old.
//! Accounts of an organization are refused until measured.

use std::collections::HashMap;
use std::io;
use std::sync::atomic::AtomicBool;
use std::sync::{Mutex, MutexGuard};
use std::time::{Duration, Instant};

use base64::Engine;
use base64::engine::general_purpose::URL_SAFE_NO_PAD;
use reqwest::{Client, Method, RequestBuilder, Response, StatusCode};
use serde::Deserialize;
use sha2::{Digest, Sha256};
use shellwing_vault::Backend;

use crate::server::{Loopback, client, query_encoded, query_value, random_text, runtime};
use crate::{kept_read, poisoned, short};

/// The scopes asked for: the app folder, a refresh token, and the account's
/// id and address.
pub const SCOPES: &str = "Files.ReadWrite.AppFolder offline_access User.Read";
/// The one without which there is nothing to sync.
const FOLDER_SCOPE: &str = "Files.ReadWrite.AppFolder";

/// The app registration `shellwing` in Microsoft Entra: any Microsoft
/// account, a public client (no secret), redirects `http://localhost` and
/// [`APP_REDIRECT`].
const CLIENT: &str = "e95ed146-2e13-4755-8162-a3df6fddd956";
/// Where the phones' browser comes back to: the app's own scheme, which
/// Android's manifest and iOS's sign-in sheet take.
pub const APP_REDIRECT: &str = "com.hivepaas.shellwing://auth";

/// How long before an access token runs out a new one is asked for.
const ACCESS_MARGIN: Duration = Duration::from_secs(60);
/// Waits before asking again when OneDrive is busy (429, 5xx) and says not
/// how long; after the last, the round ends and the next sync tries again.
#[cfg(not(test))]
const BUSY_WAITS: [Duration; 3] = [
    Duration::from_secs(1),
    Duration::from_secs(2),
    Duration::from_secs(4),
];
#[cfg(test)]
const BUSY_WAITS: [Duration; 3] = [Duration::from_millis(5); 3];
/// The longest `Retry-After` waited for within a round.
const LONGEST_WAIT: Duration = Duration::from_secs(30);
/// Within this, a read of a file outside a listing (`format.json`) trusts
/// the feed as last asked: a round asks it once.
const FRESH: Duration = Duration::from_secs(2);
/// The longest a round's listings take the feed as its first one found: a
/// round that failed before its end leaves none open past it.
const ROUND: Duration = Duration::from_secs(30);
/// The fields an item is described by, in the feed and an answer.
const ITEM_FIELDS: &str = "id,name,eTag,parentReference,deleted,file,folder";

/// Where Microsoft answers: its own addresses, or a fake one in the tests.
#[derive(Clone)]
struct Endpoints {
    auth: String,
    token: String,
    /// `https://graph.microsoft.com/v1.0`.
    api: String,
}

impl Endpoints {
    fn microsoft() -> Endpoints {
        let login = "https://login.microsoftonline.com/common/oauth2/v2.0";
        Endpoints {
            auth: format!("{login}/authorize"),
            token: format!("{login}/token"),
            api: "https://graph.microsoft.com/v1.0".into(),
        }
    }
}

/// The Microsoft account signed in.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Account {
    /// Its address, to show.
    pub email: String,
    /// Its id, which an address change leaves as it is.
    pub id: String,
}

pub use crate::Token;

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
#[serde(rename_all = "camelCase")]
struct Me {
    id: String,
    #[serde(default)]
    mail: Option<String>,
    #[serde(default)]
    user_principal_name: Option<String>,
}

#[derive(Default, Deserialize)]
#[serde(rename_all = "camelCase")]
struct Parent {
    #[serde(default)]
    path: Option<String>,
    #[serde(default)]
    drive_type: Option<String>,
}

#[derive(Deserialize)]
#[serde(rename_all = "camelCase")]
struct DriveItem {
    id: String,
    #[serde(default)]
    name: String,
    #[serde(default, rename = "eTag")]
    etag: String,
    #[serde(default)]
    parent_reference: Parent,
    #[serde(default)]
    deleted: Option<serde_json::Value>,
    #[serde(default)]
    file: Option<serde_json::Value>,
}

#[derive(Deserialize)]
struct DeltaPage {
    #[serde(default)]
    value: Vec<DriveItem>,
    #[serde(rename = "@odata.nextLink")]
    next: Option<String>,
    #[serde(rename = "@odata.deltaLink")]
    delta: Option<String>,
}

/// What Microsoft says when the app folder was not allowed.
fn not_allowed() -> io::Error {
    io::Error::new(
        io::ErrorKind::PermissionDenied,
        "shellwing was not allowed its folder in OneDrive: sign in again and allow it",
    )
}

/// What Microsoft says when a refresh token stopped working: signed out, or
/// access taken back.
fn signed_out() -> io::Error {
    io::Error::new(
        io::ErrorKind::PermissionDenied,
        "Microsoft signed this device out: connect again in Settings › Sync",
    )
}

fn organization() -> io::Error {
    io::Error::new(
        io::ErrorKind::Unsupported,
        "OneDrive of a work or school account is not supported yet: sign in with a personal Microsoft account",
    )
}

fn sent(e: reqwest::Error) -> io::Error {
    io::Error::other(short(&e.to_string()))
}

/// A path in the app folder as a URL takes it, each part encoded.
fn encoded_path(name: &str) -> String {
    name.split('/')
        .map(query_encoded)
        .collect::<Vec<_>>()
        .join("/")
}

/// A sign-in under way (desktop): a port listening, and the address to open.
pub struct SignIn {
    loopback: Loopback,
    endpoints: Endpoints,
    client: String,
    browser_url: String,
}

impl SignIn {
    /// Starts listening. Nothing has reached Microsoft yet.
    pub fn begin() -> io::Result<SignIn> {
        SignIn::begin_with(Endpoints::microsoft(), CLIENT)
    }

    fn begin_with(endpoints: Endpoints, client: &str) -> io::Result<SignIn> {
        let loopback = Loopback::bind_localhost("/")?;
        let browser_url = format!(
            "{}?client_id={}&response_type=code&redirect_uri={}&response_mode=query&scope={}&code_challenge={}&code_challenge_method=S256&state={}&prompt=select_account",
            endpoints.auth,
            query_encoded(client),
            query_encoded(&loopback.redirect),
            query_encoded(SCOPES),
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
    /// Nothing has reached Microsoft yet.
    pub fn begin() -> io::Result<AppSignIn> {
        AppSignIn::begin_with(Endpoints::microsoft(), CLIENT)
    }

    fn begin_with(endpoints: Endpoints, client: &str) -> io::Result<AppSignIn> {
        // 32 bytes: 43 characters, the least RFC 7636 takes.
        let verifier = random_text(32)?;
        let state = random_text(16)?;
        let challenge = URL_SAFE_NO_PAD.encode(Sha256::digest(verifier.as_bytes()));
        let browser_url = format!(
            "{}?client_id={}&response_type=code&redirect_uri={}&response_mode=query&scope={}&code_challenge={challenge}&code_challenge_method=S256&state={state}&prompt=select_account",
            endpoints.auth,
            query_encoded(client),
            query_encoded(APP_REDIRECT),
            query_encoded(SCOPES),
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
                "access_denied" | "consent_required" => not_allowed(),
                _ => io::Error::other(format!("Microsoft said {error}")),
            });
        }
        let code =
            query_value(query, "code").ok_or_else(|| io::Error::other("Microsoft gave no code"))?;
        exchange(
            &self.endpoints,
            &self.client,
            &code,
            &self.verifier,
            APP_REDIRECT,
        )
    }
}

/// Whether `scope` (as a token answer gives it) has the app folder.
fn has_folder(scope: &str) -> bool {
    scope
        .split_whitespace()
        .any(|s| s.eq_ignore_ascii_case(FOLDER_SCOPE))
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
        ("scope", SCOPES),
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
            "access_denied" | "consent_required" => not_allowed(),
            _ => io::Error::other(format!("Microsoft answered {status} to signing in")),
        });
    }
    let tokens: Tokens = runtime
        .block_on(async move { answer.json().await })
        .map_err(sent)?;
    if !has_folder(&tokens.scope) {
        return Err(not_allowed());
    }
    let refresh = tokens
        .refresh_token
        .ok_or_else(|| io::Error::other("Microsoft gave no token to keep"))?;
    let account = whose(&runtime, &http, endpoints, &tokens.access_token)?;
    Ok((refresh, account))
}

/// Whose account an access token is. An organization's is refused.
fn whose(
    runtime: &tokio::runtime::Runtime,
    http: &Client,
    endpoints: &Endpoints,
    access_token: &str,
) -> io::Result<Account> {
    let get = |path: &str| {
        let request = http
            .get(format!("{}{path}", endpoints.api))
            .bearer_auth(access_token);
        let answer = runtime
            .block_on(async move { request.send().await })
            .map_err(sent)?;
        match answer.status() {
            s if s.is_success() => Ok(answer),
            StatusCode::FORBIDDEN => Err(not_allowed()),
            s => Err(io::Error::other(format!(
                "OneDrive answered {} when asked whose account it is",
                s.as_u16()
            ))),
        }
    };
    let answer = get("/me?$select=id,mail,userPrincipalName")?;
    let me: Me = runtime
        .block_on(async move { answer.json().await })
        .map_err(sent)?;
    let answer = get("/me/drive/special/approot?$select=id,name,parentReference")?;
    let root: DriveItem = runtime
        .block_on(async move { answer.json().await })
        .map_err(sent)?;
    if root.parent_reference.drive_type.as_deref() != Some("personal") {
        return Err(organization());
    }
    let email = me
        .mail
        .filter(|m| !m.is_empty())
        .or(me.user_principal_name)
        .unwrap_or_default();
    Ok(Account { email, id: me.id })
}

/// A file in the app folder, as OneDrive last described it.
#[derive(Clone, Debug)]
struct Item {
    /// Its path in the app folder: `records/<id>.sw`.
    name: String,
    etag: String,
}

#[derive(Default)]
struct State {
    access: Option<(String, Instant)>,
    /// Whose OneDrive this is has been asked, once.
    checked: bool,
    /// The app folder's own path in the drive (`/drive/root:/Apps/shellwing`).
    root: Option<String>,
    /// Where the feed goes on from; None: not listed yet.
    link: Option<String>,
    /// When the feed was last asked.
    pulled: Option<Instant>,
    /// Within a round (`Backend::refresh` to `publish`): whether its listing
    /// asked the feed already, which its other listings take as it is.
    round: Option<bool>,
    /// When [`Backend::has_changes`] last asked the feed: a round that
    /// begins within [`FRESH`] of it takes that answer as its own.
    told: Option<Instant>,
    /// Every file in the app folder, by its id.
    files: HashMap<String, Item>,
    /// What was read, by file id, with the ETag it had.
    kept: HashMap<String, (String, Vec<u8>)>,
    /// The ETag of what this device last read or wrote of each file: what a
    /// write over it is conditional on. Not what the feed says since, which
    /// may be another device's write this one never read.
    seen: HashMap<String, String>,
}

impl State {
    /// Whether the round under way asked the feed already: its other looks
    /// take that answer (a round lists several folders and reads files,
    /// each a request otherwise). Outside a round, every listing asks.
    fn asked_this_round(&self) -> bool {
        self.round == Some(true) && self.pulled.is_some_and(|at| at.elapsed() < ROUND)
    }

    /// The feed was just asked, for the round under way too.
    fn pulled_now(&mut self) {
        self.pulled = Some(Instant::now());
        if let Some(asked) = &mut self.round {
            *asked = true;
        }
    }

    /// The id and conditional ETag of the file `name`.
    fn file_of(&self, name: &str) -> Option<(String, String)> {
        let (id, item) = self.files.iter().find(|(_, i)| i.name == name)?;
        let etag = self.seen.get(id).unwrap_or(&item.etag);
        Some((id.clone(), etag.clone()))
    }

    /// Forgets file `id`.
    fn drop_file(&mut self, id: &str) {
        self.files.remove(id);
        self.kept.remove(id);
        self.seen.remove(id);
    }

    /// Takes in an item as the feed or an answer gives it. Folders and what
    /// is outside the app folder are left out.
    fn take(&mut self, item: DriveItem) {
        if item.deleted.is_some() {
            return self.drop_file(&item.id);
        }
        if item.file.is_none() {
            return;
        }
        let Some(name) = self.relative(&item) else {
            return;
        };
        if self
            .kept
            .get(&item.id)
            .is_some_and(|(tag, _)| *tag != item.etag)
        {
            self.kept.remove(&item.id);
        }
        self.files.insert(
            item.id,
            Item {
                name,
                etag: item.etag,
            },
        );
    }

    /// An item's path in the app folder.
    fn relative(&self, item: &DriveItem) -> Option<String> {
        let root = self.root.as_deref()?;
        let parent = item.parent_reference.path.as_deref()?;
        if parent == root {
            return Some(item.name.clone());
        }
        let folder = parent.strip_prefix(root)?.strip_prefix('/')?;
        Some(format!("{folder}/{}", item.name))
    }
}

/// The backend of the app folder in a Microsoft account's OneDrive.
pub struct OneDrive {
    endpoints: Endpoints,
    client: String,
    token: Token,
    /// The account this place was signed in to; another is refused.
    account_id: String,
    runtime: tokio::runtime::Runtime,
    http: Client,
    state: Mutex<State>,
    /// Held while a token is renewed: the refresh token changes each time,
    /// so two at once would spend the same one.
    renewing: Mutex<()>,
    /// Held while the feed is asked, so writes several at once ask it once.
    pulling: Mutex<()>,
}

/// An answer that says what a write did: the item as it is now.
#[derive(Deserialize)]
struct Written {
    id: String,
    #[serde(default, rename = "eTag")]
    etag: String,
}

/// How a new file went.
enum Made {
    Done,
    /// Another device made it first.
    Taken,
}

impl OneDrive {
    /// Holds `token`, keeping in it each new refresh token. Making it does
    /// not reach Microsoft yet.
    pub fn open(token: Token, account_id: &str) -> io::Result<OneDrive> {
        OneDrive::open_with(Endpoints::microsoft(), CLIENT, token, account_id)
    }

    fn open_with(
        endpoints: Endpoints,
        client_id: &str,
        token: Token,
        account_id: &str,
    ) -> io::Result<OneDrive> {
        if token.current().is_empty() {
            return Err(signed_out());
        }
        let runtime = runtime()?;
        let http = client(&runtime)?;
        Ok(OneDrive {
            endpoints,
            client: client_id.to_string(),
            token,
            account_id: account_id.to_string(),
            runtime,
            http,
            state: Mutex::new(State::default()),
            renewing: Mutex::new(()),
            pulling: Mutex::new(()),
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
    /// OneDrive refused that one, so not it.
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
        let refresh = self.token.current();
        let answer = self.send(self.http.post(&self.endpoints.token).form(&[
            ("client_id", self.client.as_str()),
            ("grant_type", "refresh_token"),
            ("refresh_token", refresh.as_str()),
            ("scope", SCOPES),
        ]))?;
        if !answer.status().is_success() {
            let status = answer.status();
            let why: TokenError = self.json(answer).unwrap_or(TokenError {
                error: String::new(),
            });
            return Err(match why.error.as_str() {
                "invalid_grant" | "interaction_required" => signed_out(),
                _ => io::Error::other(format!("Microsoft answered {} to a token", status.as_u16())),
            });
        }
        let tokens: Tokens = self.json(answer)?;
        if !tokens.scope.is_empty() && !has_folder(&tokens.scope) {
            return Err(not_allowed());
        }
        if let Some(new) = tokens.refresh_token.filter(|t| !t.is_empty()) {
            self.token.set(&new);
        }
        let life = Duration::from_secs(tokens.expires_in.max(120)) - ACCESS_MARGIN;
        self.state()?.access = Some((tokens.access_token.clone(), Instant::now() + life));
        Ok(tokens.access_token)
    }

    /// A request with the token, to `path` under the API or to an address
    /// the API gave (the feed's next page). A 401 asks for another token,
    /// once; OneDrive busy is asked again after the wait it says, a few
    /// times.
    fn authorized(
        &self,
        method: Method,
        path: &str,
        build: impl Fn(RequestBuilder) -> RequestBuilder,
    ) -> io::Result<Response> {
        let url = if path.starts_with('/') {
            format!("{}{path}", self.endpoints.api)
        } else if path.starts_with(&format!("{}/", self.endpoints.api)) {
            path.to_string()
        } else {
            // The token goes nowhere else.
            return Err(io::Error::other("OneDrive gave an address elsewhere"));
        };
        let attempt = |token: &str| {
            self.send(build(
                self.http.request(method.clone(), &url).bearer_auth(token),
            ))
        };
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

    /// Why an answer is not a success, in words.
    fn refused(&self, answer: Response) -> io::Error {
        let status = answer.status();
        let body = self.bytes(answer).unwrap_or_default();
        let text = String::from_utf8_lossy(&body);
        if status == StatusCode::INSUFFICIENT_STORAGE || text.contains("quotaLimitReached") {
            return io::Error::other("the Microsoft account's storage is full");
        }
        match status {
            StatusCode::UNAUTHORIZED => signed_out(),
            StatusCode::FORBIDDEN => not_allowed(),
            s if busy_status(s) => busy_error("OneDrive is busy: trying again at the next sync"),
            s => io::Error::other(format!("OneDrive answered {}", s.as_u16())),
        }
    }

    /// Refuses another account than the place's, and learns where the app
    /// folder is.
    fn check_account(&self) -> io::Result<()> {
        if self.state()?.checked {
            return Ok(());
        }
        if !self.account_id.is_empty() {
            let answer = self.authorized(Method::GET, "/me?$select=id", |r| r)?;
            if !answer.status().is_success() {
                return Err(self.refused(answer));
            }
            let me: Me = self.json(answer)?;
            if me.id != self.account_id {
                return Err(io::Error::new(
                    io::ErrorKind::PermissionDenied,
                    "this device is signed in to another Microsoft account than its place's: connect again in Settings › Sync",
                ));
            }
        }
        let answer = self.authorized(
            Method::GET,
            "/me/drive/special/approot?$select=id,name,parentReference",
            |r| r,
        )?;
        if !answer.status().is_success() {
            return Err(self.refused(answer));
        }
        let root: DriveItem = self.json(answer)?;
        if root.parent_reference.drive_type.as_deref() != Some("personal") {
            return Err(organization());
        }
        let parent = root.parent_reference.path.unwrap_or_default();
        let mut state = self.state()?;
        state.root = Some(format!("{parent}/{}", root.name));
        state.checked = true;
        Ok(())
    }

    /// Brings the files up to date: the whole folder the first time, what
    /// changed since afterwards. `always`: ask the feed even if it was just
    /// asked.
    fn pull(&self, always: bool) -> io::Result<()> {
        self.check_account()?;
        let fresh = |state: &State| {
            state.asked_this_round() || state.pulled.is_some_and(|at| at.elapsed() < FRESH)
        };
        if (!always || self.state()?.asked_this_round()) && fresh(&*self.state()?) {
            return Ok(());
        }
        let _one = self.pulling.lock().map_err(poisoned)?;
        // Asked by another meanwhile.
        if (!always || self.state()?.asked_this_round()) && fresh(&*self.state()?) {
            return Ok(());
        }
        let link = self.state()?.link.clone();
        match link {
            Some(link) => self.feed(&link, false)?,
            None => self.feed(
                &format!("/me/drive/special/approot/delta?$select={ITEM_FIELDS}"),
                true,
            )?,
        }
        self.state()?.pulled_now();
        Ok(())
    }

    /// Reads the feed from `from` to its end. `whole`: it starts from
    /// nothing, so what it does not list is gone.
    fn feed(&self, from: &str, whole: bool) -> io::Result<()> {
        let mut items = Vec::new();
        let mut next = from.to_string();
        let link = loop {
            let answer = self.authorized(Method::GET, &next, |r| r)?;
            if answer.status() == StatusCode::GONE && !whole {
                // The feed lost its place: list the folder again.
                self.state()?.link = None;
                return self.feed(
                    &format!("/me/drive/special/approot/delta?$select={ITEM_FIELDS}"),
                    true,
                );
            }
            if !answer.status().is_success() {
                return Err(self.refused(answer));
            }
            let page: DeltaPage = self.json(answer)?;
            items.extend(page.value);
            match (page.next, page.delta) {
                (Some(n), _) => next = n,
                (None, link) => break link,
            }
        };
        let mut state = self.state()?;
        if whole {
            state.files.clear();
        }
        for item in items {
            state.take(item);
        }
        let ids: Vec<String> = state.files.keys().cloned().collect();
        state.kept.retain(|id, _| ids.contains(id));
        state.seen.retain(|id, _| ids.contains(id));
        state.link = link;
        Ok(())
    }

    /// Notes the file as OneDrive described it after this device wrote it.
    fn wrote(&self, answer: Response, name: &str, data: &[u8]) -> io::Result<()> {
        let item: Written = self.json(answer)?;
        let mut state = self.state()?;
        if kept_read(name) {
            state
                .kept
                .insert(item.id.clone(), (item.etag.clone(), data.to_vec()));
        }
        state.seen.insert(item.id.clone(), item.etag.clone());
        state.files.insert(
            item.id,
            Item {
                name: name.to_string(),
                etag: item.etag,
            },
        );
        Ok(())
    }

    /// Makes the file `name`, unless another device made it first.
    fn create(&self, name: &str, data: &[u8]) -> io::Result<Made> {
        let path = format!(
            "/me/drive/special/approot:/{}:/content?@microsoft.graph.conflictBehavior=fail",
            encoded_path(name)
        );
        let answer = self.authorized(Method::PUT, &path, |r| {
            r.header("Content-Type", "application/octet-stream")
                .body(data.to_vec())
        })?;
        match answer.status() {
            StatusCode::CONFLICT => {
                self.look_up(name)?;
                Ok(Made::Taken)
            }
            s if s.is_success() => {
                self.wrote(answer, name, data)?;
                Ok(Made::Done)
            }
            _ => Err(self.refused(answer)),
        }
    }

    /// Writes over file `id`, only if it is still `etag` when given.
    /// `Ok(false)`: it is not (another device wrote it, or removed it).
    fn update(&self, id: &str, name: &str, etag: Option<&str>, data: &[u8]) -> io::Result<bool> {
        let answer =
            self.authorized(Method::PUT, &format!("/me/drive/items/{id}/content"), |r| {
                let r = r
                    .header("Content-Type", "application/octet-stream")
                    .body(data.to_vec());
                match etag {
                    Some(tag) => r.header("If-Match", tag),
                    None => r,
                }
            })?;
        match answer.status() {
            // Changed since (412), or gone (404).
            StatusCode::PRECONDITION_FAILED | StatusCode::NOT_FOUND => {
                self.look_again(id)?;
                Ok(false)
            }
            s if s.is_success() => {
                self.wrote(answer, name, data)?;
                Ok(true)
            }
            _ => Err(self.refused(answer)),
        }
    }

    /// Asks OneDrive about file `id` now: changed (its new ETag, and what
    /// was kept of it dropped), or gone.
    fn look_again(&self, id: &str) -> io::Result<()> {
        let answer = self.authorized(
            Method::GET,
            &format!("/me/drive/items/{id}?$select={ITEM_FIELDS}"),
            |r| r,
        )?;
        self.took_in(id, answer)
    }

    /// Asks OneDrive about the file at `name`, which another device made.
    fn look_up(&self, name: &str) -> io::Result<()> {
        let answer = self.authorized(
            Method::GET,
            &format!(
                "/me/drive/special/approot:/{}?$select={ITEM_FIELDS}",
                encoded_path(name)
            ),
            |r| r,
        )?;
        let known = self.state()?.file_of(name).map(|(id, _)| id);
        match answer.status() {
            StatusCode::NOT_FOUND => {
                if let Some(id) = known {
                    self.state()?.drop_file(&id);
                }
                Ok(())
            }
            _ => self.took_in(known.as_deref().unwrap_or_default(), answer),
        }
    }

    /// Takes in an item's description; `id` is gone when there is none.
    fn took_in(&self, id: &str, answer: Response) -> io::Result<()> {
        match answer.status() {
            StatusCode::NOT_FOUND => {
                self.state()?.drop_file(id);
                Ok(())
            }
            s if s.is_success() => {
                let item: DriveItem = self.json(answer)?;
                let mut state = self.state()?;
                state.kept.remove(&item.id);
                state.seen.remove(&item.id);
                if !id.is_empty() && id != item.id {
                    state.drop_file(id);
                }
                state.take(item);
                Ok(())
            }
            _ => Err(self.refused(answer)),
        }
    }
}

/// Whether a status asks to be asked again later.
fn busy_status(s: StatusCode) -> bool {
    s == StatusCode::TOO_MANY_REQUESTS
        || (s.is_server_error() && s != StatusCode::INSUFFICIENT_STORAGE)
}

fn busy(answer: &Response) -> bool {
    busy_status(answer.status())
}

/// How long OneDrive asked to wait, at most [`LONGEST_WAIT`].
fn retry_after(answer: &Response) -> Option<Duration> {
    let seconds: u64 = answer
        .headers()
        .get("retry-after")?
        .to_str()
        .ok()?
        .trim()
        .parse()
        .ok()?;
    Some(Duration::from_secs(seconds).min(LONGEST_WAIT))
}

impl Backend for OneDrive {
    fn parallel(&self) -> usize {
        crate::AT_ONCE
    }

    /// The delta feed from where it was left: whether a file came, went or
    /// changed, other than as this device wrote it (its writes are known
    /// here already). Not before a first listing: the sync makes that one.
    fn has_changes(&self) -> Option<io::Result<bool>> {
        let files = |state: &State| {
            state
                .files
                .iter()
                .map(|(id, item)| (id.clone(), (item.name.clone(), item.etag.clone())))
                .collect::<HashMap<_, _>>()
        };
        let look = || {
            let before = {
                let mut state = self.state()?;
                // A round that failed before its end is over.
                state.round = None;
                if state.link.is_none() {
                    return Ok(false);
                }
                files(&state)
            };
            self.pull(true)?;
            let mut state = self.state()?;
            state.told = state.pulled;
            Ok(files(&state) != before)
        };
        Some(look())
    }

    /// A round begins: its first listing asks the feed, unless
    /// [`Backend::has_changes`] just did (the sync worker asks it before
    /// each sync of its own, which is then one request).
    fn refresh(&self) -> io::Result<()> {
        let mut state = self.state()?;
        let told = state.told.is_some_and(|at| at.elapsed() < FRESH);
        state.round = Some(told);
        Ok(())
    }

    fn publish(&self) -> io::Result<bool> {
        self.state()?.round = None;
        Ok(true)
    }

    fn list(&self, dir: &str) -> io::Result<Vec<String>> {
        self.pull(true)?;
        let prefix = format!("{dir}/");
        Ok(self
            .state()?
            .files
            .values()
            .filter_map(|i| i.name.strip_prefix(&prefix))
            .filter(|name| !name.contains('/'))
            .map(str::to_string)
            .collect())
    }

    fn read(&self, name: &str) -> io::Result<Option<Vec<u8>>> {
        self.pull(false)?;
        let (id, etag) = {
            let mut state = self.state()?;
            let Some((id, _)) = state.file_of(name) else {
                return Ok(None);
            };
            let Some(etag) = state.files.get(&id).map(|i| i.etag.clone()) else {
                return Ok(None);
            };
            if let Some((had, bytes)) = state.kept.get(&id).cloned()
                && had == etag
            {
                state.seen.insert(id, etag);
                return Ok(Some(bytes));
            }
            (id, etag)
        };
        // A redirect to a download address, which takes no token: reqwest
        // sends none to another host.
        let answer =
            self.authorized(Method::GET, &format!("/me/drive/items/{id}/content"), |r| r)?;
        match answer.status() {
            StatusCode::NOT_FOUND => {
                self.state()?.drop_file(&id);
                Ok(None)
            }
            s if s.is_success() => {
                let bytes = self.bytes(answer)?;
                // What was read may be newer than the listing's ETag (the
                // feed lags): a write over it is then refused, and read again.
                let mut state = self.state()?;
                if kept_read(name) {
                    state.kept.insert(id.clone(), (etag.clone(), bytes.clone()));
                }
                state.seen.insert(id, etag);
                Ok(Some(bytes))
            }
            _ => Err(self.refused(answer)),
        }
    }

    fn write(&self, name: &str, data: &[u8]) -> io::Result<()> {
        self.pull(false)?;
        for _ in 0..2 {
            let known = self.state()?.file_of(name);
            match known {
                Some((id, _)) => {
                    if self.update(&id, name, None, data)? {
                        return Ok(());
                    }
                }
                None => {
                    if let Made::Done = self.create(name, data)? {
                        return Ok(());
                    }
                }
            }
        }
        Err(io::Error::other(format!(
            "OneDrive kept refusing to write {name}"
        )))
    }

    fn remove(&self, name: &str) -> io::Result<()> {
        self.pull(false)?;
        let Some((id, _)) = self.state()?.file_of(name) else {
            return Ok(());
        };
        let answer = self.authorized(Method::DELETE, &format!("/me/drive/items/{id}"), |r| r)?;
        if !answer.status().is_success() && answer.status() != StatusCode::NOT_FOUND {
            return Err(self.refused(answer));
        }
        self.state()?.drop_file(&id);
        Ok(())
    }

    fn replace(&self, name: &str, data: &[u8]) -> io::Result<bool> {
        self.pull(false)?;
        let known = self.state()?.file_of(name);
        match known {
            Some((id, etag)) => self.update(&id, name, Some(&etag), data),
            None => Ok(matches!(self.create(name, data)?, Made::Done)),
        }
    }
}

#[cfg(test)]
mod tests;

/// A busy answer (a rate limit, Drive's quota), told apart from other
/// failures: the sync worker lets the place be for a while.
fn busy_error(text: &str) -> io::Error {
    io::Error::new(io::ErrorKind::ResourceBusy, text)
}
