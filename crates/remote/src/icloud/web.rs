//! iCloud through CloudKit Web Services, where no system reaches it
//! (Linux, Windows, Android): the same zone and records as the apps on
//! Apple devices, over HTTPS (docs/design/sync.md, iCloud › Through the
//! web).
//!
//! **Signing in** is Apple's page in a browser ([`sign_in_address`]),
//! which comes back to the app's own scheme ([`SCHEME`]) with a web auth
//! token ([`token_from_callback`]). Every answer carries the next token,
//! kept in a [`Token`] for the place's device secret; the ones before keep
//! working (measured), so one lost on the way signs nothing out.
//!
//! **One write at a time.** CloudKit refuses two writes to a zone at once
//! (`TRY_AGAIN_LATER`, measured), so writes wait for each other here, and
//! one refused that way is tried again after a wait. Reads go together.

use std::io;
use std::sync::atomic::{AtomicBool, Ordering};
use std::sync::{Mutex, mpsc};
use std::time::Duration;

use base64::Engine as _;
use base64::engine::general_purpose::STANDARD as BASE64;
use reqwest::{Client, Method, Response, StatusCode};
use serde_json::{Value, json};

use super::{Changes, CloudStore, Expect, File, Save, Saved, Version};
use crate::server::{client, query_decoded, query_encoded, runtime};
use crate::{Token, poisoned, short};

/// The app's container, as on Apple devices.
const CONTAINER: &str = "iCloud.com.hivepaas.shellwing";
const ZONE: &str = "shellwing";
const RECORD_TYPE: &str = "File";
/// A record holds about 1 MB in all: past this, the file is an asset, as on
/// Apple devices (`crates/cloudkit`).
const INLINE_LIMIT: usize = 700_000;

/// Where Apple's sign-in page sends the browser back to: the app's own
/// scheme, which the API tokens' callback is set to. Android's intent
/// filter and the desktop's registration answer it.
pub const SCHEME: &str = "cloudkit-icloud.com.hivepaas.shellwing";

/// The API token of the container's Development environment: no secret,
/// as web pages carry theirs (docs/design/sync.md).
const DEVELOPMENT_API_TOKEN: &str =
    "b4e6ff79687510f0458d7dcfa4d1619984f35b82c820f118ff12eb885d7b4005";
/// Production's, for release builds: *shellwing (web services)* in the
/// CloudKit Console, its callback on [`SCHEME`]. `None` would stop release
/// builds offering iCloud through the web.
const PRODUCTION_API_TOKEN: Option<&str> =
    Some("56d96dd48dad2d7350e653b907d5e2e0700f3a7086b8b5f29ee64bda070522d0");

/// How long a write refused for another write waits before it is tried
/// again; then the round ends.
#[cfg(not(test))]
const BUSY_WAITS: [Duration; 3] = [
    Duration::from_secs(1),
    Duration::from_secs(2),
    Duration::from_secs(4),
];
#[cfg(test)]
const BUSY_WAITS: [Duration; 3] = [Duration::from_millis(5); 3];

/// Where requests go: CloudKit, or a fake in the tests.
#[derive(Clone, Debug)]
pub(crate) struct Endpoints {
    /// The container in an environment, without the database:
    /// `https://api.apple-cloudkit.com/database/1/<container>/<environment>`.
    pub(crate) api: String,
    pub(crate) api_token: String,
}

impl Endpoints {
    /// Debug builds: Development; release ones: Production, where the
    /// Apple devices sync.
    fn apple() -> Option<Endpoints> {
        let (environment, api_token) = if cfg!(debug_assertions) {
            ("development", DEVELOPMENT_API_TOKEN)
        } else {
            ("production", PRODUCTION_API_TOKEN?)
        };
        Some(Endpoints {
            api: format!("https://api.apple-cloudkit.com/database/1/{CONTAINER}/{environment}"),
            api_token: api_token.to_string(),
        })
    }
}

/// Whether this build reaches iCloud through the web.
pub fn offered() -> bool {
    Endpoints::apple().is_some()
}

fn not_offered() -> io::Error {
    io::Error::new(
        io::ErrorKind::Unsupported,
        "this build of shellwing does not reach iCloud through the web",
    )
}

/// Signed out: Apple ended the sign-in, or there was none.
fn signed_out() -> io::Error {
    io::Error::new(
        io::ErrorKind::PermissionDenied,
        "signed out of iCloud: sign in again in Settings › Sync",
    )
}

/// Where to send the browser to sign in: Apple's page, which comes back to
/// [`SCHEME`] with the token.
pub fn sign_in_address() -> io::Result<String> {
    let endpoints = Endpoints::apple().ok_or_else(not_offered)?;
    sign_in_address_at(&endpoints)
}

pub(crate) fn sign_in_address_at(endpoints: &Endpoints) -> io::Result<String> {
    let store = WebStore::with(endpoints.clone(), Token::new(""))?;
    let (status, body) = store.call(Method::GET, "public", "users/caller", None)?;
    match body["redirectURL"].as_str() {
        Some(url) if url.starts_with("https://") => Ok(url.to_string()),
        _ => Err(io::Error::other(format!(
            "iCloud gave no page to sign in at ({})",
            status.as_u16()
        ))),
    }
}

/// The web auth token in the address the browser came back to (the app's
/// scheme, or a pasted one); None: there is none.
pub fn token_from_callback(address: &str) -> Option<String> {
    let query = address.split_once('?')?.1;
    let query = query.split('#').next().unwrap_or(query);
    query.split('&').find_map(|pair| {
        let (key, value) = pair.split_once('=')?;
        // A literal `+` is the token's own (base64): it has no spaces.
        (key == "ckWebAuthToken")
            .then(|| query_decoded(&value.replace('+', "%2B")))
            .filter(|t| !t.is_empty())
    })
}

/// Whether `arg`, what this app was started with, is the address the
/// sign-in came back to through [`SCHEME`].
pub fn is_callback(arg: &str) -> bool {
    arg.strip_prefix(SCHEME)
        .is_some_and(|rest| rest.starts_with(':'))
}

/// Where the token goes when it comes back: the sign-in waiting, if any.
static WAITING: Mutex<Option<mpsc::Sender<String>>> = Mutex::new(None);

/// Gives the sign-in under way what came back: the address the browser was
/// sent to (through [`SCHEME`], or pasted), or the token alone, pasted.
/// False: no sign-in waits, or there is no token in it.
pub fn deliver(text: &str) -> bool {
    let text = text.trim();
    let token = if text.contains('?') {
        token_from_callback(text)
    } else if text.is_empty() || text.contains(char::is_whitespace) || text.contains(':') {
        None
    } else {
        Some(text.to_string())
    };
    let Some(token) = token else {
        return false;
    };
    WAITING
        .lock()
        .ok()
        .and_then(|w| w.as_ref().map(|to| to.send(token).is_ok()))
        .unwrap_or(false)
}

/// A sign-in under way: open [`SignIn::browser_url`] in the browser, and
/// [`deliver`] what comes back. A newer one replaces it.
pub struct SignIn {
    endpoints: Endpoints,
    browser_url: String,
    answers: mpsc::Receiver<String>,
}

impl SignIn {
    /// Asks iCloud where to sign in. Reaches iCloud: not for the UI thread.
    pub fn begin() -> io::Result<SignIn> {
        SignIn::begin_with(Endpoints::apple().ok_or_else(not_offered)?)
    }

    pub(crate) fn begin_with(endpoints: Endpoints) -> io::Result<SignIn> {
        let browser_url = sign_in_address_at(&endpoints)?;
        let (to, answers) = mpsc::channel();
        *WAITING.lock().map_err(poisoned)? = Some(to);
        Ok(SignIn {
            endpoints,
            browser_url,
            answers,
        })
    }

    pub fn browser_url(&self) -> &str {
        &self.browser_url
    }

    /// Waits for the token, and asks whose iCloud it is. Gives the token,
    /// the place's secret, and the account's id. Blocks: not for the UI
    /// thread.
    pub fn wait(self, cancel: &AtomicBool) -> io::Result<(String, String)> {
        let given = loop {
            if cancel.load(Ordering::Relaxed) {
                return Err(io::Error::from(io::ErrorKind::Interrupted));
            }
            match self.answers.recv_timeout(Duration::from_millis(100)) {
                Ok(token) => break token,
                Err(mpsc::RecvTimeoutError::Timeout) => {}
                // Another sign-in took its place.
                Err(mpsc::RecvTimeoutError::Disconnected) => {
                    return Err(io::Error::from(io::ErrorKind::Interrupted));
                }
            }
        };
        let token = Token::new(&given);
        let store = WebStore::with(self.endpoints.clone(), token.clone())?;
        let account = store.account().map_err(|e| {
            if e.kind() == io::ErrorKind::PermissionDenied {
                io::Error::new(
                    io::ErrorKind::PermissionDenied,
                    "iCloud did not take that sign-in: sign in again",
                )
            } else {
                e
            }
        })?;
        Ok((token.current(), account))
    }
}

/// The person's private database through CloudKit Web Services.
pub struct WebStore {
    endpoints: Endpoints,
    token: Token,
    runtime: tokio::runtime::Runtime,
    http: Client,
    /// One write at a time: CloudKit refuses a second to the zone.
    writing: Mutex<()>,
}

/// A request that got no answer, said without its address, which carries
/// the sign-in's token, and with why (the name not found, the connection
/// refused): reqwest's own words stop at "error sending request".
fn failed(e: reqwest::Error) -> io::Error {
    let e = e.without_url();
    let mut said = format!("iCloud: {e}");
    let mut cause = std::error::Error::source(&e);
    while let Some(c) = cause {
        said.push_str(&format!(": {c}"));
        cause = c.source();
    }
    io::Error::other(short(&said))
}

impl WebStore {
    /// With the web auth token `token` holds, which each answer renews.
    /// Making it does not reach iCloud yet.
    pub fn open(token: Token) -> io::Result<WebStore> {
        WebStore::with(Endpoints::apple().ok_or_else(not_offered)?, token)
    }

    pub(crate) fn with(endpoints: Endpoints, token: Token) -> io::Result<WebStore> {
        let runtime = runtime()?;
        let http = client(&runtime)?;
        Ok(WebStore {
            endpoints,
            token,
            runtime,
            http,
            writing: Mutex::new(()),
        })
    }

    fn send(&self, request: reqwest::RequestBuilder) -> io::Result<Response> {
        self.runtime
            .block_on(async move { request.send().await })
            .map_err(failed)
    }

    fn bytes(&self, answer: Response) -> io::Result<Vec<u8>> {
        self.runtime
            .block_on(async move { answer.bytes().await })
            .map(|b| b.to_vec())
            .map_err(failed)
    }

    /// A request to `database`/`path` with the token; the token the answer
    /// carries is kept. Gives the status and the answer's JSON, whatever
    /// the status but 421 (signed out).
    fn call(
        &self,
        method: Method,
        database: &str,
        path: &str,
        body: Option<&Value>,
    ) -> io::Result<(StatusCode, Value)> {
        let url = format!(
            "{}/{database}/{path}?ckAPIToken={}&ckWebAuthToken={}",
            self.endpoints.api,
            query_encoded(&self.endpoints.api_token),
            query_encoded(&self.token.current()),
        );
        let mut request = self.http.request(method, url);
        if let Some(body) = body {
            request = request.json(body);
        }
        let answer = self.send(request)?;
        if let Some(next) = answer
            .headers()
            .get("x-apple-cloudkit-web-auth-token")
            .and_then(|v| v.to_str().ok())
            .filter(|v| !v.is_empty())
        {
            self.token.set(next);
        }
        let status = answer.status();
        let raw = self.bytes(answer)?;
        let body: Value = serde_json::from_slice(&raw).unwrap_or(Value::Null);
        // Asked to sign in: an address for the sign-in is all it gives.
        if status.as_u16() == 421 && !self.token.current().is_empty() {
            return Err(signed_out());
        }
        Ok((status, body))
    }

    /// A write, one at a time; one refused for another write at once is
    /// tried again after a wait, a few times.
    fn write(&self, path: &str, body: &Value) -> io::Result<Value> {
        let _one = self.writing.lock().map_err(poisoned)?;
        let mut waits = BUSY_WAITS.iter();
        loop {
            let (status, answer) = self.call(Method::POST, "private", path, Some(body))?;
            // No zone yet: the caller makes it.
            if status.is_success() || zone_missing(&answer) {
                return Ok(answer);
            }
            if !busy(status, &answer) {
                return Err(refused(status, &answer));
            }
            match waits.next() {
                Some(wait) => std::thread::sleep(*wait),
                None => return Err(refused(status, &answer)),
            }
        }
    }

    fn make_zone(&self) -> io::Result<()> {
        let answer = self.write(
            "zones/modify",
            &json!({"operations": [{"operationType": "create", "zone": {"zoneID": {"zoneName": ZONE}}}]}),
        )?;
        match answer["zones"][0]["serverErrorCode"].as_str() {
            None => Ok(()),
            Some(code) => Err(io::Error::other(format!(
                "iCloud refused making its zone: {code}"
            ))),
        }
    }

    /// The fields of a record holding `data`: the bytes, or an asset past
    /// [`INLINE_LIMIT`], uploaded first.
    fn fields(&self, name: &str, data: &[u8]) -> io::Result<Value> {
        if data.len() <= INLINE_LIMIT {
            return Ok(json!({"data": {"value": BASE64.encode(data)}}));
        }
        let answer = self.write(
            "assets/upload",
            &json!({"zoneID": {"zoneName": ZONE}, "tokens": [
                {"recordName": name, "recordType": RECORD_TYPE, "fieldName": "asset"}
            ]}),
        )?;
        let url = answer["tokens"][0]["url"]
            .as_str()
            .filter(|u| u.starts_with("https://") || cfg!(test))
            .ok_or_else(|| io::Error::other("iCloud gave nowhere to upload to"))?
            .to_string();
        // To Apple's content servers: no token goes there.
        let up = self.send(
            self.http
                .post(url)
                .header("Content-Type", "application/octet-stream")
                .body(data.to_vec()),
        )?;
        let status = up.status();
        let raw = self.bytes(up)?;
        if !status.is_success() {
            return Err(io::Error::other(format!(
                "iCloud answered {} to an upload",
                status.as_u16()
            )));
        }
        let receipt: Value = serde_json::from_slice(&raw)
            .map_err(|_| io::Error::other("iCloud's answer to an upload is not JSON"))?;
        Ok(json!({"asset": {"value": receipt["singleFile"]}}))
    }

    /// A record of the feed as a file: its bytes, or its asset's,
    /// downloaded. None: not one of ours.
    fn file(&self, record: &Value) -> io::Result<Option<File>> {
        if record["recordType"].as_str() != Some(RECORD_TYPE) {
            return Ok(None);
        }
        let (Some(name), Some(tag)) = (
            record["recordName"].as_str(),
            record["recordChangeTag"].as_str(),
        ) else {
            return Ok(None);
        };
        let fields = &record["fields"];
        let data = if let Some(b64) = fields["data"]["value"].as_str() {
            BASE64
                .decode(b64)
                .map_err(|_| io::Error::other(format!("iCloud's {name} is not base64")))?
        } else if let Some(url) = fields["asset"]["value"]["downloadURL"].as_str() {
            let file = name.rsplit('/').next().unwrap_or(name);
            let answer = self.send(self.http.get(url.replace("${f}", file)))?;
            if !answer.status().is_success() {
                return Err(io::Error::other(format!(
                    "iCloud answered {} to reading {name}",
                    answer.status().as_u16()
                )));
            }
            self.bytes(answer)?
        } else {
            Vec::new()
        };
        Ok(Some(File {
            name: name.to_string(),
            version: version(tag),
            data,
        }))
    }
}

/// A version through the web: the change tag alone. The system fields are
/// the Apple devices' own.
fn version(tag: &str) -> Version {
    Version {
        tag: tag.to_string(),
        fields: Vec::new(),
    }
}

/// CloudKit asks to be asked again later: another write to the zone at
/// once, or too many.
fn busy(status: StatusCode, answer: &Value) -> bool {
    matches!(
        answer["serverErrorCode"].as_str(),
        Some("TRY_AGAIN_LATER" | "THROTTLED")
    ) || status == StatusCode::SERVICE_UNAVAILABLE
        || status == StatusCode::TOO_MANY_REQUESTS
}

/// Why an answer is not a success, in words.
fn refused(status: StatusCode, answer: &Value) -> io::Error {
    let code = answer["serverErrorCode"].as_str().unwrap_or_default();
    match code {
        "AUTHENTICATION_REQUIRED" | "AUTHENTICATION_FAILED" => signed_out(),
        "QUOTA_EXCEEDED" => io::Error::other("the iCloud storage is full"),
        _ if busy(status, answer) => {
            // Told apart: the sync worker lets the place be for a while.
            io::Error::new(
                io::ErrorKind::ResourceBusy,
                "iCloud is busy: trying again at the next sync",
            )
        }
        "" => io::Error::other(format!("iCloud answered {}", status.as_u16())),
        code => io::Error::other(format!("iCloud answered {}: {code}", status.as_u16())),
    }
}

/// A record's own error in a batch answer.
fn record_error(answer: &Value) -> Option<&str> {
    answer["records"][0]["serverErrorCode"].as_str()
}

/// The zone is not there: for the request, or for one of its records.
fn zone_missing(answer: &Value) -> bool {
    answer["serverErrorCode"].as_str() == Some("ZONE_NOT_FOUND")
        || answer["records"].as_array().is_some_and(|r| {
            r.iter()
                .any(|r| r["serverErrorCode"].as_str() == Some("ZONE_NOT_FOUND"))
        })
}

impl CloudStore for WebStore {
    fn account(&self) -> io::Result<String> {
        let (status, answer) = self.call(Method::GET, "public", "users/caller", None)?;
        if status.as_u16() == 421 {
            return Err(signed_out());
        }
        match answer["userRecordName"].as_str() {
            Some(id) if status.is_success() && !id.is_empty() => Ok(id.to_string()),
            _ => Err(refused(status, &answer)),
        }
    }

    fn changes(&self, token: Option<&[u8]>) -> io::Result<Option<Changes>> {
        let since = token
            .filter(|t| !t.is_empty())
            .and_then(|t| std::str::from_utf8(t).ok());
        let mut body = json!({"zoneID": {"zoneName": ZONE}});
        if let Some(t) = since {
            body["syncToken"] = json!(t);
        }
        let (status, answer) =
            self.call(Method::POST, "private", "records/changes", Some(&body))?;
        if !status.is_success() {
            return match answer["serverErrorCode"].as_str() {
                // No zone yet: nothing there. One that went (iCloud's data
                // reset) is asked about from nothing.
                Some("ZONE_NOT_FOUND") if since.is_none() => Ok(Some(Changes::default())),
                Some("ZONE_NOT_FOUND") => Ok(None),
                // A token CloudKit no longer takes: everything again.
                Some("BAD_REQUEST") if since.is_some() => Ok(None),
                _ => Err(refused(status, &answer)),
            };
        }
        let mut changes = Changes {
            token: answer["syncToken"]
                .as_str()
                .unwrap_or_default()
                .as_bytes()
                .to_vec(),
            more: answer["moreComing"].as_bool().unwrap_or(false),
            ..Changes::default()
        };
        for record in answer["records"].as_array().into_iter().flatten() {
            if record["deleted"].as_bool() == Some(true) {
                if let Some(name) = record["recordName"].as_str() {
                    changes.deleted.push(name.to_string());
                }
            } else if let Some(file) = self.file(record)? {
                changes.changed.push(file);
            }
        }
        Ok(Some(changes))
    }

    fn save(&self, name: &str, data: &[u8], expect: &Expect) -> io::Result<Saved> {
        let one = Save {
            name: name.to_string(),
            data: data.to_vec(),
            expect: expect.clone(),
        };
        self.save_all(std::slice::from_ref(&one))?
            .pop()
            .ok_or_else(|| io::Error::other("iCloud answered for no record"))
    }

    /// One `records/modify` for them all: each operation answered apart.
    fn save_all(&self, files: &[Save]) -> io::Result<Vec<Saved>> {
        let mut operations = Vec::with_capacity(files.len());
        for f in files {
            // Every field given: one the record had and this one has not
            // (its bytes, its asset) goes, as on Apple devices.
            let mut record = json!({
                "recordName": f.name,
                "recordType": RECORD_TYPE,
                "fields": self.fields(&f.name, &f.data)?,
            });
            let operation = match &f.expect {
                Expect::Any => "forceReplace",
                Expect::Absent => "create",
                Expect::Version(v) => {
                    record["recordChangeTag"] = json!(v.tag);
                    "replace"
                }
            };
            operations.push(json!({"operationType": operation, "record": record}));
        }
        let body = json!({"zoneID": {"zoneName": ZONE}, "operations": operations});
        let mut answer = self.write("records/modify", &body)?;
        if zone_missing(&answer) {
            self.make_zone()?;
            answer = self.write("records/modify", &body)?;
        }
        let records = answer["records"]
            .as_array()
            .filter(|r| r.len() == files.len())
            .ok_or_else(|| io::Error::other("iCloud answered for other records than were saved"))?;
        files
            .iter()
            .zip(records)
            .map(|(f, saved)| match saved["serverErrorCode"].as_str() {
                None => match saved["recordChangeTag"].as_str() {
                    Some(tag) => Ok(Saved::Done(version(tag))),
                    None => Err(io::Error::other("iCloud saved without a change tag")),
                },
                // Another device's save, or a record that is there already.
                Some("CONFLICT") if !matches!(f.expect, Expect::Any) => Ok(Saved::Changed),
                Some(_) => Err(refused(StatusCode::OK, saved)),
            })
            .collect()
    }

    fn delete(&self, name: &str) -> io::Result<()> {
        let answer = self.write(
            "records/modify",
            &json!({
                "zoneID": {"zoneName": ZONE},
                "operations": [{"operationType": "forceDelete", "record": {"recordName": name}}],
            }),
        );
        match answer {
            Ok(a) if zone_missing(&a) => Ok(()),
            Ok(a) => match record_error(&a) {
                None | Some("NOT_FOUND") => Ok(()),
                Some(_) => Err(refused(StatusCode::OK, &a["records"][0])),
            },
            Err(e) => Err(e),
        }
    }
}

#[cfg(test)]
mod tests;
