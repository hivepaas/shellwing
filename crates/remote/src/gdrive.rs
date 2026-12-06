//! Google Drive: the app's hidden folder in a Google account
//! (docs/design/sync.md, Google Drive).
//!
//! **Where.** `appDataFolder`, through the `drive.appdata` scope alone: the
//! person does not see it in Drive, and shellwing sees nothing else there.
//! Every client of the Cloud project sees the same folder, so a person's
//! devices meet in it. Flat: a file's Drive name is the engine's path
//! (`records/<id>.sw`).
//!
//! **ETags.** Only Drive API v2 honours `If-Match`, and only v2 gives a file's
//! ETag (in a listing, the changes feed and a write's answer), so those go
//! through v2; reading, deleting and naming the account through v3. A round
//! with nothing new costs one call to the changes feed.
//!
//! **Two files, one name.** Drive does not refuse a second file of a name,
//! which two devices creating one record at once make. A `.sw` file's other
//! copies are listed as `<id> (drive <file id>).sw`, which the engine merges
//! as a sync tool's conflicted copies and removes once it has written.
//!
//! **Signing in** (desktop) is Google's installed-app flow: the browser, a
//! loopback port, PKCE ([`SignIn`]). The refresh token is the place's secret.

use std::collections::{BTreeMap, HashMap};
use std::io;
use std::sync::atomic::AtomicBool;
use std::sync::{Arc, Mutex, MutexGuard};
use std::time::{Duration, Instant};

use reqwest::{Client, Method, RequestBuilder, Response, StatusCode};
use serde::Deserialize;
use shellwing_vault::Backend;

use base64::Engine;
use base64::engine::general_purpose::URL_SAFE_NO_PAD;
use sha2::{Digest, Sha256};

use crate::server::{Loopback, client, query_decoded, query_encoded, random_text, runtime};
use crate::{kept_read, poisoned, short};

/// The only scope asked for: the app's own hidden folder.
pub const SCOPE: &str = "https://www.googleapis.com/auth/drive.appdata";

/// The desktop client of the Cloud project `shellwing`, for macOS, Windows
/// and Linux. Every client must be in that one project: another's would see
/// another (empty) hidden folder.
const DESKTOP_CLIENT: &str =
    "336820239733-uul79e50egffia4mhasqurj85ol39uad.apps.googleusercontent.com";

/// The iOS client: Google gives an iOS client no secret. Its reversed id is
/// the scheme the browser sheet comes back to.
const IOS_CLIENT: &str = "336820239733-ud0avt5k21kkqo0c9k264jg6ttf6rtgm.apps.googleusercontent.com";

/// The desktop client's secret. Google does not treat an installed app's as
/// one, but it stays out of the source: from the build's environment.
const DESKTOP_SECRET: Option<&str> = option_env!("SHELLWING_GOOGLE_SECRET");

/// How long before an access token runs out a new one is asked for.
const ACCESS_MARGIN: Duration = Duration::from_secs(60);
/// How long a token the platform gave is used before asking it again: it
/// gives the one it holds while that is good, and a new one after.
const PLATFORM_ACCESS_LIFE: Duration = Duration::from_secs(10 * 60);
/// The most files asked for at a time, in a listing or the changes feed.
const PAGE: u32 = 1000;
/// Waits before asking again when Drive is busy (429, 5xx, a rate limit);
/// after the last, the round ends and the next sync tries again.
#[cfg(not(test))]
const BUSY_WAITS: [Duration; 3] = [
    Duration::from_secs(1),
    Duration::from_secs(2),
    Duration::from_secs(4),
];
#[cfg(test)]
const BUSY_WAITS: [Duration; 3] = [Duration::from_millis(5); 3];
/// The fields a file is described by, in a v2 listing, change or answer.
const FILE_FIELDS: &str = "id,title,etag,createdDate,modifiedDate,labels(trashed)";

/// Whether this build can sign in to Google: it came with the desktop
/// client's secret.
pub fn offered() -> bool {
    DESKTOP_SECRET.is_some_and(|s| !s.is_empty())
}

/// Access tokens the platform gives, where the app signs in through it and
/// keeps no refresh token of its own: Android, through Google Play services
/// (docs/design/sync.md, Google Drive).
pub trait AccessTokens: Send + Sync {
    /// A token for `drive.appdata`. `again`: Drive refused the last one, so
    /// not that one. Blocks: called off the UI thread.
    fn access_token(&self, again: bool) -> io::Result<String>;
}

/// The platform's tokens, once it said it has them.
static PLATFORM: Mutex<Option<Arc<dyn AccessTokens>>> = Mutex::new(None);

/// Where a place with no refresh token gets its tokens.
pub fn set_platform_tokens(tokens: Option<Arc<dyn AccessTokens>>) {
    if let Ok(mut platform) = PLATFORM.lock() {
        *platform = tokens;
    }
}

fn platform_tokens() -> Option<Arc<dyn AccessTokens>> {
    PLATFORM.lock().ok().and_then(|p| p.clone())
}

/// Where Google answers: its own addresses, or a fake one in the tests.
#[derive(Clone)]
struct Endpoints {
    auth: String,
    token: String,
    revoke: String,
    /// `https://www.googleapis.com`: `drive/v2`, `drive/v3`, `upload/…`.
    api: String,
}

impl Endpoints {
    fn google() -> Endpoints {
        Endpoints {
            auth: "https://accounts.google.com/o/oauth2/v2/auth".into(),
            token: "https://oauth2.googleapis.com/token".into(),
            revoke: "https://oauth2.googleapis.com/revoke".into(),
            api: "https://www.googleapis.com".into(),
        }
    }
}

/// The app's OAuth client on this platform.
#[derive(Clone)]
struct OAuthClient {
    id: String,
    secret: String,
}

impl OAuthClient {
    fn ios() -> OAuthClient {
        OAuthClient {
            id: IOS_CLIENT.into(),
            secret: String::new(),
        }
    }

    /// This platform's: a refresh token is good with the client it came from.
    fn here() -> io::Result<OAuthClient> {
        if cfg!(target_os = "ios") {
            Ok(OAuthClient::ios())
        } else {
            OAuthClient::desktop()
        }
    }

    /// The form fields that name it: no secret where it has none.
    fn fields(&self) -> Vec<(&'static str, String)> {
        let mut f = vec![("client_id", self.id.clone())];
        if !self.secret.is_empty() {
            f.push(("client_secret", self.secret.clone()));
        }
        f
    }

    fn desktop() -> io::Result<OAuthClient> {
        match DESKTOP_SECRET {
            Some(secret) if !secret.is_empty() => Ok(OAuthClient {
                id: DESKTOP_CLIENT.into(),
                secret: secret.into(),
            }),
            _ => Err(io::Error::new(
                io::ErrorKind::Unsupported,
                "this build of shellwing cannot sign in to Google",
            )),
        }
    }
}

/// The Google account signed in, as Drive names it.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Account {
    /// Its address, to show.
    pub email: String,
    /// Its id in Drive (`permissionId`), which an address change leaves as
    /// it is.
    pub id: String,
}

#[derive(Deserialize)]
struct Tokens {
    access_token: String,
    #[serde(default)]
    refresh_token: Option<String>,
    #[serde(default)]
    expires_in: u64,
    /// The scopes granted, space-separated: a person may untick one.
    #[serde(default)]
    scope: String,
}

#[derive(Deserialize)]
struct TokenError {
    #[serde(default)]
    error: String,
}

#[derive(Deserialize)]
struct About {
    user: AboutUser,
}

#[derive(Deserialize)]
#[serde(rename_all = "camelCase")]
struct AboutUser {
    #[serde(default)]
    email_address: String,
    #[serde(default)]
    permission_id: String,
}

/// What Google says when the person kept the box of the one scope unticked.
fn not_allowed() -> io::Error {
    io::Error::new(
        io::ErrorKind::PermissionDenied,
        "shellwing was not allowed its folder in Google Drive: sign in again and leave its box ticked",
    )
}

/// What Google says when a refresh token stopped working: signed out there,
/// access taken back, or (while the app is in Testing) a week gone by.
fn signed_out() -> io::Error {
    io::Error::new(
        io::ErrorKind::PermissionDenied,
        "Google signed this device out: connect again in Settings › Sync",
    )
}

/// A sign-in under way (desktop): a port listening, and the address to open.
pub struct SignIn {
    loopback: Loopback,
    endpoints: Endpoints,
    client: OAuthClient,
    browser_url: String,
}

impl SignIn {
    /// Starts listening. Nothing has reached Google yet.
    pub fn begin() -> io::Result<SignIn> {
        SignIn::begin_with(Endpoints::google(), OAuthClient::desktop()?)
    }

    fn begin_with(endpoints: Endpoints, client: OAuthClient) -> io::Result<SignIn> {
        let loopback = Loopback::bind("/")?;
        let browser_url = format!(
            "{}?client_id={}&redirect_uri={}&response_type=code&scope={}&code_challenge={}&code_challenge_method=S256&state={}&access_type=offline&prompt=consent",
            endpoints.auth,
            query_encoded(&client.id),
            query_encoded(&loopback.redirect),
            query_encoded(SCOPE),
            loopback.challenge,
            loopback.state,
        );
        Ok(SignIn {
            loopback,
            endpoints,
            client,
            browser_url,
        })
    }

    /// What to open in the browser.
    pub fn browser_url(&self) -> &str {
        &self.browser_url
    }

    /// Waits for the browser, exchanges its code, and asks Drive whose
    /// account it is. Gives the refresh token, the place's secret. Blocks:
    /// not for the UI thread.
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

/// The browser's code for a refresh token, and whose account it is.
fn exchange(
    endpoints: &Endpoints,
    oauth: &OAuthClient,
    code: &str,
    verifier: &str,
    redirect: &str,
) -> io::Result<(String, Account)> {
    let runtime = runtime()?;
    let http = client(&runtime)?;
    let mut form = oauth.fields();
    form.extend([
        ("code", code.to_string()),
        ("code_verifier", verifier.to_string()),
        ("grant_type", "authorization_code".to_string()),
        ("redirect_uri", redirect.to_string()),
    ]);
    let request = http.post(&endpoints.token).form(&form);
    let answer = runtime
        .block_on(async move { request.send().await })
        .map_err(|e| io::Error::other(short(&e.to_string())))?;
    if !answer.status().is_success() {
        return Err(io::Error::other(format!(
            "Google answered {} to signing in",
            answer.status().as_u16()
        )));
    }
    let tokens: Tokens = runtime
        .block_on(async move { answer.json().await })
        .map_err(|e| io::Error::other(short(&e.to_string())))?;
    if !tokens.scope.split_whitespace().any(|s| s == SCOPE) {
        return Err(not_allowed());
    }
    let refresh = tokens
        .refresh_token
        .ok_or_else(|| io::Error::other("Google gave no token to keep"))?;
    let account = whose(&runtime, &http, endpoints, &tokens.access_token)?;
    Ok((refresh, account))
}

/// A sign-in in an app's own browser sheet (iOS's
/// ASWebAuthenticationSession): the browser comes back to the app's scheme,
/// the client id reversed, with the code.
pub struct AppSignIn {
    endpoints: Endpoints,
    client: OAuthClient,
    verifier: String,
    state: String,
    scheme: String,
    redirect: String,
    browser_url: String,
}

impl AppSignIn {
    /// iOS's. Nothing has reached Google yet.
    pub fn begin() -> io::Result<AppSignIn> {
        AppSignIn::begin_with(Endpoints::google(), OAuthClient::ios())
    }

    fn begin_with(endpoints: Endpoints, client: OAuthClient) -> io::Result<AppSignIn> {
        // 32 bytes: 43 characters, the least RFC 7636 takes.
        let verifier = random_text(32)?;
        let state = random_text(16)?;
        let challenge = URL_SAFE_NO_PAD.encode(Sha256::digest(verifier.as_bytes()));
        let scheme = format!(
            "com.googleusercontent.apps.{}",
            client.id.trim_end_matches(".apps.googleusercontent.com")
        );
        let redirect = format!("{scheme}:/oauth2redirect");
        let browser_url = format!(
            "{}?client_id={}&redirect_uri={}&response_type=code&scope={}&code_challenge={challenge}&code_challenge_method=S256&state={state}&access_type=offline&prompt=consent",
            endpoints.auth,
            query_encoded(&client.id),
            query_encoded(&redirect),
            query_encoded(SCOPE),
        );
        Ok(AppSignIn {
            endpoints,
            client,
            verifier,
            state,
            scheme,
            redirect,
            browser_url,
        })
    }

    /// What to open in the browser sheet.
    pub fn browser_url(&self) -> &str {
        &self.browser_url
    }

    /// The scheme the sheet comes back to.
    pub fn scheme(&self) -> &str {
        &self.scheme
    }

    /// Takes the address the sheet came back to: exchanges its code. Gives
    /// the refresh token, the place's secret. Blocks: not for the UI thread.
    pub fn finish(&self, callback: &str) -> io::Result<(String, Account)> {
        let query = callback
            .strip_prefix(&self.redirect)
            .and_then(|rest| rest.strip_prefix('?'))
            .ok_or_else(|| io::Error::other("signing in came back somewhere else"))?;
        let value = |name: &str| {
            query.split('&').find_map(|pair| {
                let (k, v) = pair.split_once('=')?;
                (k == name).then(|| query_decoded(v))
            })
        };
        if value("state").as_deref() != Some(self.state.as_str()) {
            return Err(io::Error::other(
                "signing in came back from another request",
            ));
        }
        if let Some(error) = value("error") {
            return Err(if error == "access_denied" {
                not_allowed()
            } else {
                io::Error::other(format!("Google said {error}"))
            });
        }
        let code = value("code").ok_or_else(|| io::Error::other("Google gave no code"))?;
        exchange(
            &self.endpoints,
            &self.client,
            &code,
            &self.verifier,
            &self.redirect,
        )
    }
}

/// Whose account an access token is, as Drive names it.
fn whose(
    runtime: &tokio::runtime::Runtime,
    http: &Client,
    endpoints: &Endpoints,
    access_token: &str,
) -> io::Result<Account> {
    let request = http
        .get(format!("{}/drive/v3/about", endpoints.api))
        .query(&[("fields", "user(emailAddress,permissionId)")])
        .bearer_auth(access_token);
    let answer = runtime
        .block_on(async move { request.send().await })
        .map_err(|e| io::Error::other(short(&e.to_string())))?;
    match answer.status() {
        s if s.is_success() => {}
        StatusCode::FORBIDDEN => return Err(not_allowed()),
        s => {
            return Err(io::Error::other(format!(
                "Google Drive answered {} when asked whose account it is",
                s.as_u16()
            )));
        }
    }
    let about: About = runtime
        .block_on(async move { answer.json().await })
        .map_err(|e| io::Error::other(short(&e.to_string())))?;
    Ok(Account {
        email: about.user.email_address,
        id: about.user.permission_id,
    })
}

/// Whose account `access_token` (the platform's, once signed in) is.
/// Blocks: not for the UI thread.
pub fn account(access_token: &str) -> io::Result<Account> {
    let runtime = runtime()?;
    let http = client(&runtime)?;
    whose(&runtime, &http, &Endpoints::google(), access_token)
}

/// Takes back what this device was allowed: its refresh token stops working.
/// Blocks: not for the UI thread.
pub fn revoke(refresh_token: &str) -> io::Result<()> {
    revoke_at(&Endpoints::google(), refresh_token)
}

fn revoke_at(endpoints: &Endpoints, refresh_token: &str) -> io::Result<()> {
    let runtime = runtime()?;
    let request = client(&runtime)?
        .post(&endpoints.revoke)
        .form(&[("token", refresh_token)]);
    let answer = runtime
        .block_on(async move { request.send().await })
        .map_err(|e| io::Error::other(short(&e.to_string())))?;
    // 400: already not working, which is what was wanted.
    if answer.status().is_success() || answer.status() == StatusCode::BAD_REQUEST {
        Ok(())
    } else {
        Err(io::Error::other(format!(
            "Google answered {} to signing out",
            answer.status().as_u16()
        )))
    }
}

/// A file in the hidden folder, as Drive last described it.
#[derive(Clone, Debug)]
struct Item {
    name: String,
    etag: String,
    /// RFC 3339, which sorts as text.
    created: String,
    modified: String,
}

#[derive(Deserialize)]
#[serde(rename_all = "camelCase")]
struct FileV2 {
    id: String,
    #[serde(default)]
    title: String,
    #[serde(default)]
    etag: String,
    #[serde(default)]
    created_date: String,
    #[serde(default)]
    modified_date: String,
    #[serde(default)]
    labels: Labels,
}

#[derive(Default, Deserialize)]
struct Labels {
    #[serde(default)]
    trashed: bool,
}

impl FileV2 {
    fn item(self) -> (String, Item) {
        (
            self.id,
            Item {
                name: self.title,
                etag: self.etag,
                created: self.created_date,
                modified: self.modified_date,
            },
        )
    }
}

#[derive(Deserialize)]
#[serde(rename_all = "camelCase")]
struct Listing {
    #[serde(default)]
    items: Vec<FileV2>,
    next_page_token: Option<String>,
}

#[derive(Deserialize)]
#[serde(rename_all = "camelCase")]
struct ChangesV2 {
    #[serde(default)]
    items: Vec<ChangeV2>,
    next_page_token: Option<String>,
    new_start_page_token: Option<String>,
}

#[derive(Deserialize)]
#[serde(rename_all = "camelCase")]
struct ChangeV2 {
    file_id: String,
    #[serde(default)]
    deleted: bool,
    file: Option<FileV2>,
}

#[derive(Deserialize)]
#[serde(rename_all = "camelCase")]
struct StartPage {
    start_page_token: String,
}

/// A `.sw` file's name for one of its other copies: `records/<id>.sw` and
/// file `X` give `records/<id> (drive X).sw`.
fn copy_name(name: &str, file: &str) -> String {
    match name.strip_suffix(".sw") {
        Some(stem) => format!("{stem} (drive {file}).sw"),
        None => format!("{name} (drive {file})"),
    }
}

/// The names the engine sees, each to its file: of several files of one
/// name, a `.sw` one's oldest keeps the name and the others are copies; any
/// other's newest is the one (one writer: the others are leftovers).
fn shown_names(files: &HashMap<String, Item>) -> BTreeMap<String, String> {
    let mut by_name: BTreeMap<&str, Vec<(&String, &Item)>> = BTreeMap::new();
    for (id, item) in files {
        by_name.entry(&item.name).or_default().push((id, item));
    }
    let mut shown = BTreeMap::new();
    for (name, mut group) in by_name {
        if name.ends_with(".sw") {
            group.sort_by(|a, b| (&a.1.created, a.0).cmp(&(&b.1.created, b.0)));
            for (n, (id, _)) in group.into_iter().enumerate() {
                let key = if n == 0 {
                    name.to_string()
                } else {
                    copy_name(name, id)
                };
                shown.insert(key, id.clone());
            }
        } else if let Some((id, _)) = group
            .into_iter()
            .max_by(|a, b| (&a.1.modified, a.0).cmp(&(&b.1.modified, b.0)))
        {
            shown.insert(name.to_string(), id.clone());
        }
    }
    shown
}

#[derive(Default)]
struct State {
    access: Option<(String, Instant)>,
    /// Whose Drive this is has been asked, once.
    checked: bool,
    /// Where the changes feed goes on from; None: not listed yet.
    page: Option<String>,
    /// When the feed was last asked.
    pulled: Option<Instant>,
    /// Within a round (`Backend::refresh` to `publish`): whether its listing
    /// asked the feed already, which its other listings take as it is.
    round: Option<bool>,
    /// When [`Backend::has_changes`] last asked the feed: a round that
    /// begins within [`FRESH`] of it takes that answer as its own.
    told: Option<Instant>,
    /// Every file in the hidden folder, by its id.
    files: HashMap<String, Item>,
    /// What was read, by file id, with the ETag it had.
    kept: HashMap<String, (String, Vec<u8>)>,
    /// The ETag of what this device last read or wrote of each file: what a
    /// write over it is conditional on. Not what the changes feed says since,
    /// which may be another device's write this one never read.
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
}

/// The backend of the app's hidden folder in a Google account's Drive.
/// How a [`Drive`] gets its access tokens.
enum Auth {
    /// From its own refresh token (desktop, iOS).
    Refresh {
        client: OAuthClient,
        refresh_token: String,
    },
    /// From the platform (Android).
    Platform(Arc<dyn AccessTokens>),
}

pub struct Drive {
    endpoints: Endpoints,
    auth: Auth,
    /// The account this place was signed in to; another is refused.
    account_id: String,
    runtime: tokio::runtime::Runtime,
    http: Client,
    state: Mutex<State>,
}

/// Within this, a read of a file outside a listing (`format.json`) trusts
/// the feed as last asked: a round asks it once.
const FRESH: Duration = Duration::from_secs(2);
/// The longest a round's listings take the feed as its first one found: a
/// round that failed before its end leaves none open past it.
const ROUND: Duration = Duration::from_secs(30);

impl Drive {
    /// The desktop's. Making it does not reach Google yet.
    /// With no refresh token, the platform's tokens ([`set_platform_tokens`]).
    pub fn open(refresh_token: &str, account_id: &str) -> io::Result<Drive> {
        let auth = match (refresh_token, platform_tokens()) {
            ("", Some(tokens)) => Auth::Platform(tokens),
            ("", None) => return Err(signed_out()),
            (token, _) => Auth::Refresh {
                client: OAuthClient::here()?,
                refresh_token: token.to_string(),
            },
        };
        Drive::open_with(Endpoints::google(), auth, account_id)
    }

    fn open_with(endpoints: Endpoints, auth: Auth, account_id: &str) -> io::Result<Drive> {
        let runtime = runtime()?;
        let http = client(&runtime)?;
        Ok(Drive {
            endpoints,
            auth,
            account_id: account_id.to_string(),
            runtime,
            http,
            state: Mutex::new(State::default()),
        })
    }

    fn state(&self) -> io::Result<MutexGuard<'_, State>> {
        self.state.lock().map_err(poisoned)
    }

    fn send(&self, request: RequestBuilder) -> io::Result<Response> {
        self.runtime
            .block_on(async move { request.send().await })
            .map_err(|e| io::Error::other(short(&e.to_string())))
    }

    fn json<T: serde::de::DeserializeOwned>(&self, answer: Response) -> io::Result<T> {
        self.runtime
            .block_on(async move { answer.json().await })
            .map_err(|e| io::Error::other(short(&e.to_string())))
    }

    fn bytes(&self, answer: Response) -> io::Result<Vec<u8>> {
        self.runtime
            .block_on(async move { answer.bytes().await })
            .map(|b| b.to_vec())
            .map_err(|e| io::Error::other(short(&e.to_string())))
    }

    /// An access token, a new one once it is about to run out.
    /// `again`: Drive refused the one kept.
    fn access(&self, again: bool) -> io::Result<String> {
        if !again
            && let Some((token, until)) = &self.state()?.access
            && Instant::now() < *until
        {
            return Ok(token.clone());
        }
        let (client, refresh_token) = match &self.auth {
            Auth::Refresh {
                client,
                refresh_token,
            } => (client, refresh_token),
            Auth::Platform(tokens) => {
                let token = tokens.access_token(again)?;
                // Google's last an hour; the platform renews them itself.
                self.state()?.access = Some((token.clone(), Instant::now() + PLATFORM_ACCESS_LIFE));
                return Ok(token);
            }
        };
        let mut form = client.fields();
        form.extend([
            ("refresh_token", refresh_token.clone()),
            ("grant_type", "refresh_token".to_string()),
        ]);
        let answer = self.send(self.http.post(&self.endpoints.token).form(&form))?;
        if !answer.status().is_success() {
            let status = answer.status();
            let why: TokenError = self.json(answer).unwrap_or(TokenError {
                error: String::new(),
            });
            return Err(if why.error == "invalid_grant" {
                signed_out()
            } else {
                io::Error::other(format!("Google answered {} to a token", status.as_u16()))
            });
        }
        let tokens: Tokens = self.json(answer)?;
        if !tokens.scope.is_empty() && !tokens.scope.split_whitespace().any(|s| s == SCOPE) {
            return Err(not_allowed());
        }
        let life = Duration::from_secs(tokens.expires_in.max(120)) - ACCESS_MARGIN;
        self.state()?.access = Some((tokens.access_token.clone(), Instant::now() + life));
        Ok(tokens.access_token)
    }

    /// A request with the token. A 401 asks for another token, once; Drive
    /// busy is asked again after a wait, a few times.
    fn authorized(
        &self,
        method: Method,
        path: &str,
        build: impl Fn(RequestBuilder) -> RequestBuilder,
    ) -> io::Result<Response> {
        let url = format!("{}{path}", self.endpoints.api);
        let attempt = |token: String| {
            self.send(build(
                self.http.request(method.clone(), &url).bearer_auth(token),
            ))
        };
        let mut waits = BUSY_WAITS.iter();
        loop {
            let mut answer = attempt(self.access(false)?)?;
            if answer.status() == StatusCode::UNAUTHORIZED {
                self.state()?.access = None;
                answer = attempt(self.access(true)?)?;
            }
            if !busy(&answer) {
                return Ok(answer);
            }
            match waits.next() {
                Some(wait) => std::thread::sleep(*wait),
                None => return Ok(answer),
            }
        }
    }

    /// Why an answer is not a success, in words.
    fn refused(&self, answer: Response) -> io::Error {
        let status = answer.status();
        let body = self.bytes(answer).unwrap_or_default();
        let text = String::from_utf8_lossy(&body);
        if text.contains("storageQuotaExceeded") {
            return io::Error::other("the Google account's storage is full");
        }
        match status {
            StatusCode::UNAUTHORIZED => signed_out(),
            StatusCode::FORBIDDEN if text.contains("insufficient") => not_allowed(),
            StatusCode::TOO_MANY_REQUESTS => {
                busy_error("Google Drive is busy: trying again at the next sync")
            }
            s if s.is_server_error() || text.contains("ateLimitExceeded") => {
                busy_error("Google Drive is busy: trying again at the next sync")
            }
            s => io::Error::other(format!("Google Drive answered {}", s.as_u16())),
        }
    }

    /// Refuses another account than the place's: a device signed in to
    /// another would see another, empty, folder.
    fn check_account(&self) -> io::Result<()> {
        if self.state()?.checked {
            return Ok(());
        }
        if !self.account_id.is_empty() {
            let answer = self.authorized(Method::GET, "/drive/v3/about", |r| {
                r.query(&[("fields", "user(permissionId)")])
            })?;
            if !answer.status().is_success() {
                return Err(self.refused(answer));
            }
            let about: About = self.json(answer)?;
            if about.user.permission_id != self.account_id {
                return Err(io::Error::new(
                    io::ErrorKind::PermissionDenied,
                    "this device is signed in to another Google account than its place's: connect again in Settings › Sync",
                ));
            }
        }
        self.state()?.checked = true;
        Ok(())
    }

    /// Brings the files up to date: the whole folder the first time, what
    /// changed since afterwards. `always`: ask the feed even if it was just
    /// asked.
    fn pull(&self, always: bool) -> io::Result<()> {
        self.check_account()?;
        let page = {
            let state = self.state()?;
            if state.asked_this_round()
                || !always && state.pulled.is_some_and(|at| at.elapsed() < FRESH)
            {
                return Ok(());
            }
            state.page.clone()
        };
        match page {
            None => self.list_all(),
            Some(page) => self.changes_since(page),
        }?;
        self.state()?.pulled_now();
        Ok(())
    }

    fn list_all(&self) -> io::Result<()> {
        // The feed's token first: what changes during the listing comes again.
        let answer = self.authorized(Method::GET, "/drive/v2/changes/startPageToken", |r| {
            r.query(&[("spaces", "appDataFolder")])
        })?;
        if !answer.status().is_success() {
            return Err(self.refused(answer));
        }
        let start: StartPage = self.json(answer)?;
        let mut files = HashMap::new();
        let mut next: Option<String> = None;
        loop {
            let token = next.clone();
            let answer = self.authorized(Method::GET, "/drive/v2/files", |r| {
                let r = r.query(&[
                    ("spaces", "appDataFolder"),
                    ("q", "'appDataFolder' in parents and trashed = false"),
                    ("maxResults", &PAGE.to_string()),
                    ("fields", &format!("nextPageToken,items({FILE_FIELDS})")),
                ]);
                match &token {
                    Some(t) => r.query(&[("pageToken", t)]),
                    None => r,
                }
            })?;
            if !answer.status().is_success() {
                return Err(self.refused(answer));
            }
            let listing: Listing = self.json(answer)?;
            files.extend(listing.items.into_iter().map(FileV2::item));
            next = listing.next_page_token;
            if next.is_none() {
                break;
            }
        }
        let mut state = self.state()?;
        state.kept.retain(|id, _| files.contains_key(id));
        state.seen.retain(|id, _| files.contains_key(id));
        state.files = files;
        state.page = Some(start.start_page_token);
        Ok(())
    }

    fn changes_since(&self, mut page: String) -> io::Result<()> {
        loop {
            let token = page.clone();
            let answer = self.authorized(Method::GET, "/drive/v2/changes", |r| {
                r.query(&[
                    ("pageToken", token.as_str()),
                    ("spaces", "appDataFolder"),
                    ("includeDeleted", "true"),
                    ("maxResults", &PAGE.to_string()),
                    (
                        "fields",
                        &format!(
                            "nextPageToken,newStartPageToken,items(fileId,deleted,file({FILE_FIELDS}))"
                        ),
                    ),
                ])
            })?;
            if !answer.status().is_success() {
                return Err(self.refused(answer));
            }
            let changes: ChangesV2 = self.json(answer)?;
            let mut state = self.state()?;
            for change in changes.items {
                match change.file {
                    Some(file) if !change.deleted && !file.labels.trashed => {
                        let (id, item) = file.item();
                        if state
                            .kept
                            .get(&id)
                            .is_some_and(|(tag, _)| *tag != item.etag)
                        {
                            state.kept.remove(&id);
                        }
                        state.files.insert(id, item);
                    }
                    _ => {
                        state.files.remove(&change.file_id);
                        state.kept.remove(&change.file_id);
                        state.seen.remove(&change.file_id);
                    }
                }
            }
            if let Some(next) = changes.new_start_page_token {
                state.page = Some(next);
                return Ok(());
            }
            match changes.next_page_token {
                Some(next) => page = next,
                // Neither: start over with a whole listing next time.
                None => {
                    state.page = None;
                    return Ok(());
                }
            }
        }
    }

    /// The file shown as `name`, and its ETag as this device last read or
    /// wrote it (else as listed).
    fn file_of(&self, name: &str) -> io::Result<Option<(String, String)>> {
        let state = self.state()?;
        Ok(shown_names(&state.files).get(name).and_then(|id| {
            let etag = state
                .seen
                .get(id)
                .or_else(|| state.files.get(id).map(|i| &i.etag))?;
            Some((id.clone(), etag.clone()))
        }))
    }

    /// The ETag Drive lists for file `id` now.
    fn listed_etag(&self, id: &str) -> io::Result<Option<String>> {
        Ok(self.state()?.files.get(id).map(|i| i.etag.clone()))
    }

    /// Notes the file as Drive described it after this device wrote it.
    fn wrote(&self, answer: Response, data: &[u8]) -> io::Result<()> {
        let file: FileV2 = self.json(answer)?;
        let (id, item) = file.item();
        let mut state = self.state()?;
        if kept_read(&item.name) {
            state
                .kept
                .insert(id.clone(), (item.etag.clone(), data.to_vec()));
        }
        state.seen.insert(id.clone(), item.etag.clone());
        state.files.insert(id, item);
        Ok(())
    }

    /// Makes a file named `name`. No condition can guard it: Drive has no
    /// unique names.
    fn create(&self, name: &str, data: &[u8]) -> io::Result<()> {
        let boundary = format!("shellwing{}", crate::server::random_text(12)?);
        let meta = serde_json::json!({ "title": name, "parents": [{ "id": "appDataFolder" }] });
        let mut body = Vec::with_capacity(data.len() + 512);
        body.extend_from_slice(
            format!("--{boundary}\r\nContent-Type: application/json; charset=UTF-8\r\n\r\n{meta}\r\n--{boundary}\r\nContent-Type: application/octet-stream\r\n\r\n")
                .as_bytes(),
        );
        body.extend_from_slice(data);
        body.extend_from_slice(format!("\r\n--{boundary}--").as_bytes());
        let answer = self.authorized(Method::POST, "/upload/drive/v2/files", |r| {
            r.query(&[("uploadType", "multipart"), ("fields", FILE_FIELDS)])
                .header(
                    "Content-Type",
                    format!("multipart/related; boundary={boundary}"),
                )
                .body(body.clone())
        })?;
        if !answer.status().is_success() {
            return Err(self.refused(answer));
        }
        self.wrote(answer, data)
    }

    /// Writes over file `id`, only if it is still `etag` when given.
    /// `Ok(false)`: it is not (another device wrote it, or removed it).
    fn update(&self, id: &str, etag: Option<&str>, data: &[u8]) -> io::Result<bool> {
        let answer =
            self.authorized(Method::PUT, &format!("/upload/drive/v2/files/{id}"), |r| {
                let r = r
                    .query(&[("uploadType", "media"), ("fields", FILE_FIELDS)])
                    .header("Content-Type", "application/octet-stream")
                    .body(data.to_vec());
                match etag {
                    Some(tag) => r.header("If-Match", tag),
                    None => r,
                }
            })?;
        match answer.status() {
            // Changed since, or gone: Drive says 412 to both.
            StatusCode::PRECONDITION_FAILED | StatusCode::NOT_FOUND => {
                self.look_again(id)?;
                Ok(false)
            }
            s if s.is_success() => {
                self.wrote(answer, data)?;
                Ok(true)
            }
            _ => Err(self.refused(answer)),
        }
    }

    /// Asks Drive about file `id` now: changed (its new ETag, and what was
    /// kept of it dropped), or gone.
    fn look_again(&self, id: &str) -> io::Result<()> {
        let answer = self.authorized(Method::GET, &format!("/drive/v2/files/{id}"), |r| {
            r.query(&[("fields", FILE_FIELDS)])
        })?;
        let mut found = None;
        if answer.status().is_success() {
            let file: FileV2 = self.json(answer)?;
            if !file.labels.trashed {
                found = Some(file.item());
            }
        } else if answer.status() != StatusCode::NOT_FOUND {
            return Err(self.refused(answer));
        }
        let mut state = self.state()?;
        state.kept.remove(id);
        state.seen.remove(id);
        match found {
            Some((id, item)) => {
                state.files.insert(id, item);
            }
            None => {
                state.files.remove(id);
            }
        }
        Ok(())
    }
}

/// Drive asks to be asked again later.
fn busy(answer: &Response) -> bool {
    let s = answer.status();
    s == StatusCode::TOO_MANY_REQUESTS || s.is_server_error()
}

impl Backend for Drive {
    fn parallel(&self) -> usize {
        crate::AT_ONCE
    }

    /// The changes feed from where it was left: whether a file came, went or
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
                if state.page.is_none() {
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
        Ok(shown_names(&self.state()?.files)
            .into_keys()
            .filter_map(|name| name.strip_prefix(&prefix).map(str::to_string))
            .filter(|name| !name.contains('/'))
            .collect())
    }

    fn read(&self, name: &str) -> io::Result<Option<Vec<u8>>> {
        self.pull(false)?;
        let Some((id, _)) = self.file_of(name)? else {
            return Ok(None);
        };
        let Some(etag) = self.listed_etag(&id)? else {
            return Ok(None);
        };
        {
            let mut state = self.state()?;
            if let Some((had, bytes)) = state.kept.get(&id).cloned()
                && had == etag
            {
                state.seen.insert(id, etag);
                return Ok(Some(bytes));
            }
        }
        let answer = self.authorized(Method::GET, &format!("/drive/v3/files/{id}"), |r| {
            r.query(&[("alt", "media")])
        })?;
        match answer.status() {
            StatusCode::NOT_FOUND => {
                let mut state = self.state()?;
                state.files.remove(&id);
                state.kept.remove(&id);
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
        if let Some((id, _)) = self.file_of(name)?
            && self.update(&id, None, data)?
        {
            return Ok(());
        }
        self.create(name, data)
    }

    fn remove(&self, name: &str) -> io::Result<()> {
        self.pull(false)?;
        let Some((id, _)) = self.file_of(name)? else {
            return Ok(());
        };
        let answer = self.authorized(Method::DELETE, &format!("/drive/v3/files/{id}"), |r| r)?;
        if !answer.status().is_success() && answer.status() != StatusCode::NOT_FOUND {
            return Err(self.refused(answer));
        }
        let mut state = self.state()?;
        state.files.remove(&id);
        state.kept.remove(&id);
        state.seen.remove(&id);
        Ok(())
    }

    fn replace(&self, name: &str, data: &[u8]) -> io::Result<bool> {
        self.pull(false)?;
        match self.file_of(name)? {
            Some((id, etag)) => self.update(&id, Some(&etag), data),
            None => {
                self.create(name, data)?;
                Ok(true)
            }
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
