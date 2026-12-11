//! What a license key says, and what each plan gives (docs/design/license.md).
//!
//! A key is what the portal issues for every app that takes one (its
//! `pkg/licensesig`): an envelope ([`shellwing_signed`]) whose payload says the
//! plan, who it is issued to and when it ends, signed under shellwing's own
//! context, so that a key of another product never passes as shellwing's. It
//! is checked here with no server. The one thing ever sent about it is the key
//! itself, to ask the portal for a newer one ([`refresh_blocking`]).
//!
//! shellwing is free to use. Plus syncs through Google Drive, OneDrive, iCloud
//! and Dropbox, and gives AI and session logs without limits; Pro and Business
//! add shellwing cloud. A limit stops what is started, never what runs, and no
//! plan turns a policy or a security feature on or off: a bill unpaid must not
//! be a security incident. The code is free software, so this asks people to
//! pay rather than stopping them: anyone can build it without the check.

use std::time::Duration;

use base64::Engine as _;
use base64::engine::general_purpose::STANDARD_NO_PAD;
use chrono::{DateTime, Utc};
use serde::Deserialize;
use shellwing_i18n::tr;
use shellwing_signed::PublicKeys;

/// The signing context of shellwing's keys.
pub const CONTEXT: &str = "shellwing-license-v1";

/// How many hosts can be given to AI with no paid plan. *Local terminal*
/// counts as one.
pub const FREE_AI_HOSTS: usize = 2;

/// Where the portal is, which issues keys and answers a refresh.
pub const PORTAL: &str = "https://portal.hivepaas.com";

/// The most text taken as a key, as the portal bounds it.
const MOST_KEY_TEXT: usize = 32 << 10;

/// Longest a key's grace may be, as the portal bounds it.
const MOST_GRACE_DAYS: i64 = 365;

/// The keys a release trusts: those every product of the portal signs with,
/// each under a context of its own. Copies of its
/// `pkg/licensesig/prodkeys/shared`, byte for byte.
const RELEASE: &[(&str, &str)] = &[
    (
        "lic-2026-ed",
        include_str!("../keys/license/prod/lic-2026-ed.pub.pem"),
    ),
    (
        "lic-2026-ml",
        include_str!("../keys/license/prod/lic-2026-ml.pub.pem"),
    ),
];

/// The portal's development keys, whose private halves are public, so a
/// release never trusts them.
const DEVELOPMENT: &[(&str, &str)] = &[
    ("dev-ed", include_str!("../keys/license/dev/dev-ed.pub.pem")),
    ("dev-ml", include_str!("../keys/license/dev/dev-ml.pub.pem")),
];

fn trusted() -> Option<PublicKeys> {
    let keys = if cfg!(debug_assertions) {
        DEVELOPMENT
    } else {
        RELEASE
    };
    shellwing_signed::parse_keys(keys).ok()
}

/// What a license is for.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum Plan {
    Free,
    Plus,
    Pro,
    Business,
}

impl Plan {
    /// Its name, which is the same in every language.
    pub fn name(self) -> &'static str {
        match self {
            Plan::Free => "Free",
            Plan::Plus => "Plus",
            Plan::Pro => "Pro",
            Plan::Business => "Business",
        }
    }

    /// The portal's ID of it, which a key carries; none for Free.
    pub fn id(self) -> Option<&'static str> {
        match self {
            Plan::Free => None,
            Plan::Plus => Some("shellwing-plus"),
            Plan::Pro => Some("shellwing-pro"),
            Plan::Business => Some("shellwing-business"),
        }
    }

    fn of_id(id: &str) -> Option<Plan> {
        [Plan::Plus, Plan::Pro, Plan::Business]
            .into_iter()
            .find(|plan| plan.id() == Some(id))
    }

    /// Whether the vault syncs through Google Drive, OneDrive, iCloud or
    /// Dropbox, signed in to from the app. A folder their own apps keep in
    /// step is a folder, and free.
    pub fn syncs_through_services(self) -> bool {
        self != Plan::Free
    }

    /// Whether the vault syncs through shellwing cloud.
    pub fn syncs_through_cloud(self) -> bool {
        self >= Plan::Pro
    }

    /// How many hosts can be given to AI; `None` is no limit.
    pub fn ai_hosts(self) -> Option<usize> {
        (self == Plan::Free).then_some(FREE_AI_HOSTS)
    }

    /// Whether one more host can be given to AI beside `given` of them.
    pub fn may_give_ai_host(self, given: usize) -> bool {
        self.ai_hosts().is_none_or(|most| given < most)
    }

    /// Whether a session can be logged: *Start Logging*, `[log] always`. The AI
    /// activity log is not one, and is on every plan.
    pub fn has_session_logs(self) -> bool {
        self != Plan::Free
    }
}

/// A key that verified.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct License {
    /// The license every key of it names: a newer key of the same license
    /// replaces it.
    pub id: String,
    /// When this key of it was issued.
    pub issued: DateTime<Utc>,
    /// What it is for, past its end or not.
    pub bought: Plan,
    /// Who it was issued to: a name, or else an email.
    pub holder: String,
    /// How many people it is for, if it says (Business).
    pub seats: Option<u64>,
    pub trial: bool,
    /// When it ends: the end of the period paid, or of the trial.
    pub expires: DateTime<Utc>,
    pub grace_days: i64,
}

/// Where a license stands at a time.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Standing {
    Current,
    /// Past its end, working for this many whole days more.
    InGrace(i64),
    Over,
}

impl License {
    pub fn standing(&self, now: DateTime<Utc>) -> Standing {
        if now <= self.expires {
            return Standing::Current;
        }
        let until = self.expires + chrono::Duration::days(self.grace_days);
        if now <= until {
            Standing::InGrace((until - now).num_days())
        } else {
            Standing::Over
        }
    }

    /// What it gives at `now`: what was bought, through its end and its
    /// grace; then Free.
    pub fn plan(&self, now: DateTime<Utc>) -> Plan {
        if self.standing(now) == Standing::Over {
            Plan::Free
        } else {
            self.bought
        }
    }

    /// Whether it is a newer key of `held`'s license, as the portal issues for
    /// a renewal, a change of plan or of seats.
    pub fn replaces(&self, held: &License) -> bool {
        self.id == held.id && self.issued > held.issued
    }
}

/// The vault's name for the key, kept as the device's own secret: it never
/// syncs, and each device takes it once.
pub const VAULT_KEY: &str = "license-key";

/// A day as this device's clock writes it.
fn day(t: DateTime<Utc>) -> String {
    t.with_timezone(&chrono::Local)
        .format("%Y-%m-%d")
        .to_string()
}

/// What a plan gives, in a line: Settings › License, on the desktop and the
/// phone.
pub fn gives(plan: Plan) -> String {
    match plan {
        Plan::Free => tr!(
            "Sync through a folder, WebDAV, S3, Git or a shellwing server; up to {count} hosts given to AI.",
            count = FREE_AI_HOSTS.to_string()
        ),
        Plan::Plus => tr!(
            "Sync through Google Drive, OneDrive, iCloud and Dropbox too, and AI and session logs without limits."
        ),
        Plan::Pro => tr!("Plus, with shellwing cloud."),
        Plan::Business => tr!("Pro for an organization, by the person."),
    }
}

impl License {
    /// Where the key stands at `now`, in words: until when, or since when
    /// it ended.
    pub fn standing_said(&self, now: DateTime<Utc>) -> String {
        let grace_end = self.expires + chrono::Duration::days(self.grace_days);
        match self.standing(now) {
            Standing::Current if self.trial => {
                tr!("Trial, until {day}", day = day(self.expires))
            }
            Standing::Current => tr!("Until {day}", day = day(self.expires)),
            Standing::InGrace(_) => tr!(
                "Ended {day}: it keeps working until {until}.",
                day = day(self.expires),
                until = day(grace_end)
            ),
            Standing::Over => tr!(
                "Ended {day}: Free since {since}.",
                day = day(self.expires),
                since = day(grace_end)
            ),
        }
    }
}

#[derive(Deserialize)]
struct Payload {
    version: i64,
    #[serde(rename = "licenseId")]
    license_id: String,
    #[serde(default)]
    customer: Customer,
    plan: String,
    #[serde(default)]
    limits: std::collections::BTreeMap<String, u64>,
    #[serde(default)]
    installations: Vec<String>,
    #[serde(rename = "issuedAt")]
    issued_at: String,
    #[serde(rename = "expiresAt")]
    expires_at: String,
    #[serde(rename = "graceDays")]
    grace_days: i64,
    #[serde(default)]
    trial: bool,
}

#[derive(Default, Deserialize)]
struct Customer {
    #[serde(default)]
    name: String,
    #[serde(default)]
    email: String,
}

/// A key's envelope, as it is issued (base64) or as JSON, without the
/// whitespace an email may have wrapped it in.
fn envelope_of(text: &str) -> Option<Vec<u8>> {
    let text: String = text.chars().filter(|c| !c.is_whitespace()).collect();
    if text.is_empty() || text.len() > MOST_KEY_TEXT {
        return None;
    }
    if text.starts_with('{') {
        return Some(text.into_bytes());
    }
    STANDARD_NO_PAD.decode(text.trim_end_matches('=')).ok()
}

fn time_of(text: &str) -> Option<DateTime<Utc>> {
    DateTime::parse_from_rfc3339(text)
        .ok()
        .map(|t| t.with_timezone(&Utc))
}

fn license_of(data: &[u8]) -> Option<License> {
    let payload: Payload = serde_json::from_slice(data).ok()?;
    let bought = Plan::of_id(&payload.plan)?;
    let issued = time_of(&payload.issued_at)?;
    let expires = time_of(&payload.expires_at)?;
    // The account's: a key naming installations is another product's.
    if payload.version != 1
        || payload.license_id.is_empty()
        || !payload.installations.is_empty()
        || expires <= issued
        || !(0..=MOST_GRACE_DAYS).contains(&payload.grace_days)
    {
        return None;
    }
    let holder = if payload.customer.name.is_empty() {
        payload.customer.email
    } else {
        payload.customer.name
    };
    Some(License {
        id: payload.license_id,
        issued,
        bought,
        holder,
        seats: payload.limits.get("seats").copied(),
        trial: payload.trial,
        expires,
        grace_days: payload.grace_days,
    })
}

fn read_with(text: &str, keys: Option<&PublicKeys>) -> Option<License> {
    let envelope = envelope_of(text)?;
    let data = shellwing_signed::open(keys?, &envelope, CONTEXT).ok()?;
    license_of(&data)
}

/// What `text` says, if it is a shellwing license key that this build trusts.
/// It says nothing of why not, as the text may hold a customer's email.
pub fn read(text: &str) -> Result<License, String> {
    read_with(text, trusted().as_ref())
        .ok_or_else(|| tr!("This is not a valid shellwing license key."))
}

/// `held`, or the key in `refreshed` where it is a newer key of the same
/// license: what the portal answered last.
pub fn newest(held: License, refreshed: Option<&str>) -> License {
    match refreshed.and_then(|text| read(text).ok()) {
        Some(newer) if newer.replaces(&held) => newer,
        _ => held,
    }
}

/// Where the portal is: [`PORTAL`], or `SHELLWING_PORTAL` in a debug build,
/// to try a portal signing with the development keys.
pub fn portal() -> String {
    if cfg!(debug_assertions)
        && let Ok(portal) = std::env::var("SHELLWING_PORTAL")
        && !portal.trim().is_empty()
    {
        return portal.trim().to_owned();
    }
    PORTAL.to_owned()
}

/// The portal's page of shellwing's plans, which *Buy* opens: it sells
/// them, and starts the trial.
pub fn pricing_page() -> String {
    format!("{}/pricing/shellwing", portal().trim_end_matches('/'))
}

/// The portal's page of the account's subscriptions, which *Manage
/// subscription* opens.
pub fn subscriptions_page() -> String {
    format!("{}/account/subscriptions/", portal().trim_end_matches('/'))
}

/// The most of an answer read: a key is at most 32 KiB.
const MOST_ANSWER: usize = 64 << 10;
const TIMEOUT: Duration = Duration::from_secs(15);

/// What the portal answered to a refresh.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Answer {
    /// A newer key, as the portal sent it: the caller reads it, and keeps it
    /// only as [`newest`] says.
    Newer(String),
    /// The key held is the one to have.
    Current,
    /// The portal knows no such key, or no longer serves it: the key held
    /// stays, to its end.
    Unknown,
}

#[derive(Deserialize)]
struct AnswerEnvelope {
    data: AnswerData,
}

#[derive(Deserialize)]
struct AnswerData {
    result: String,
    #[serde(default)]
    key: Option<String>,
}

/// What `body`, the portal's answer with `status`, says (the portal's
/// `docs/licensing.md`, The refresh contract).
fn answer_of(status: u16, body: &[u8]) -> Result<Answer, String> {
    match status {
        200 => {}
        404 | 410 | 412 => return Ok(Answer::Unknown),
        429 => return Err("the portal asks to wait".into()),
        other => return Err(format!("the portal answered {other}")),
    }
    let envelope: AnswerEnvelope = serde_json::from_slice(body)
        .map_err(|_| "the portal's answer cannot be read".to_owned())?;
    match (envelope.data.result.as_str(), envelope.data.key) {
        ("newer", Some(key)) if !key.trim().is_empty() => Ok(Answer::Newer(key)),
        ("current", _) => Ok(Answer::Current),
        _ => Ok(Answer::Unknown),
    }
}

/// Asks `portal` for a newer key than `key`, and waits for the answer: once a
/// day, and when *Refresh* is clicked, unless Settings › License turned it
/// off. The key is all the request carries.
pub fn refresh_blocking(portal: &str, key: &str) -> Result<Answer, String> {
    let url = format!("{}/api/licenses/refresh", portal.trim_end_matches('/'));
    let body = serde_json::json!({ "key": key.trim() }).to_string();
    let (status, bytes) = post_blocking(url, body)?;
    answer_of(status, &bytes)
}

/// Gives `portal` the App Store subscription the person holds, as the App
/// Store signed it (StoreKit 2's signed transaction), for the person's other
/// devices (docs/design/app-store.md): the page to open in the browser, where
/// they sign in to the portal and link it to their account. The transaction is
/// all the request carries: no name, email or Apple Account.
pub fn link_app_store_blocking(portal: &str, signed_transaction: &str) -> Result<String, String> {
    let base = portal.trim_end_matches('/');
    let url = format!("{base}/api/app-store/links");
    let body = serde_json::json!({ "signedTransaction": signed_transaction.trim() }).to_string();
    let (status, bytes) = post_blocking(url, body)?;
    link_page_of(base, status, &bytes)
}

#[derive(Deserialize)]
struct LinkEnvelope {
    data: LinkData,
}

#[derive(Deserialize)]
struct LinkData {
    path: String,
}

/// The portal's refusal, as it says it: its words for the person.
#[derive(Deserialize)]
struct Refusal {
    #[serde(default)]
    detail: String,
}

/// The page the portal's answer to a link names, on the portal; or why not, in
/// the portal's words when it said them.
fn link_page_of(base: &str, status: u16, body: &[u8]) -> Result<String, String> {
    if status != 200 {
        let said = serde_json::from_slice::<Refusal>(body)
            .map(|r| r.detail)
            .unwrap_or_default();
        return Err(if said.trim().is_empty() {
            format!("the portal answered {status}")
        } else {
            said
        });
    }
    let envelope: LinkEnvelope = serde_json::from_slice(body)
        .map_err(|_| "the portal's answer cannot be read".to_owned())?;
    // A page of the portal, never another site's.
    if !envelope.data.path.starts_with('/') || envelope.data.path.starts_with("//") {
        return Err("the portal's answer cannot be read".to_owned());
    }
    Ok(format!("{base}{}", envelope.data.path))
}

/// Posts the JSON `body` to `url`, and waits for the status and the answer.
fn post_blocking(url: String, body: String) -> Result<(u16, Vec<u8>), String> {
    let work = async move {
        // reqwest, on rustls with ring. Once is enough; again is harmless.
        let _ = rustls::crypto::ring::default_provider().install_default();
        let client = reqwest::Client::builder()
            .timeout(TIMEOUT)
            .user_agent(concat!("shellwing/", env!("CARGO_PKG_VERSION")))
            .build()
            .map_err(|e| e.to_string())?;
        let res = client
            .post(url)
            .header("Content-Type", "application/json")
            .body(body)
            .send()
            .await
            .map_err(|e| e.to_string())?;
        let status = res.status().as_u16();
        if res
            .content_length()
            .is_some_and(|n| n as usize > MOST_ANSWER)
        {
            return Err("the portal's answer is too large".to_owned());
        }
        let bytes = res.bytes().await.map_err(|e| e.to_string())?;
        if bytes.len() > MOST_ANSWER {
            return Err("the portal's answer is too large".to_owned());
        }
        Ok((status, bytes.to_vec()))
    };
    tokio::runtime::Builder::new_current_thread()
        .enable_all()
        .build()
        .map_err(|e| e.to_string())?
        .block_on(work)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_link_is_a_page_of_the_portal() {
        let base = "https://portal.example";
        assert_eq!(
            link_page_of(
                base,
                200,
                br#"{"data":{"code":"c","path":"/link/app-store?code=c"}}"#
            ),
            Ok("https://portal.example/link/app-store?code=c".to_owned())
        );
        // Another site's page is never opened.
        for path in ["https://evil.example/x", "//evil.example/x", "link"] {
            let body = format!(r#"{{"data":{{"path":"{path}"}}}}"#);
            assert!(link_page_of(base, 200, body.as_bytes()).is_err(), "{path}");
        }
        // A refusal says why, in the portal's words.
        assert_eq!(
            link_page_of(
                base,
                412,
                br#"{"code":"ERR_APP_STORE_SUBSCRIPTION_ENDED","detail":"It has ended."}"#
            ),
            Err("It has ended.".to_owned())
        );
        assert_eq!(
            link_page_of(base, 503, b"down"),
            Err("the portal answered 503".to_owned())
        );
    }

    const PLUS: &str = include_str!("../testdata/license/plus.key");
    const PLUS_RENEWED: &str = include_str!("../testdata/license/plus-renewed.key");
    const TRIAL: &str = include_str!("../testdata/license/trial.key");
    const BUSINESS: &str = include_str!("../testdata/license/business.key");
    const UNKNOWN_PLAN: &str = include_str!("../testdata/license/unknown-plan.key");
    const OTHER_PRODUCT: &str = include_str!("../testdata/license/other-product.key");

    fn development() -> PublicKeys {
        shellwing_signed::parse_keys(DEVELOPMENT).expect("the development keys")
    }

    /// As a debug build reads it, whatever this build is.
    fn dev_read(text: &str) -> Option<License> {
        read_with(text, Some(&development()))
    }

    fn at(text: &str) -> DateTime<Utc> {
        time_of(text).expect("a time")
    }

    #[test]
    fn a_key_from_the_portals_code_is_read() {
        let plus = dev_read(PLUS).expect("it verifies");
        assert_eq!(plus.id, "lic-plus");
        assert_eq!(plus.bought, Plan::Plus);
        assert_eq!(plus.holder, "Example Co.");
        assert_eq!(plus.seats, None);
        assert!(!plus.trial);
        assert_eq!(plus.expires, at("2027-01-01T00:00:00Z"));
        assert_eq!(plus.grace_days, 30);

        let trial = dev_read(TRIAL).expect("it verifies");
        assert!(trial.trial);
        assert_eq!((trial.bought, trial.grace_days), (Plan::Plus, 0));

        let business = dev_read(BUSINESS).expect("it verifies");
        assert_eq!(
            (business.bought, business.seats),
            (Plan::Business, Some(25))
        );
    }

    #[test]
    fn a_key_wrapped_by_an_email_is_the_same_key() {
        let wrapped: String = PLUS
            .trim()
            .as_bytes()
            .chunks(76)
            .map(|line| format!("  {}\n", String::from_utf8_lossy(line)))
            .collect();
        assert_eq!(dev_read(&wrapped), dev_read(PLUS));
    }

    #[test]
    fn what_is_not_a_shellwing_key_is_refused() {
        for bad in ["", "not a key", "{}", UNKNOWN_PLAN, OTHER_PRODUCT] {
            assert!(dev_read(bad).is_none(), "{bad:.30}");
        }
        assert!(dev_read(&"A".repeat(MOST_KEY_TEXT + 1)).is_none());
        // packwing's key is good, under packwing's context: only the context
        // tells them apart.
        let envelope = envelope_of(OTHER_PRODUCT).expect("an envelope");
        assert!(shellwing_signed::open(&development(), &envelope, "packwing-license-v1").is_ok());
    }

    /// `PLUS`'s envelope, with `change` done to it.
    fn changed(change: impl Fn(&mut serde_json::Value)) -> String {
        let mut envelope: serde_json::Value =
            serde_json::from_slice(&envelope_of(PLUS).expect("an envelope")).expect("json");
        change(&mut envelope);
        envelope.to_string()
    }

    #[test]
    fn a_key_changed_is_refused() {
        use base64::engine::general_purpose::STANDARD;
        use sha2::{Digest, Sha256};
        // Its payload, with its hash made to match, so only the signatures tell.
        let forged = changed(|envelope| {
            let data = STANDARD
                .decode(envelope["payload"].as_str().expect("a payload"))
                .expect("base64");
            let text = String::from_utf8(data)
                .expect("text")
                .replace("shellwing-plus", "shellwing-business");
            let sum: String = Sha256::digest(text.as_bytes())
                .iter()
                .map(|b| format!("{b:02x}"))
                .collect();
            envelope["payload"] = STANDARD.encode(&text).into();
            envelope["sha256"] = sum.into();
        });
        assert!(dev_read(&forged).is_none());
        // One signature alone is not enough.
        let one = changed(|envelope| {
            envelope["signatures"].as_array_mut().expect("a list").pop();
        });
        assert!(dev_read(&one).is_none());
        // Unchanged, it reads: it is the changes that are refused.
        assert!(dev_read(&changed(|_| {})).is_some());
    }

    #[test]
    fn a_release_trusts_the_portals_keys_and_no_development_key() {
        let release = shellwing_signed::parse_keys(RELEASE).expect("the release keys");
        assert!(release.keys().all(|id| !id.starts_with("dev-")));
        assert!(read_with(PLUS, Some(&release)).is_none());
        assert!(trusted().is_some());
    }

    /// `cargo test --release`: what a release build does with a development key.
    #[cfg(not(debug_assertions))]
    #[test]
    fn a_release_build_refuses_a_development_key() {
        assert!(read(PLUS).is_err());
    }

    #[test]
    fn a_key_works_through_its_grace_then_is_free() {
        let plus = dev_read(PLUS).expect("it verifies");
        assert_eq!(plus.standing(at("2026-12-20T00:00:00Z")), Standing::Current);
        assert_eq!(plus.plan(at("2026-12-20T00:00:00Z")), Plan::Plus);
        assert_eq!(
            plus.standing(at("2027-01-11T00:00:00Z")),
            Standing::InGrace(20)
        );
        assert_eq!(plus.plan(at("2027-01-11T00:00:00Z")), Plan::Plus);
        assert_eq!(plus.standing(at("2027-02-01T00:00:01Z")), Standing::Over);
        assert_eq!(plus.plan(at("2027-02-01T00:00:01Z")), Plan::Free);
        // A trial has no grace.
        let trial = dev_read(TRIAL).expect("it verifies");
        assert_eq!(trial.plan(at("2026-12-15T00:00:01Z")), Plan::Free);
    }

    #[test]
    fn a_newer_key_of_the_same_license_replaces_it() {
        let held = dev_read(PLUS).expect("it verifies");
        let renewed = dev_read(PLUS_RENEWED).expect("it verifies");
        assert!(renewed.replaces(&held) && !held.replaces(&renewed) && !held.replaces(&held));
        let other = dev_read(BUSINESS).expect("it verifies");
        assert!(!other.replaces(&held));
    }

    #[cfg(debug_assertions)]
    #[test]
    fn a_refreshed_key_is_taken_only_as_a_newer_key_of_the_same_license() {
        let held = read(PLUS).expect("it verifies");
        let renewed = read(PLUS_RENEWED).expect("it verifies");
        assert_eq!(newest(held.clone(), Some(PLUS_RENEWED)), renewed);
        assert_eq!(newest(renewed.clone(), Some(PLUS)), renewed);
        assert_eq!(newest(held.clone(), Some(BUSINESS)), held);
        assert_eq!(newest(held.clone(), Some("not a key")), held);
        assert_eq!(newest(held.clone(), None), held);
    }

    #[test]
    fn free_gives_two_hosts_to_ai_and_no_session_logs() {
        assert!(Plan::Free.may_give_ai_host(0) && Plan::Free.may_give_ai_host(1));
        assert!(!Plan::Free.may_give_ai_host(2) && !Plan::Free.may_give_ai_host(9));
        assert!(!Plan::Free.syncs_through_services() && !Plan::Free.has_session_logs());
        for paid in [Plan::Plus, Plan::Pro, Plan::Business] {
            assert!(paid.may_give_ai_host(1000), "{paid:?}");
            assert!(
                paid.syncs_through_services() && paid.has_session_logs(),
                "{paid:?}"
            );
        }
        assert!(!Plan::Plus.syncs_through_cloud());
        assert!(Plan::Pro.syncs_through_cloud() && Plan::Business.syncs_through_cloud());
    }

    #[test]
    fn plans_are_named_with_the_app_first() {
        for plan in [Plan::Plus, Plan::Pro, Plan::Business] {
            let id = plan.id().expect("an ID");
            assert!(id.starts_with("shellwing-"), "{id}");
            assert_eq!(Plan::of_id(id), Some(plan));
        }
        assert_eq!(Plan::of_id("pro"), None);
    }

    #[test]
    fn the_portals_answers_are_read() {
        let newer = br#"{"data": {"result": "newer", "key": "abc"}}"#;
        assert_eq!(answer_of(200, newer), Ok(Answer::Newer("abc".into())));
        let current = br#"{"data": {"result": "current"}}"#;
        assert_eq!(answer_of(200, current), Ok(Answer::Current));
        let moved = br#"{"data": {"result": "moved"}}"#;
        assert_eq!(answer_of(200, moved), Ok(Answer::Unknown));
        assert_eq!(answer_of(404, b""), Ok(Answer::Unknown));
        assert_eq!(answer_of(412, b""), Ok(Answer::Unknown));
        assert!(answer_of(429, b"").is_err() && answer_of(500, b"").is_err());
        assert!(answer_of(200, b"not json").is_err());
        let empty = br#"{"data": {"result": "newer", "key": " "}}"#;
        assert_eq!(answer_of(200, empty), Ok(Answer::Unknown));
    }
}
