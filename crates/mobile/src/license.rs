//! The license key this phone holds (docs/design/license.md), as the
//! desktop's Settings › License has it: pasted, kept in the vault as the
//! device's own (it never syncs), checked with no server, and asked for anew
//! once a day while `[license] refresh` is on.
//!
//! What Free stops on the phone: syncing through Google Drive, OneDrive,
//! iCloud or Dropbox, and session logs. A limit stops what is started, not
//! what runs, and nothing is deleted.
//!
//! On iOS, Plus is also an App Store subscription (docs/design/app-store.md),
//! which the app's StoreKit checks and tells of ([`Shellwing::set_app_store_plus`]):
//! the plan is the better of the key's and the subscription's.

use std::sync::{Arc, Mutex};
use std::time::{Duration, SystemTime};

use shellwing_config::SyncPlace;
use shellwing_core::license::{self, Answer, License, Plan};
use shellwing_core::secrets::VaultSlot;
use shellwing_core::sync::SyncWorker;
use shellwing_i18n::tr;

use crate::{MobileError, Shellwing};

/// Whether a plan limits anything here: on every phone, now that the App
/// Store sells Plus on iOS too.
pub(crate) const LIMITS: bool = true;

/// How often the portal is asked.
const REFRESH_EVERY: Duration = Duration::from_secs(24 * 60 * 60);

/// The key held, and asking for a newer one.
#[derive(Default)]
pub(crate) struct Held {
    /// The key in the vault, read, and its text, which a refresh sends.
    key: Option<(License, String)>,
    /// The vault was read for it.
    loaded: bool,
    /// When the portal last answered, in seconds since the epoch.
    refreshed_at: Option<u64>,
    /// What went wrong the last time the portal was asked, if it did.
    problem: Option<String>,
    /// The App Store's subscription to Plus is held (iOS, as StoreKit says).
    app_store: bool,
}

impl Held {
    /// What this phone has now: the key's (Free without one, or past its end
    /// and grace), or Plus while the App Store's subscription is held, the
    /// better of the two.
    fn plan(&self) -> Plan {
        let key = self
            .key
            .as_ref()
            .map_or(Plan::Free, |(l, _)| l.plan(chrono::Utc::now()));
        if self.app_store {
            key.max(Plan::Plus)
        } else {
            key
        }
    }

    /// Whether syncing through `place` waits for a plan that gives it.
    pub(crate) fn sync_needs_plus(&self, place: Option<&SyncPlace>) -> bool {
        LIMITS
            && place.and_then(SyncPlace::service).is_some()
            && !(self.loaded && self.plan().syncs_through_services())
    }

    /// The service sync is held for, its plan having ended; not before the
    /// key is read.
    pub(crate) fn sync_held_for(&self, place: Option<&SyncPlace>) -> Option<String> {
        let service = place?.service()?;
        (LIMITS && self.loaded && !self.plan().syncs_through_services())
            .then(|| service.to_string())
    }

    /// Whether a session opened now may be logged. Before the key is read,
    /// those opening are let be.
    pub(crate) fn session_logs(&self) -> bool {
        !LIMITS || !self.loaded || self.plan().has_session_logs()
    }
}

pub(crate) type Licensing = Arc<Mutex<Held>>;

fn lock(held: &Licensing) -> std::sync::MutexGuard<'_, Held> {
    held.lock().unwrap_or_else(|e| e.into_inner())
}

fn now_secs() -> u64 {
    SystemTime::now()
        .duration_since(SystemTime::UNIX_EPOCH)
        .map_or(0, |d| d.as_secs())
}

/// Reads the key from the vault, once it is open and was not read yet, and
/// holds or lets go the sync as the plan says.
pub(crate) fn load(vault: &VaultSlot, held: &Licensing, worker: &SyncWorker) {
    {
        let mut h = lock(held);
        if !h.loaded
            && let Some(v) = vault.ready()
        {
            h.loaded = true;
            h.key = v
                .device_secret(license::VAULT_KEY)
                .ok()
                .flatten()
                .and_then(|text| {
                    let text = text.to_string();
                    license::read(&text).ok().map(|l| (l, text))
                });
        }
    }
    apply(held, worker);
}

/// Holds the sync through a service without the plan for it, or lets it go.
pub(crate) fn apply(held: &Licensing, worker: &SyncWorker) {
    let hold = lock(held).sync_needs_plus(worker.place().as_ref());
    if hold != worker.is_paused() {
        worker.pause(hold);
    }
}

/// The plans, as Settings › License names them.
#[derive(uniffi::Enum, Clone, Copy, Debug, PartialEq, Eq)]
pub enum PlanKind {
    Free,
    Plus,
    Pro,
    Business,
}

impl From<Plan> for PlanKind {
    fn from(p: Plan) -> Self {
        match p {
            Plan::Free => PlanKind::Free,
            Plan::Plus => PlanKind::Plus,
            Plan::Pro => PlanKind::Pro,
            Plan::Business => PlanKind::Business,
        }
    }
}

/// The key held, said.
#[derive(uniffi::Record, Clone, Debug)]
pub struct LicenseKey {
    /// Who it is issued to.
    pub holder: String,
    /// Until when, or since when it ended: "Until 2027-01-05".
    pub standing: String,
    pub trial: bool,
    /// How many people it is for, if it says (Business).
    pub seats: Option<u64>,
}

/// What Settings › License shows.
#[derive(uniffi::Record, Clone, Debug)]
pub struct LicenseStatus {
    /// What the key gives now: Free without one, or past its grace.
    pub plan: PlanKind,
    /// "shellwing Plus", or "shellwing Plus, a trial".
    pub title: String,
    /// What the plan gives, in a line.
    pub gives: String,
    pub key: Option<LicenseKey>,
    /// The vault is not open: the key cannot be read or kept.
    pub vault_closed: bool,
    /// `[license] refresh`: the portal is asked once a day.
    pub refresh: bool,
    /// What went wrong the last time the portal was asked.
    pub problem: Option<String>,
    /// Whether a plan limits anything on this phone.
    pub limits: bool,
    /// The App Store's subscription to Plus is held (iOS).
    pub app_store: bool,
}

/// What `plan` gives, in a line, as Settings › License lists the plans.
#[uniffi::export]
pub fn plan_gives(plan: PlanKind) -> String {
    license::gives(match plan {
        PlanKind::Free => Plan::Free,
        PlanKind::Plus => Plan::Plus,
        PlanKind::Pro => Plan::Pro,
        PlanKind::Business => Plan::Business,
    })
}

/// The portal's page that sells Plus and starts the trial.
#[uniffi::export]
pub fn license_pricing_page() -> String {
    license::pricing_page()
}

/// The portal's page of the account's subscriptions.
#[uniffi::export]
pub fn license_subscriptions_page() -> String {
    license::subscriptions_page()
}

#[uniffi::export]
impl Shellwing {
    pub fn license_status(&self) -> LicenseStatus {
        self.load_license();
        let h = lock(&self.license);
        let plan = h.plan();
        let now = chrono::Utc::now();
        let trial = plan != Plan::Free && h.key.as_ref().is_some_and(|(l, _)| l.trial);
        LicenseStatus {
            plan: plan.into(),
            title: if trial {
                tr!("shellwing {plan}, a trial", plan = plan.name())
            } else {
                tr!("shellwing {plan}", plan = plan.name())
            },
            gives: license::gives(plan),
            key: h.key.as_ref().map(|(l, _)| LicenseKey {
                holder: l.holder.clone(),
                standing: l.standing_said(now),
                trial: l.trial,
                seats: l.seats,
            }),
            vault_closed: self.vault.ready().is_none(),
            refresh: self.store.settings().unwrap_or_default().license.refresh,
            problem: h.problem.clone(),
            limits: LIMITS,
            app_store: h.app_store,
        }
    }

    /// The App Store's subscription to Plus, as the app's StoreKit says it
    /// (iOS): held or not. The plan applies at once.
    pub fn set_app_store_plus(&self, held: bool) {
        lock(&self.license).app_store = held;
        apply(&self.license, &self.sync.worker);
    }

    /// Gives the portal the App Store subscription held, as the App Store
    /// signed it (StoreKit 2's jwsRepresentation), for the person's other
    /// devices (docs/design/app-store.md): the portal's page to open in the
    /// browser, where they sign in and link it to their account. Blocks on the
    /// network: off the main thread.
    pub fn link_app_store(&self, signed_transaction: String) -> Result<String, MobileError> {
        license::link_app_store_blocking(&license::portal(), &signed_transaction)
            .map_err(MobileError::Failed)
    }

    /// Takes `text` as this phone's key, if it is one: kept in the vault in
    /// place of the one held. Says what it gives, or why not.
    pub fn activate_license(&self, text: String) -> Result<String, MobileError> {
        let read = license::read(&text).map_err(MobileError::Failed)?;
        let text: String = text.split_whitespace().collect();
        self.keep_license(Some((read, text)))?;
        let plan = lock(&self.license).plan();
        Ok(tr!(
            "shellwing {plan} is yours on this device.",
            plan = plan.name()
        ))
    }

    /// Forgets this phone's key: Free from now.
    pub fn remove_license(&self) -> Result<(), MobileError> {
        self.keep_license(None)
    }

    /// Asks the portal for a newer key than the one held, and keeps it if it
    /// is one of the same license. Blocks on the network: off the main
    /// thread.
    pub fn refresh_license(&self) -> Result<(), MobileError> {
        let Some((_, text)) = lock(&self.license).key.clone() else {
            return Ok(());
        };
        let answer = license::refresh_blocking(&license::portal(), &text);
        let mut h = lock(&self.license);
        let newer = match answer {
            Ok(answer) => {
                h.refreshed_at = Some(now_secs());
                h.problem = None;
                match (answer, h.key.as_ref()) {
                    (Answer::Newer(newer), Some((held, _))) => license::read(&newer)
                        .ok()
                        .filter(|read| read.replaces(held))
                        .map(|read| (read, newer.split_whitespace().collect::<String>())),
                    _ => None,
                }
            }
            Err(e) => {
                h.problem = Some(e.clone());
                drop(h);
                return Err(MobileError::Failed(e));
            }
        };
        drop(h);
        if let Some(newer) = newer {
            self.keep_license(Some(newer))?;
        }
        Ok(())
    }

    /// [`Self::refresh_license`], when `[license] refresh` is on and a day
    /// went by since the portal last answered (or it was not asked since the
    /// app started). Blocks on the network: off the main thread.
    pub fn refresh_license_if_due(&self) {
        self.load_license();
        if !self.store.settings().unwrap_or_default().license.refresh {
            return;
        }
        let due = lock(&self.license)
            .refreshed_at
            .is_none_or(|t| now_secs().saturating_sub(t) >= REFRESH_EVERY.as_secs());
        if due {
            let _ = self.refresh_license();
        }
    }

    /// `[license] refresh`: whether the portal is asked once a day.
    pub fn set_license_refresh(&self, on: bool) -> Result<(), MobileError> {
        self.store
            .set_setting(
                &["license", "refresh"],
                Some(shellwing_config::SettingValue::Bool(on)),
            )
            .map_err(MobileError::of)
    }
}

impl Shellwing {
    /// Reads the key, once the vault is open, and applies the plan.
    pub(crate) fn load_license(&self) {
        load(&self.vault, &self.license, &self.sync.worker);
    }

    /// Keeps `key` in the vault as this phone's; None forgets it. The plan
    /// it gives applies at once.
    pub(crate) fn keep_license(&self, key: Option<(License, String)>) -> Result<(), MobileError> {
        let vault = self.vault.ready().ok_or_else(|| {
            MobileError::Failed(tr!("The vault is not open: open it to keep a license key."))
        })?;
        vault
            .set_device_secret(license::VAULT_KEY, key.as_ref().map(|(_, t)| t.as_str()))
            .map_err(|e| {
                MobileError::Failed(tr!("Cannot keep the license key: {e}", e = e.to_string()))
            })?;
        {
            let mut h = lock(&self.license);
            h.loaded = true;
            h.key = key;
            h.problem = None;
        }
        apply(&self.license, &self.sync.worker);
        Ok(())
    }

    /// Whether a session opened now may be logged.
    pub(crate) fn session_logs(&self) -> bool {
        self.load_license();
        lock(&self.license).session_logs()
    }

    /// Whether syncing through `place` needs a plan this phone has not.
    pub(crate) fn sync_needs_plus(&self, place: &SyncPlace) -> bool {
        self.load_license();
        lock(&self.license).sync_needs_plus(Some(place))
    }

    pub(crate) fn sync_held_for(&self, place: Option<&SyncPlace>) -> Option<String> {
        lock(&self.license).sync_held_for(place)
    }
}
