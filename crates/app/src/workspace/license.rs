//! The license key this device holds (docs/design/license.md): pasted in
//! Settings › License, kept in the vault as the device's own (it never
//! syncs: each device takes it once), and checked with no server
//! (`shellwing_core::license`). While `[license] refresh` is on, the portal
//! is asked for a newer key once a day, with the key alone, and when
//! *Refresh* is clicked: a renewal, a change of plan or a cancel reaches the
//! device within a day. Off, the key lasts to its end.
//!
//! What a plan gives is asked of [`Workspace::plan`], where a limit is met
//! (docs/design/license.md): syncing through a service, hosts given to AI,
//! session logs. A limit stops what is started, not what runs, and nothing
//! is deleted.

use std::time::Duration;

use super::*;
use shellwing_core::license::{self, Answer, License, Plan};

/// The vault's name for the key, as the device's own secret.
pub(crate) const LICENSE_KEY: &str = license::VAULT_KEY;

/// How often the portal is asked, and how often whether to ask is asked.
const REFRESH_EVERY: Duration = Duration::from_secs(24 * 60 * 60);
const WAKE_EVERY: Duration = Duration::from_secs(60 * 60);
/// The first ask waits for the app to settle.
const FIRST_AFTER: Duration = Duration::from_secs(30);

/// Whether a session may be logged, for the pane's menu to say *Plus* by
/// *Start Logging* where not. Set by [`Workspace::apply_plan`].
pub(crate) struct SessionLogs(pub bool);

impl gpui::Global for SessionLogs {}

/// Whether a session may be logged: true where the global is not set.
pub(crate) fn session_logs(cx: &gpui::App) -> bool {
    cx.try_global::<SessionLogs>().is_none_or(|s| s.0)
}

/// The key held, and asking for a newer one.
#[derive(Default)]
pub(crate) struct Licensing {
    /// The key in the vault, read, and its text, which a refresh sends.
    held: Option<(License, String)>,
    /// The vault was read for it.
    loaded: bool,
    refreshing: bool,
    /// When the portal last answered, in seconds since the epoch.
    refreshed_at: Option<u64>,
    /// What went wrong the last time the portal was asked, if it did.
    problem: Option<String>,
    /// Where the portal is: [`license::portal`], or a UI test's.
    portal: Option<String>,
    /// The App Store's subscription, in its build (store.rs).
    store: Option<crate::store::Held>,
}

/// What Settings › License shows.
#[derive(Clone, Debug)]
pub struct LicenseSnap {
    /// What the key gives now: Free without one, or past its grace.
    pub plan: Plan,
    pub license: Option<License>,
    /// The vault is not open: the key cannot be read or kept.
    pub vault_closed: bool,
    pub refresh: bool,
    pub refreshing: bool,
    pub problem: Option<String>,
}

fn now_secs() -> u64 {
    std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .map_or(0, |d| d.as_secs())
}

impl Workspace {
    /// The key in the vault, once it opens, and the asks to come.
    pub(super) fn start_license(&mut self, cx: &mut Context<Self>) {
        // The App Store's subscription, in its build: Plus while it is held.
        if crate::store::there() {
            crate::store::start(cx);
            cx.observe_global::<crate::store::Store>(|ws, cx| {
                let held = crate::store::read(cx).held;
                if held != ws.licensing.store {
                    ws.licensing.store = held;
                    ws.apply_plan(cx);
                }
            })
            .detach();
        }
        let vault = self.vault.clone();
        let waiting = self.rt.spawn_blocking(move || vault.get().is_some());
        cx.spawn(async move |this, cx| {
            let _ = waiting.await;
            let _ = this.update(cx, |ws, cx| ws.load_license(cx));
            cx.background_executor().timer(FIRST_AFTER).await;
            loop {
                let go_on = this.update(cx, |ws, cx| {
                    ws.load_license(cx);
                    // A key ends, past its grace, with nothing done here.
                    ws.apply_plan(cx);
                    let due = ws
                        .licensing
                        .refreshed_at
                        .is_none_or(|t| now_secs().saturating_sub(t) >= REFRESH_EVERY.as_secs());
                    if ws.live.settings().license.refresh && due {
                        ws.refresh_license(cx);
                    }
                });
                if go_on.is_err() {
                    break;
                }
                cx.background_executor().timer(WAKE_EVERY).await;
            }
        })
        .detach();
    }

    /// Reads the key from the vault, once it is open and was not read yet.
    pub(crate) fn load_license(&mut self, cx: &mut Context<Self>) {
        if self.licensing.loaded {
            return;
        }
        let Some(vault) = self.vault.ready() else {
            return;
        };
        self.licensing.loaded = true;
        self.licensing.held = vault
            .device_secret(LICENSE_KEY)
            .ok()
            .flatten()
            .and_then(|text| {
                let text = text.to_string();
                license::read(&text).ok().map(|l| (l, text))
            });
        self.apply_plan(cx);
    }

    /// Carries what the plan gives to where it is met: sync through a
    /// service goes on or is held, and the pane's menu learns whether a
    /// session can be logged.
    pub(crate) fn apply_plan(&mut self, cx: &mut Context<Self>) {
        let place = self.sync.place();
        let hold = self.sync_needs_plus(place.as_ref());
        if hold != self.sync.is_paused() {
            self.sync.pause(hold);
            self.refresh_sync_panel(cx);
        }
        cx.set_global(SessionLogs(self.session_logs_allowed()));
        self.refresh_settings(cx);
        cx.notify();
    }

    /// Whether syncing through `place` waits for a plan that gives it: a
    /// service, before the key is read or without Plus.
    pub(crate) fn sync_needs_plus(&self, place: Option<&shellwing_config::SyncPlace>) -> bool {
        place.and_then(|p| p.service()).is_some()
            && !(self.licensing.loaded && self.plan().syncs_through_services())
    }

    /// The service sync is held for, its plan having ended: what Settings ›
    /// Sync and the cloud say. Not before the key is read: the vault may
    /// just be locked.
    pub(crate) fn sync_held_for_plan(&self) -> Option<&'static str> {
        let place = self.sync.place()?;
        let service = place.service()?;
        (self.licensing.loaded && !self.plan().syncs_through_services()).then_some(service)
    }

    /// Whether a session started now may be logged: *Start Logging*, or
    /// `[log] always` and a host's own say. Before the key is read (the
    /// vault may open after the first tabs, or wait for its passphrase),
    /// the sessions opening are let be: a limit stops what is started, not
    /// what runs.
    pub(crate) fn session_logs_allowed(&self) -> bool {
        !self.licensing.loaded || self.plan().has_session_logs()
    }

    /// What this device's key gives now: Free without one, or past its end
    /// and its grace.
    pub(crate) fn plan(&self) -> Plan {
        let key = self
            .licensing
            .held
            .as_ref()
            .map_or(Plan::Free, |(l, _)| l.plan(chrono::Utc::now()));
        // The App Store's subscription is Plus; a key may give more.
        if self.licensing.store.is_some() {
            key.max(Plan::Plus)
        } else {
            key
        }
    }

    /// Takes `text` as this device's key, if it is one: kept in the vault in
    /// place of the one held. Says why not.
    pub(crate) fn activate_license(
        &mut self,
        text: &str,
        cx: &mut Context<Self>,
    ) -> Result<(), String> {
        let read = license::read(text)?;
        let text: String = text.split_whitespace().collect();
        self.keep_license(Some((read, text)))?;
        let plan = self.plan();
        self.say(
            Notice::good(tr!(
                "shellwing {plan} is yours on this device.",
                plan = plan.name()
            )),
            THEME_NOTICE,
            cx,
        );
        self.apply_plan(cx);
        Ok(())
    }

    /// Forgets this device's key: Free from now.
    pub(crate) fn remove_license(&mut self, cx: &mut Context<Self>) {
        match self.keep_license(None) {
            Ok(()) => self.say(
                tr!("The license key is removed from this device."),
                THEME_NOTICE,
                cx,
            ),
            Err(e) => self.say(Notice::bad(e), CONFIG_NOTICE, cx),
        }
        self.apply_plan(cx);
    }

    /// Keeps `held` in the vault as this device's key; None forgets it.
    fn keep_license(&mut self, held: Option<(License, String)>) -> Result<(), String> {
        let Some(vault) = self.vault.ready() else {
            return Err(tr!("The vault is not open: open it to keep a license key."));
        };
        vault
            .set_device_secret(LICENSE_KEY, held.as_ref().map(|(_, text)| text.as_str()))
            .map_err(|e| tr!("Cannot keep the license key: {e}", e = e.to_string()))?;
        self.licensing.loaded = true;
        self.licensing.held = held;
        self.licensing.problem = None;
        Ok(())
    }

    /// Asks the portal for a newer key than the one held, and keeps it if it
    /// is one of the same license.
    pub(crate) fn refresh_license(&mut self, cx: &mut Context<Self>) {
        let Some((_, text)) = self.licensing.held.clone() else {
            return;
        };
        if self.licensing.refreshing {
            return;
        }
        self.licensing.refreshing = true;
        self.refresh_settings(cx);
        let portal = self
            .licensing
            .portal
            .clone()
            .unwrap_or_else(license::portal);
        let job = self
            .rt
            .spawn_blocking(move || license::refresh_blocking(&portal, &text));
        cx.spawn(async move |this, cx| {
            let answer = job.await.map_err(|e| e.to_string()).and_then(|a| a);
            let _ = this.update(cx, |ws, cx| ws.refreshed(answer, cx));
        })
        .detach();
    }

    fn refreshed(&mut self, answer: Result<Answer, String>, cx: &mut Context<Self>) {
        self.licensing.refreshing = false;
        match answer {
            Ok(answer) => {
                self.licensing.refreshed_at = Some(now_secs());
                self.licensing.problem = None;
                if let (Answer::Newer(newer), Some((held, _))) =
                    (answer, self.licensing.held.clone())
                    && let Ok(read) = license::read(&newer)
                    && read.replaces(&held)
                {
                    let text: String = newer.split_whitespace().collect();
                    if let Err(e) = self.keep_license(Some((read, text))) {
                        self.licensing.problem = Some(e);
                    }
                }
            }
            Err(e) => self.licensing.problem = Some(e),
        }
        self.apply_plan(cx);
    }

    pub(crate) fn license_snap(&self) -> LicenseSnap {
        LicenseSnap {
            plan: self.plan(),
            license: self.licensing.held.as_ref().map(|(l, _)| l.clone()),
            vault_closed: self.vault.ready().is_none(),
            refresh: self.live.settings().license.refresh,
            refreshing: self.licensing.refreshing,
            problem: self.licensing.problem.clone(),
        }
    }

    /// The portal a refresh asks: for the UI tests, one of their own.
    #[cfg(all(test, feature = "ui-tests"))]
    pub fn set_portal_for_test(&mut self, portal: &str) {
        self.licensing.portal = Some(portal.to_owned());
    }

    /// What this device's key gives now: for the UI tests.
    #[cfg(all(test, feature = "ui-tests"))]
    pub fn plan_for_test(&self) -> Plan {
        self.plan()
    }

    /// The vault was read for the key: for the UI tests, to know the plan
    /// is the key's.
    #[cfg(all(test, feature = "ui-tests"))]
    pub fn license_loaded(&self) -> bool {
        self.licensing.loaded
    }

    /// Syncing is held, and asks for a round, waiting for it, for the UI
    /// tests: whether it is held, whether a round ran or failed since.
    #[cfg(all(test, feature = "ui-tests"))]
    pub fn sync_held_for_tests(&self) -> (bool, bool) {
        self.sync.sync_and_wait(Duration::from_secs(10));
        (
            self.sync.is_paused(),
            self.last_synced.is_some() || self.sync_error.is_some() || self.syncing,
        )
    }

    /// A refresh is under way: for the UI tests.
    #[cfg(all(test, feature = "ui-tests"))]
    pub fn license_refreshing(&self) -> bool {
        self.licensing.refreshing
    }
}
