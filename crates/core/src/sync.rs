//! Syncing the vault with a folder, a WebDAV server or S3-compatible storage
//! (the place, [`SyncPlace`]), on a thread of its own: every minute, right
//! after something asks (a secret saved or forgotten, Sync now), and when the
//! app comes back to the front (a phone's app, the desktop's window) unless
//! it just synced. A push that a place sends, where it can, only wakes it
//! sooner: without one, the minute's sync still takes every change.
//!
//! Pairing goes through the place too: a new device's request to join (see
//! `shellwing_vault::Ask`), and the answers of a device that syncs. While one
//! is open the place is looked at every two seconds.
//!
//! Hosts and groups from hosts.toml ride along as vault records: before each
//! sync, edits in the file are recorded (only the fields that changed get new
//! stamps); after it, the merged result is written back into the file. So do
//! the settings of config.toml that are not this device's own (with `[sync]
//! settings`, on by default), as one record with a field per setting.

use std::sync::mpsc::{self, RecvTimeoutError};
use std::sync::{Arc, Mutex};
use std::time::{Duration, Instant, SystemTime};

use std::collections::BTreeSet;

use shellwing_config::{Store, SyncPlace};
use shellwing_i18n::{tr, tr_n};
use shellwing_remote::Place;
use shellwing_vault::{
    Answerer, Ask, AskState, Backend, FolderState, Request, SyncReport, Vault, transact,
};

use crate::secrets::VaultSlot;

const EVERY: Duration = Duration::from_secs(60);
/// How often a place that can say cheaply whether another device changed
/// anything is asked between the minute's syncs (`Backend::has_changes`:
/// Drive, OneDrive, Git), while the app is in use: one small request each.
#[cfg(not(test))]
const LOOK: Duration = Duration::from_secs(30);
#[cfg(test)]
const LOOK: Duration = Duration::from_millis(200);
/// How long a place that said it is busy (Drive's quota, shared by every
/// device of every person) is let be: no look and no sync of the timer's,
/// twice as long each time it says so again, up to [`BUSY_MOST`].
#[cfg(not(test))]
const BUSY_FIRST: Duration = Duration::from_secs(2 * 60);
#[cfg(not(test))]
const BUSY_MOST: Duration = Duration::from_secs(30 * 60);
#[cfg(test)]
const BUSY_FIRST: Duration = Duration::from_secs(1);
#[cfg(test)]
const BUSY_MOST: Duration = Duration::from_secs(2);
/// How soon the worker looks again at a place connecting to tell at once,
/// to say when it is (Settings › Sync).
const CONNECTING: Duration = Duration::from_secs(2);
/// Coming back to the app within this long of a sync syncs no more: a window
/// clicked back and forth does not sync each time.
const BACK_GAP: Duration = Duration::from_secs(15);
/// The settings' record: the same on every device, so they merge into one.
/// Hex, as synced files' names must start with.
const SETTINGS_ID: &str = "5e771a65000000000000000000000000";
/// How often the place is looked at while pairing.
const PAIRING: Duration = Duration::from_secs(2);
/// The same over Git, where each look is a fetch.
const PAIRING_GIT: Duration = Duration::from_secs(5);

pub enum SyncEvent {
    /// A sync starts.
    Started,
    /// How this device hears of other devices' changes now; `None`: it
    /// syncs nowhere.
    Hearing(Option<Hearing>),
    Done(SyncReport),
    Failed(String),
    /// This device's request to join: where it stands.
    Asking(AskState),
    /// Requests from new devices, ready to approve or refuse.
    Requests(Vec<Request>),
    /// A step of pairing failed.
    PairingFailed(String),
    /// Whether a passphrase joins new devices to the vault there.
    PassphraseJoins(bool),
    /// The place this device synced with holds another vault now: another
    /// device started over there (docs/design/sync.md). This device stopped
    /// syncing there, writing nothing; it can join the vault there again.
    Replaced(SyncPlace),
}

/// How this device hears of what other devices change at the place, as
/// Settings › Sync says it: whether a push, a longpoll or a folder's events
/// are working, so a person (and support) can tell a quick sync from a
/// slow one (docs/design/sync.md, "When it runs").
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Hearing {
    /// Told at once: a server's WebSocket or Dropbox's longpoll connected, a
    /// folder's events watched, iCloud's pushes asked for.
    AtOnce,
    /// It can tell at once, and is connecting (again): the minute's sync
    /// meanwhile.
    Connecting,
    /// Asked whether anything changed every [`LOOK`] while the app is in
    /// use (Drive, OneDrive, Git, iCloud on the web).
    Looking,
    /// The place said it is busy (Drive's quota, iCloud's throttling): let
    /// be until then, but for a change here or *Sync now*.
    Busy(SystemTime),
    /// Only the minute's sync.
    EveryMinute,
}

impl Hearing {
    /// What the status says of it, after the place: "With Dropbox ·
    /// changes arrive at once". `now`: for how long a busy place is let be.
    pub fn said(&self, now: SystemTime) -> String {
        match self {
            Hearing::AtOnce => tr!("changes arrive at once"),
            Hearing::Connecting => tr!("connecting; checked every minute meanwhile"),
            Hearing::Looking => tr!("checked every 30 seconds while open"),
            Hearing::Busy(until) => {
                let left = until.duration_since(now).unwrap_or_default().as_secs();
                let minutes = left.div_ceil(60).max(1);
                tr_n!(
                    minutes,
                    "busy; checked again in {n} minute",
                    "busy; checked again in {n} minutes"
                )
            }
            Hearing::EveryMinute => tr!("checked every minute"),
        }
    }
}

/// The vault's own secret of the place (a WebDAV password, an S3 secret
/// key), kept as this device's.
pub const PLACE_SECRET: &str = "sync";

/// The Google account (its Drive `permissionId`) this vault last synced
/// with on this device. Stopping sync keeps it: connecting to another
/// account's Drive asks first, as the devices meet in one account's.
pub const GOOGLE_ACCOUNT: &str = "sync-google-account";

/// The Microsoft account this vault last synced with through OneDrive on
/// this device, as [`GOOGLE_ACCOUNT`] is Google's.
pub const MICROSOFT_ACCOUNT: &str = "sync-microsoft-account";

/// The Dropbox account this vault last synced with on this device, as
/// [`GOOGLE_ACCOUNT`] is Google's.
pub const DROPBOX_ACCOUNT: &str = "sync-dropbox-account";

/// The place with its secret from the vault, ready to open.
pub fn resolve(place: &SyncPlace, vault: &Vault) -> shellwing_vault::Result<Place> {
    // A token for Git is not needed: git signs in as it does for the user.
    let token = || -> shellwing_vault::Result<String> {
        Ok(vault
            .device_secret(PLACE_SECRET)?
            .map(|s| s.to_string())
            .unwrap_or_default())
    };
    let secret = || -> shellwing_vault::Result<String> {
        match vault.device_secret(PLACE_SECRET)? {
            Some(s) => Ok(s.to_string()),
            None => Err(shellwing_vault::Error::Io(std::io::Error::new(
                std::io::ErrorKind::NotFound,
                tr!("its password is not saved on this device: connect again in Settings › Sync"),
            ))),
        }
    };
    Ok(match place {
        SyncPlace::Folder(f) => Place::Folder(f.clone()),
        SyncPlace::Server(s) => Place::Server {
            url: s.url.clone(),
            refresh_token: secret()?,
        },
        SyncPlace::WebDav(w) => Place::WebDav {
            url: w.url.clone(),
            user: w.user.clone(),
            password: secret()?,
        },
        SyncPlace::S3(s3) => Place::S3 {
            endpoint: s3.endpoint.clone(),
            region: s3.region.clone(),
            bucket: s3.bucket.clone(),
            prefix: s3.prefix.clone(),
            access_key: s3.access_key.clone(),
            secret_key: secret()?,
        },
        SyncPlace::Git(g) => Place::Git {
            url: g.url.clone(),
            branch: g.branch.clone(),
            user: g.user.clone(),
            token: token()?,
            // In every commit: the random id, not the computer's name.
            device: vault.device_id().to_string(),
            builtin: g.engine == shellwing_config::GitEngine::Builtin,
        },
        // None on Android: Google Play services gives the tokens there.
        SyncPlace::GoogleDrive(g) => Place::GoogleDrive {
            account: g.account.clone(),
            account_id: g.account_id.clone(),
            refresh_token: token()?,
        },
        // On Apple devices no secret: the system signs in. Elsewhere the
        // web auth token from signing in (none: signed out).
        SyncPlace::ICloud(c) => Place::ICloud {
            account_id: c.account_id.clone(),
            web_token: token()?,
        },
        SyncPlace::OneDrive(o) => Place::OneDrive {
            account: o.account.clone(),
            account_id: o.account_id.clone(),
            refresh_token: secret()?,
        },
        SyncPlace::Dropbox(d) => Place::Dropbox {
            account: d.account.clone(),
            account_id: d.account_id.clone(),
            refresh_token: secret()?,
        },
    })
}

/// How `place` is named to the user.
pub fn describe(place: &SyncPlace) -> String {
    let unsealed = match place {
        SyncPlace::Folder(f) => Place::Folder(f.clone()),
        SyncPlace::Server(s) => Place::Server {
            url: s.url.clone(),
            refresh_token: String::new(),
        },
        SyncPlace::WebDav(w) => Place::WebDav {
            url: w.url.clone(),
            user: w.user.clone(),
            password: String::new(),
        },
        SyncPlace::S3(s3) => Place::S3 {
            endpoint: s3.endpoint.clone(),
            region: s3.region.clone(),
            bucket: s3.bucket.clone(),
            prefix: s3.prefix.clone(),
            access_key: String::new(),
            secret_key: String::new(),
        },
        SyncPlace::Git(g) => Place::Git {
            url: g.url.clone(),
            branch: g.branch.clone(),
            user: g.user.clone(),
            token: String::new(),
            device: String::new(),
            builtin: g.engine == shellwing_config::GitEngine::Builtin,
        },
        SyncPlace::GoogleDrive(g) => Place::GoogleDrive {
            account: g.account.clone(),
            account_id: g.account_id.clone(),
            refresh_token: String::new(),
        },
        SyncPlace::ICloud(c) => Place::ICloud {
            account_id: c.account_id.clone(),
            web_token: String::new(),
        },
        SyncPlace::OneDrive(o) => Place::OneDrive {
            account: o.account.clone(),
            account_id: o.account_id.clone(),
            refresh_token: String::new(),
        },
        SyncPlace::Dropbox(d) => Place::Dropbox {
            account: d.account.clone(),
            account_id: d.account_id.clone(),
            refresh_token: String::new(),
        },
    };
    unsealed.describe()
}

/// Opens the place's backend with its secret.
pub fn open(place: &SyncPlace, vault: &Vault) -> shellwing_vault::Result<Arc<dyn Backend>> {
    Ok(resolve(place, vault)?.open()?)
}

/// The backend of the place now, opened again only when the place (or its
/// secret) changed: a remote one keeps what it read.
#[derive(Default)]
struct Opened(Option<OpenedPlace>);

struct OpenedPlace {
    /// As opened, with the secret kept since.
    place: Place,
    backend: Arc<dyn Backend>,
    /// A secret the backend renews as it uses it (OneDrive's refresh
    /// token, iCloud's web auth token).
    token: Option<shellwing_remote::Token>,
    /// The place telling of its changes, where it can (a server's
    /// WebSocket): dropped with it, which stops it.
    watching: Option<shellwing_vault::Watching>,
    /// Whether watching was asked for (a place that cannot gives none).
    watched: bool,
    /// Whether the place may say cheaply that it changed
    /// (`Backend::has_changes`): until it says it cannot.
    looks: bool,
}

impl Opened {
    fn get(
        &mut self,
        place: &SyncPlace,
        vault: &Vault,
    ) -> shellwing_vault::Result<Arc<dyn Backend>> {
        self.keep_renewed(vault);
        let resolved = resolve(place, vault)?;
        if let Some(o) = &self.0
            && o.place == resolved
        {
            return Ok(o.backend.clone());
        }
        #[cfg(test)]
        let (backend, token) = match tests::backend_for(place) {
            Some(b) => (b, None),
            None => resolved.open_tracking()?,
        };
        #[cfg(not(test))]
        let (backend, token) = resolved.open_tracking()?;
        self.0 = Some(OpenedPlace {
            place: resolved,
            backend: backend.clone(),
            token,
            watching: None,
            watched: false,
            looks: true,
        });
        Ok(backend)
    }

    /// Whether the place may be asked between syncs whether it changed.
    fn looks(&self) -> bool {
        self.0.as_ref().is_some_and(|o| o.looks)
    }

    /// How this device hears of other devices' changes there now; `busy`:
    /// until when the place is let be.
    fn hearing(&self, busy: Option<SystemTime>) -> Option<Hearing> {
        let o = self.0.as_ref()?;
        Some(match (&o.watching, busy) {
            (_, Some(until)) if SystemTime::now() < until => Hearing::Busy(until),
            (Some(w), _) if w.live() => Hearing::AtOnce,
            (Some(_), _) => Hearing::Connecting,
            // Not asked yet whether it can be, or it can.
            (None, _) if o.looks => Hearing::Looking,
            (None, _) => Hearing::EveryMinute,
        })
    }

    /// Has the place now tell `changed` of its changes, where it can: once
    /// for each place opened.
    fn watch(&mut self, changed: &shellwing_vault::Changed) {
        if let Some(o) = &mut self.0
            && !o.watched
        {
            o.watched = true;
            o.watching = o.backend.watch(changed.clone());
        }
    }

    /// Keeps the secret the backend renewed (OneDrive's refresh token,
    /// iCloud's web auth token) in place of the one used, as the place's
    /// secret, so the backend stays open. Not when the secret changed
    /// meanwhile (signed in again): that one opens anew.
    fn keep_renewed(&mut self, vault: &Vault) {
        let Some(OpenedPlace {
            place:
                Place::OneDrive { refresh_token, .. }
                | Place::ICloud {
                    web_token: refresh_token,
                    ..
                },
            token: Some(token),
            ..
        }) = &mut self.0
        else {
            return;
        };
        let now = token.current();
        if now == *refresh_token || now.is_empty() {
            return;
        }
        let held = vault.device_secret(PLACE_SECRET).ok().flatten();
        if held.as_deref().map(String::as_str) == Some(refresh_token.as_str())
            && vault.set_device_secret(PLACE_SECRET, Some(&now)).is_ok()
        {
            *refresh_token = now;
        }
    }
}

enum Cmd {
    Sync,
    /// A sync, then a word back once it is over (or nothing could sync).
    SyncThen(mpsc::Sender<()>),
    /// The app came back to the front: a sync, unless one just ran.
    Back,
    /// Ask to join the vault there, as this device.
    Ask(SyncPlace),
    CancelAsk,
    Approve(String),
    Refuse(String),
}

#[derive(Clone)]
pub struct SyncWorker {
    wake: mpsc::Sender<Cmd>,
    place: Arc<Mutex<Option<SyncPlace>>>,
    /// Records left out of every sync for now (notes open in their windows):
    /// they sync when let go.
    held: Arc<Mutex<BTreeSet<String>>>,
    /// Nothing is synced, nor the place reached, while set: a service
    /// without the plan that syncs through it (docs/design/license.md).
    paused: Arc<std::sync::atomic::AtomicBool>,
    /// Whether the app is in use: the desktop's window focused, the phone's
    /// app in front. Only then is the place looked at between syncs.
    in_use: Arc<std::sync::atomic::AtomicBool>,
}

/// This device's name, shown to the other when pairing.
pub fn device_name() -> String {
    shellwing_vault::host_name().unwrap_or_else(|| "another device".into())
}

/// The title of a note made to keep a text that another device's edit
/// replaced without seeing it; `device` wrote that text
/// (docs/design/note-conflicts.md).
pub fn copy_title(title: &str, device: Option<&str>) -> String {
    match device {
        Some(d) => tr!(
            "{title} (from {device})",
            title = title.to_string(),
            device = d.to_string()
        ),
        None => tr!("{title} (from another device)", title = title.to_string()),
    }
}

/// Whether coming back to the app syncs: none yet, or the last longer ago
/// than [`BACK_GAP`]; a clock set back counts as long ago.
fn back_syncs(last: Option<SystemTime>, now: SystemTime) -> bool {
    last.is_none_or(|t| now.duration_since(t).map_or(true, |d| d >= BACK_GAP))
}

impl SyncWorker {
    pub fn start(
        vault: VaultSlot,
        store: Option<Store>,
        events: async_channel::Sender<SyncEvent>,
    ) -> SyncWorker {
        let (wake, woken) = mpsc::channel::<Cmd>();
        // iCloud's notices that the database changed: a sync at once.
        let waking = wake.clone();
        shellwing_remote::icloud::on_change(Some(Arc::new(move || {
            let _ = waking.send(Cmd::Sync);
        })));
        let waking_place = wake.clone();
        let place: Arc<Mutex<Option<SyncPlace>>> = Arc::default();
        let watched = place.clone();
        let held: Arc<Mutex<BTreeSet<String>>> = Arc::default();
        let holding = held.clone();
        let paused: Arc<std::sync::atomic::AtomicBool> = Arc::default();
        let pausing = paused.clone();
        let in_use = Arc::new(std::sync::atomic::AtomicBool::new(true));
        let using = in_use.clone();
        let config = store;
        let spawned = std::thread::Builder::new()
            .name("shellwing-sync".into())
            .spawn(move || {
                let mut answerer = Answerer::new(&device_name());
                let mut asking: Option<(Ask, SyncPlace, Arc<dyn Backend>)> = None;
                let mut opened = Opened::default();
                // A place's word that it changed (a server's WebSocket): a
                // sync at once.
                let changed: shellwing_vault::Changed = {
                    Arc::new(move || {
                        let _ = waking_place.send(Cmd::Sync);
                    })
                };
                // What the app was last told of the passphrase that joins.
                let mut joins: Option<bool> = None;
                let mut offered: Vec<Request> = vec![];
                // What the app was last told of this device's request.
                let mut told: Option<AskState> = None;
                // Due at once: the first sync runs at start.
                let mut last_sync: Option<Instant> = None;
                // The same, by the wall clock, which goes on while the
                // device sleeps (Apple's Instant does not): what coming back
                // to the app looks at.
                let mut last_sync_wall: Option<SystemTime> = None;
                // The place the last sync went well at: one that holds
                // another vault later was started over from another device.
                let mut synced_at: Option<SyncPlace> = None;
                // Those waiting for a sync to be over: told when the round
                // that took their wake is done.
                let mut acks: Vec<mpsc::Sender<()>> = vec![];
                // The place said it is busy: until when it is let be, and
                // for how long it was.
                let mut busy: Option<(Instant, Duration)> = None;
                // The same, by the wall clock, as Settings says it.
                let mut busy_wall: Option<SystemTime> = None;
                // How this device heard of changes, as last told.
                let mut heard: Option<Hearing> = None;
                loop {
                    for a in acks.drain(..) {
                        let _ = a.send(());
                    }
                    let hearing = opened.hearing(busy_wall);
                    if hearing != heard {
                        heard = hearing.clone();
                        if events.send_blocking(SyncEvent::Hearing(hearing)).is_err() {
                            return;
                        }
                    }
                    let pairing = asking.is_some() || answerer.busy();
                    let over_git = matches!(
                        watched.lock().ok().and_then(|f| f.clone()),
                        Some(SyncPlace::Git(_))
                    ) || matches!(&asking, Some((_, SyncPlace::Git(_), _)));
                    let quiet = busy.is_some_and(|(until, _)| Instant::now() < until);
                    let looking = opened.looks()
                        && !quiet
                        && using.load(std::sync::atomic::Ordering::Relaxed);
                    let wait = match (pairing, over_git) {
                        // Connecting: looked at again soon, to say so once
                        // it is.
                        (false, _) if heard == Some(Hearing::Connecting) => {
                            CONNECTING.min(if looking { LOOK } else { EVERY })
                        }
                        (false, _) if looking => LOOK,
                        // Let be: until then, or the minute's, if sooner.
                        (false, _) => match busy {
                            Some((until, _)) if quiet => {
                                until.saturating_duration_since(Instant::now()).min(EVERY)
                            }
                            _ => EVERY,
                        },
                        (true, false) => PAIRING,
                        (true, true) => PAIRING_GIT,
                    };
                    let mut back = false;
                    let mut sync = match woken.recv_timeout(wait) {
                        Ok(Cmd::SyncThen(a)) => {
                            acks.push(a);
                            true
                        }
                        Ok(Cmd::Back) => {
                            back = true;
                            false
                        }
                        Ok(cmd) => Self::run(
                            cmd,
                            &vault,
                            &mut asking,
                            &mut answerer,
                            &mut opened,
                            &watched,
                            &events,
                        ),
                        Err(RecvTimeoutError::Timeout) => false,
                        Err(RecvTimeoutError::Disconnected) => return,
                    };
                    // Several wakes in a row are one sync.
                    while let Ok(cmd) = woken.try_recv() {
                        if let Cmd::SyncThen(a) = cmd {
                            acks.push(a);
                            sync = true;
                            continue;
                        }
                        if let Cmd::Back = cmd {
                            back = true;
                            continue;
                        }
                        sync |= Self::run(
                            cmd,
                            &vault,
                            &mut asking,
                            &mut answerer,
                            &mut opened,
                            &watched,
                            &events,
                        );
                    }
                    let Some(vault) = vault.get() else {
                        continue;
                    };
                    if asking.is_none() {
                        told = None;
                    }
                    if let Some((ask, at, backend)) = &mut asking {
                        let state = transact(backend.as_ref(), |b| ask.step(&vault, b));
                        // Over once in, refused or expired, or when the keys sent
                        // are no good; a folder that cannot be read is tried again.
                        let done = matches!(
                            state,
                            Ok(AskState::Joined | AskState::Refused | AskState::Expired)
                                | Err(shellwing_vault::Error::Pairing(_))
                        );
                        if matches!(state, Ok(AskState::Joined)) {
                            if let Ok(mut f) = watched.lock() {
                                *f = Some(at.clone());
                            }
                            sync = true;
                        }
                        // Told again only when it changed.
                        let event = match state {
                            Ok(s) if told.as_ref() == Some(&s) => None,
                            Ok(s) => {
                                told = Some(s.clone());
                                Some(SyncEvent::Asking(s))
                            }
                            Err(e) => Some(SyncEvent::PairingFailed(e.to_string())),
                        };
                        if let Some(event) = event
                            && events.send_blocking(event).is_err()
                        {
                            return;
                        }
                        if done {
                            asking = None;
                        }
                    }
                    let Some(place) = watched.lock().ok().and_then(|f| f.clone()) else {
                        joins = None;
                        // Not syncing: nothing kept open, nothing watched.
                        opened.0 = None;
                        continue;
                    };
                    if pausing.load(std::sync::atomic::Ordering::SeqCst) {
                        continue;
                    }
                    let store = match opened.get(&place, &vault) {
                        Ok(b) => {
                            opened.watch(&changed);
                            b
                        }
                        Err(e) => {
                            if events
                                .send_blocking(SyncEvent::Failed(e.to_string()))
                                .is_err()
                            {
                                return;
                            }
                            continue;
                        }
                    };
                    let store = store.as_ref();
                    let due = last_sync.is_none_or(|t| t.elapsed() >= EVERY);
                    let back = back && back_syncs(last_sync_wall, SystemTime::now());
                    // A place that said it is busy is let be: only what was
                    // asked for (a change here, Sync now) reaches it.
                    let quiet = busy.is_some_and(|(until, _)| Instant::now() < until);
                    if quiet && !sync && !pairing {
                        continue;
                    }
                    // A place that can say cheaply whether another device
                    // changed anything is asked first, also before the
                    // minute's sync, whose listing then takes that answer:
                    // one small request. Nothing new between the minute's
                    // syncs, nothing more is done (pairing's look waits for
                    // the minute, as it did).
                    let in_use = using.load(std::sync::atomic::Ordering::Relaxed);
                    if opened.looks() && !pairing && !quiet && (in_use || sync || due || back) {
                        match store.has_changes() {
                            Some(Ok(changed)) => {
                                busy = None;
                                busy_wall = None;
                                sync |= changed;
                            }
                            Some(Err(e)) if e.kind() == std::io::ErrorKind::ResourceBusy => {
                                let spell =
                                    busy.map_or(BUSY_FIRST, |(_, was)| (was * 2).min(BUSY_MOST));
                                busy = Some((Instant::now() + spell, spell));
                                busy_wall = Some(SystemTime::now() + spell);
                                if !sync {
                                    continue;
                                }
                            }
                            // It could not tell: the sync, when due, says why.
                            Some(Err(_)) => {}
                            None => {
                                if let Some(o) = &mut opened.0 {
                                    o.looks = false;
                                }
                            }
                        }
                    }
                    if !sync && !due && !back && !pairing {
                        continue;
                    }
                    match transact(store, |b| answerer.poll(&vault, b)) {
                        Ok(ready) if ready != offered => {
                            offered = ready.clone();
                            if events.send_blocking(SyncEvent::Requests(ready)).is_err() {
                                return;
                            }
                        }
                        Ok(_) => {}
                        Err(e) => {
                            let _ = events.send_blocking(SyncEvent::PairingFailed(e.to_string()));
                        }
                    }
                    if !sync && !due && !back {
                        continue;
                    }
                    last_sync = Some(Instant::now());
                    last_sync_wall = Some(SystemTime::now());
                    if events.send_blocking(SyncEvent::Started).is_err() {
                        return;
                    }
                    let now_held = holding.lock().map(|h| h.clone()).unwrap_or_default();
                    let event = sync_once(&vault, &place, store, config.as_ref(), &now_held);
                    // A secret the backend renewed meanwhile (OneDrive, iCloud), kept.
                    opened.keep_renewed(&vault);
                    let event = match event {
                        SyncEvent::Done(r) => {
                            synced_at = Some(place.clone());
                            SyncEvent::Done(r)
                        }
                        // Synced there before, and another vault is there
                        // now: started over from another device. Stopped
                        // here, so nothing more is tried there.
                        SyncEvent::Replaced(_) if synced_at.as_ref() == Some(&place) => {
                            synced_at = None;
                            if let Ok(mut w) = watched.lock() {
                                *w = None;
                            }
                            SyncEvent::Replaced(place.clone())
                        }
                        // Another vault from the first (a folder set by
                        // hand): to join, as before.
                        SyncEvent::Replaced(_) => {
                            SyncEvent::Failed(shellwing_vault::Error::OtherVault.to_string())
                        }
                        e => e,
                    };
                    if events.send_blocking(event).is_err() {
                        return;
                    }
                    if let Ok(now) = vault.passphrase_joins(store)
                        && joins != Some(now)
                    {
                        joins = Some(now);
                        if events
                            .send_blocking(SyncEvent::PassphraseJoins(now))
                            .is_err()
                        {
                            return;
                        }
                    }
                }
            });
        if let Err(e) = spawned {
            eprintln!("cannot start syncing: {e}");
        }
        SyncWorker {
            wake,
            place,
            held,
            paused,
            in_use,
        }
    }

    /// Stops syncing, and reaching the place, until unpaused; syncs at once
    /// when unpaused. The place is kept.
    pub fn pause(&self, on: bool) {
        let was = self.paused.swap(on, std::sync::atomic::Ordering::SeqCst);
        if was && !on {
            self.now();
        }
    }

    pub fn is_paused(&self) -> bool {
        self.paused.load(std::sync::atomic::Ordering::SeqCst)
    }

    /// Syncs with `place` from now on (None: stops), starting right away.
    pub fn set_place(&self, place: Option<SyncPlace>) {
        let changed = self
            .place
            .lock()
            .map(|mut f| {
                let changed = *f != place;
                *f = place;
                changed
            })
            .unwrap_or(false);
        if changed {
            self.now();
        }
    }

    pub fn place(&self) -> Option<SyncPlace> {
        self.place.lock().ok().and_then(|f| f.clone())
    }

    pub fn now(&self) {
        let _ = self.wake.send(Cmd::Sync);
    }

    /// The app came back to the front (a phone's app from the background,
    /// the desktop's window focused again): a sync, unless one ran in the
    /// last few seconds. Changes made elsewhere meanwhile show at once,
    /// whatever a push did or did not tell.
    pub fn came_back(&self) {
        self.in_use
            .store(true, std::sync::atomic::Ordering::Relaxed);
        let _ = self.wake.send(Cmd::Back);
    }

    /// The app went away (to the background, the desktop's window no longer
    /// focused): the place is no longer looked at between syncs, only synced
    /// every minute.
    pub fn went_away(&self) {
        self.in_use
            .store(false, std::sync::atomic::Ordering::Relaxed);
    }

    /// Leaves record `id` out of syncs (a note open in its window).
    pub fn hold(&self, id: &str) {
        if let Ok(mut h) = self.held.lock() {
            h.insert(id.to_string());
        }
    }

    /// Whether record `id` is held: a note open in its window.
    pub fn is_held(&self, id: &str) -> bool {
        self.held.lock().is_ok_and(|h| h.contains(id))
    }

    /// Lets record `id` sync again; at once when it `changed` meanwhile.
    pub fn release(&self, id: &str, changed: bool) {
        if let Ok(mut h) = self.held.lock() {
            h.remove(id);
        }
        if changed {
            self.now();
        }
    }

    /// Asks for a sync and waits for it to be over, `most` at the longest
    /// (quitting: the last edits go out first). False when it took longer.
    pub fn sync_and_wait(&self, most: Duration) -> bool {
        let (tx, rx) = mpsc::channel();
        if self.wake.send(Cmd::SyncThen(tx)).is_err() {
            return true;
        }
        rx.recv_timeout(most).is_ok()
    }

    /// Asks to join the vault at `place` from a device that syncs it; how it
    /// goes comes as [`SyncEvent::Asking`].
    pub fn ask_to_join(&self, place: SyncPlace) {
        let _ = self.wake.send(Cmd::Ask(place));
    }

    pub fn cancel_ask(&self) {
        let _ = self.wake.send(Cmd::CancelAsk);
    }

    /// Lets the device of request `id` in.
    pub fn approve(&self, id: String) {
        let _ = self.wake.send(Cmd::Approve(id));
    }

    pub fn refuse(&self, id: String) {
        let _ = self.wake.send(Cmd::Refuse(id));
    }

    /// Carries out a command on the sync thread; whether a sync should follow.
    fn run(
        cmd: Cmd,
        vault: &VaultSlot,
        asking: &mut Option<(Ask, SyncPlace, Arc<dyn Backend>)>,
        answerer: &mut Answerer,
        opened: &mut Opened,
        watched: &Mutex<Option<SyncPlace>>,
        events: &async_channel::Sender<SyncEvent>,
    ) -> bool {
        let fail = |e: shellwing_vault::Error| {
            let _ = events.send_blocking(SyncEvent::PairingFailed(e.to_string()));
            false
        };
        // The place synced now, opened.
        let mut current = |vault: &Vault| {
            let place = watched.lock().ok().and_then(|f| f.clone())?;
            opened.get(&place, vault).ok()
        };
        match cmd {
            // (Taken before run, with its word back.)
            Cmd::Sync | Cmd::SyncThen(_) => true,
            // (Taken before run: it depends on the last sync.)
            Cmd::Back => false,
            Cmd::Ask(place) => {
                if let Some((old, _, at)) = asking.take() {
                    let _ = transact(at.as_ref(), |b| old.cancel(b));
                }
                let Some(v) = vault.get() else {
                    return false;
                };
                let backend = match open(&place, &v) {
                    Ok(b) => b,
                    Err(e) => return fail(e),
                };
                match transact(backend.as_ref(), |b| Ask::new(b, &device_name())) {
                    Ok(ask) => *asking = Some((ask, place, backend)),
                    Err(e) => return fail(e),
                }
                false
            }
            Cmd::CancelAsk => {
                if let Some((ask, _, at)) = asking.take() {
                    let _ = transact(at.as_ref(), |b| ask.cancel(b));
                }
                false
            }
            Cmd::Approve(id) => {
                let Some(v) = vault.get() else {
                    return false;
                };
                let Some(store) = current(&v) else {
                    return false;
                };
                match transact(store.as_ref(), |b| answerer.approve(&v, b, &id)) {
                    Ok(()) => false,
                    Err(e) => fail(e),
                }
            }
            Cmd::Refuse(id) => {
                let Some(v) = vault.get() else {
                    return false;
                };
                let Some(store) = current(&v) else {
                    return false;
                };
                match transact(store.as_ref(), |b| answerer.refuse(b, &id)) {
                    Ok(()) => false,
                    Err(e) => fail(e),
                }
            }
        }
    }
}

/// One round: records the edits made in the files, syncs, and writes the
/// merged result back into them.
fn sync_once(
    vault: &Vault,
    place: &SyncPlace,
    store: &dyn Backend,
    config: Option<&Store>,
    held: &BTreeSet<String>,
) -> SyncEvent {
    // A folder set by hand in config.toml starts empty: begin
    // there (the recovery key can be shown from the palette).
    let started = transact(store, |b| match vault.folder_state(b)? {
        FolderState::Empty => vault.start_sync(b).map(|_| ()),
        _ => Ok(()),
    });
    // Hosts problems (a broken hosts.toml) do not stop secrets from syncing.
    let hosts_problem = config.and_then(|c| record_hosts(c, vault).err());
    let settings = config.filter(|c| c.settings().is_ok_and(|s| s.sync.settings));
    // A device whose settings have never synced takes the
    // others' first: recording its own now would stamp them
    // newer than the ones it has not seen yet.
    let settings_known = settings.is_some_and(|_| has_settings(vault));
    let settings_problem = settings
        .filter(|_| settings_known)
        .and_then(|c| record_settings(c, vault).err());
    let synced = started.and_then(|()| vault.sync_holding(store, held));
    let written = match (&synced, config) {
        (Ok(_), Some(c)) if hosts_problem.is_none() => write_hosts(c, vault).err(),
        _ => None,
    };
    let settings_written = match (&synced, settings) {
        (Ok(_), Some(c)) if settings_problem.is_none() => {
            let joined = write_settings(c, vault, !settings_known);
            // Its own settings go out now, merged with the others'.
            if joined.as_ref().is_ok_and(|&new| new) {
                let _ = vault.sync_holding(store, held);
            }
            joined.err()
        }
        _ => None,
    };
    let mut synced = synced;
    if synced.is_ok() && store.takes_identity() {
        // Not a failed sync: collections need it, and say so; it goes again
        // at the next one.
        let published = publish_identity(vault, store, held);
        // The collections beside the personal space, each on its own: one
        // that fails is in the report, and the personal space synced anyway.
        if published.is_ok()
            && let Some(host) = store.collections()
            && let Ok(outcomes) = vault.sync_collections(host)
            && let Ok(report) = synced.as_mut()
        {
            report.collections = outcomes;
        }
    }
    let hosts_problem = hosts_problem.or(settings_problem);
    let written = written.or(settings_written);
    match (synced, hosts_problem.or(written)) {
        (Ok(_), Some(p)) => SyncEvent::Failed(p),
        (Ok(r), None) => SyncEvent::Done(r),
        // Whether it was this device's place is the worker's to say.
        (Err(shellwing_vault::Error::OtherVault), _) => SyncEvent::Replaced(place.clone()),
        (Err(e), _) => SyncEvent::Failed(e.to_string()),
    }
}

/// Publishes the person's identity, made now if no device of theirs has one.
/// After syncing, so that one another device made is taken, not a second.
fn publish_identity(
    vault: &Vault,
    store: &dyn Backend,
    held: &BTreeSet<String>,
) -> shellwing_vault::Result<()> {
    let made = vault.identity()?.is_none();
    let identity = vault.ensure_identity()?;
    if made {
        vault.sync_holding(store, held)?;
    }
    Ok(store.publish_identity(&identity.public())?)
}

/// Records edits made in hosts.toml since the last sync.
fn record_hosts(store: &Store, vault: &Vault) -> Result<(), String> {
    let file_exists = store.dir().join("hosts.toml").exists();
    store
        .assign_host_ids()
        .map_err(|e| tr!("hosts not synced: {e}", e = e.to_string()))?;
    let hosts = store
        .hosts()
        .map_err(|e| tr!("hosts not synced: {e}", e = e.to_string()))?;
    let err = |e: shellwing_vault::Error| tr!("hosts not synced: {e}", e = e.to_string());
    let mut present = BTreeSet::new();
    let mut kept_here = BTreeSet::new();
    for h in &hosts.hosts {
        let Some(id) = &h.id else { continue };
        if h.local_only {
            kept_here.insert(id.clone());
            continue;
        }
        present.insert(id.clone());
        // Deleted on another device: the write-back removes it here.
        if !vault.is_deleted(id).map_err(err)? {
            vault
                .update(id, "host", &h.name, &h.sync_fields())
                .map_err(err)?;
        }
    }
    for g in &hosts.groups {
        let Some(id) = &g.id else { continue };
        present.insert(id.clone());
        if !vault.is_deleted(id).map_err(err)? {
            vault
                .update(id, "group", &g.name, &g.sync_fields())
                .map_err(err)?;
        }
    }
    // A host gone from the file was deleted here; a missing file is not taken
    // to mean every host was (it is written again instead).
    if file_exists {
        for kind in ["host", "group"] {
            for (id, _) in vault.entries(kind).map_err(err)? {
                if !present.contains(&id) && !kept_here.contains(&id) {
                    vault.delete(&id).map_err(err)?;
                }
            }
        }
    }
    Ok(())
}

fn has_settings(vault: &Vault) -> bool {
    vault
        .entries("settings")
        .is_ok_and(|e| e.iter().any(|(id, _)| id == SETTINGS_ID))
}

/// Records the synced settings config.toml has now.
fn record_settings(store: &Store, vault: &Vault) -> Result<(), String> {
    let fields = store
        .synced_settings()
        .map_err(|e| tr!("settings not synced: {e}", e = e.to_string()))?;
    vault
        .update(SETTINGS_ID, "settings", "Settings", &fields)
        .map_err(|e| tr!("settings not synced: {e}", e = e.to_string()))?;
    Ok(())
}

/// Writes the merged settings into config.toml. The first time (`first`),
/// the others' are taken where they set a value and this device's kept
/// where they set none, then recorded, to go out: whether that happened.
fn write_settings(store: &Store, vault: &Vault, first: bool) -> Result<bool, String> {
    let err = |e: String| tr!("settings not written: {e}", e = e);
    let theirs = vault
        .entries("settings")
        .map_err(|e| err(e.to_string()))?
        .into_iter()
        .find(|(id, _)| id == SETTINGS_ID)
        .map(|(_, f)| f);
    let fields = match (theirs, first) {
        (Some(theirs), false) => theirs,
        (Some(theirs), true) => {
            let mut mine = store.synced_settings().map_err(|e| err(e.to_string()))?;
            mine.extend(theirs);
            mine
        }
        // Nobody's yet: this device's are the first.
        (None, _) => {
            record_settings(store, vault)?;
            return Ok(true);
        }
    };
    store
        .apply_synced_settings(&fields)
        .map_err(|e| err(e.to_string()))?;
    if first {
        record_settings(store, vault)?;
    }
    Ok(first)
}

/// Writes the merged hosts and groups back into hosts.toml.
fn write_hosts(store: &Store, vault: &Vault) -> Result<(), String> {
    let err = |e: shellwing_vault::Error| tr!("hosts not written: {e}", e = e.to_string());
    let hosts = vault.entries("host").map_err(err)?;
    let groups = vault.entries("group").map_err(err)?;
    store
        .apply_synced_hosts(&hosts, &groups)
        .map_err(|e| tr!("hosts not written: {e}", e = e.to_string()))
}

#[cfg(test)]
mod tests {
    use super::*;
    use shellwing_vault::{Folder, MemoryKeys};
    use std::path::PathBuf;

    /// The backends the worker opens in these tests, by the folder place
    /// that stands for each.
    static BACKENDS: Mutex<Vec<(PathBuf, Arc<dyn Backend>)>> = Mutex::new(Vec::new());

    /// The backend a test gave for `place`, opened in its stead.
    pub(super) fn backend_for(place: &SyncPlace) -> Option<Arc<dyn Backend>> {
        let SyncPlace::Folder(path) = place else {
            return None;
        };
        BACKENDS
            .lock()
            .ok()?
            .iter()
            .find(|(p, _)| p == path)
            .map(|(_, b)| b.clone())
    }

    /// What a [`Looking`] place says when asked whether it changed.
    #[derive(Clone, Copy, PartialEq, Debug)]
    enum Says {
        Nothing,
        /// Once; nothing after.
        Changed,
        Busy,
        /// It cannot tell (`None`), as a folder on a phone.
        Cannot,
    }

    /// A folder that says what it is told when asked whether it changed,
    /// and keeps when it was asked.
    struct Looking {
        folder: Folder,
        says: Mutex<Says>,
        asked: Mutex<Vec<Instant>>,
        /// Telling at once as this says (a WebSocket's connection), for a
        /// place that tells; none, one that cannot.
        live: Option<Arc<std::sync::atomic::AtomicBool>>,
    }

    impl Looking {
        fn say(&self, says: Says) {
            *self.says.lock().expect("says") = says;
        }
        fn asked(&self) -> Vec<Instant> {
            self.asked.lock().expect("asked").clone()
        }
    }

    impl Backend for Looking {
        fn list(&self, dir: &str) -> std::io::Result<Vec<String>> {
            self.folder.list(dir)
        }
        fn read(&self, name: &str) -> std::io::Result<Option<Vec<u8>>> {
            self.folder.read(name)
        }
        fn write(&self, name: &str, data: &[u8]) -> std::io::Result<()> {
            self.folder.write(name, data)
        }
        fn remove(&self, name: &str) -> std::io::Result<()> {
            self.folder.remove(name)
        }
        fn watch(&self, _changed: shellwing_vault::Changed) -> Option<shellwing_vault::Watching> {
            self.live.clone().map(shellwing_vault::Watching::on)
        }
        fn has_changes(&self) -> Option<std::io::Result<bool>> {
            if self.live.is_some() {
                return None;
            }
            self.asked.lock().expect("asked").push(Instant::now());
            let mut says = self.says.lock().expect("says");
            match *says {
                Says::Nothing => Some(Ok(false)),
                Says::Changed => {
                    *says = Says::Nothing;
                    Some(Ok(true))
                }
                Says::Busy => Some(Err(std::io::Error::new(
                    std::io::ErrorKind::ResourceBusy,
                    "busy",
                ))),
                Says::Cannot => None,
            }
        }
    }

    /// A worker syncing with a [`Looking`] place, its first sync over.
    struct Run {
        worker: SyncWorker,
        events: async_channel::Receiver<SyncEvent>,
        place: Arc<Looking>,
        dir: PathBuf,
        /// How the worker last said this device hears of changes.
        heard: Mutex<Option<Hearing>>,
    }

    impl Run {
        fn start(name: &str, says: Says) -> Run {
            Run::start_with(name, says, None)
        }

        fn start_with(
            name: &str,
            says: Says,
            live: Option<Arc<std::sync::atomic::AtomicBool>>,
        ) -> Run {
            let dir =
                std::env::temp_dir().join(format!("shellwing-looks-{name}-{}", std::process::id()));
            let _ = std::fs::remove_dir_all(&dir);
            std::fs::create_dir_all(dir.join("place")).expect("dir");
            let place = Arc::new(Looking {
                folder: Folder::new(&dir.join("place")),
                says: Mutex::new(says),
                asked: Mutex::default(),
                live,
            });
            BACKENDS
                .lock()
                .expect("backends")
                .push((dir.join("place"), place.clone()));
            let slot = VaultSlot::open_with(dir.join("vault.db"), MemoryKeys::default());
            let (tx, events) = async_channel::unbounded();
            let worker = SyncWorker::start(slot, None, tx);
            worker.set_place(Some(SyncPlace::Folder(dir.join("place"))));
            let run = Run {
                heard: Mutex::default(),
                worker,
                events,
                place,
                dir,
            };
            assert_eq!(run.syncs(Duration::from_secs(10), 1), 1, "the first sync");
            run
        }

        /// How many syncs ended within `within`; stops early at `enough`.
        fn syncs(&self, within: Duration, enough: usize) -> usize {
            let end = Instant::now() + within;
            let mut ended = 0;
            while Instant::now() < end && ended < enough {
                match self.events.try_recv() {
                    Ok(SyncEvent::Done(_) | SyncEvent::Failed(_)) => ended += 1,
                    Ok(SyncEvent::Hearing(h)) => *self.heard.lock().expect("heard") = h,
                    Ok(_) => {}
                    Err(_) => std::thread::sleep(Duration::from_millis(10)),
                }
            }
            ended
        }

        /// Waits up to 5 s for the worker to say it hears as `want`.
        fn hears(&self, want: &dyn Fn(&Hearing) -> bool) -> Option<Hearing> {
            let end = Instant::now() + Duration::from_secs(5);
            loop {
                let now = self.heard.lock().expect("heard").clone();
                if now.as_ref().is_some_and(want) || Instant::now() >= end {
                    return now;
                }
                self.syncs(Duration::from_millis(50), usize::MAX);
            }
        }

        /// How many times the place was asked within `within`.
        fn asked_within(&self, within: Duration) -> usize {
            let before = self.place.asked().len();
            std::thread::sleep(within);
            self.place.asked().len() - before
        }
    }

    impl Drop for Run {
        fn drop(&mut self) {
            self.worker.set_place(None);
            let _ = std::fs::remove_dir_all(&self.dir);
        }
    }

    #[test]
    fn how_changes_reach_this_device_is_said() {
        let now = SystemTime::now();
        assert_eq!(Hearing::AtOnce.said(now), "changes arrive at once");
        assert_eq!(
            Hearing::Looking.said(now),
            "checked every 30 seconds while open"
        );
        assert_eq!(Hearing::EveryMinute.said(now), "checked every minute");
        let busy = |s: u64| Hearing::Busy(now + Duration::from_secs(s)).said(now);
        assert_eq!(busy(30), "busy; checked again in 1 minute");
        assert_eq!(busy(150), "busy; checked again in 3 minutes");
    }

    #[test]
    fn the_worker_says_how_it_hears_of_changes() {
        // A place that is asked: every 30 seconds while open.
        let run = Run::start("hears-looks", Says::Nothing);
        assert_eq!(
            run.hears(&|h| *h == Hearing::Looking),
            Some(Hearing::Looking)
        );
        // Busy: until when.
        run.place.say(Says::Busy);
        let busy = run.hears(&|h| matches!(h, Hearing::Busy(_)));
        assert!(matches!(busy, Some(Hearing::Busy(_))), "{busy:?}");
        drop(run);

        // One that can neither tell nor be asked: every minute.
        let run = Run::start("hears-minute", Says::Cannot);
        let h = run.hears(&|h| *h == Hearing::EveryMinute);
        assert_eq!(h, Some(Hearing::EveryMinute));
        drop(run);

        // One that tells: connecting, then at once, then connecting again
        // when the connection drops.
        let live = Arc::new(std::sync::atomic::AtomicBool::new(false));
        let run = Run::start_with("hears-told", Says::Cannot, Some(live.clone()));
        assert_eq!(
            run.hears(&|h| *h == Hearing::Connecting),
            Some(Hearing::Connecting)
        );
        live.store(true, std::sync::atomic::Ordering::Relaxed);
        assert_eq!(run.hears(&|h| *h == Hearing::AtOnce), Some(Hearing::AtOnce));
        live.store(false, std::sync::atomic::Ordering::Relaxed);
        // Said within a minute, at the minute's wake at the latest.
        run.worker.now();
        assert_eq!(
            run.hears(&|h| *h == Hearing::Connecting),
            Some(Hearing::Connecting)
        );

        // Syncing nowhere: nothing to say.
        run.worker.set_place(None);
        let end = Instant::now() + Duration::from_secs(5);
        while run.heard.lock().expect("heard").is_some() && Instant::now() < end {
            run.syncs(Duration::from_millis(50), usize::MAX);
        }
        assert_eq!(*run.heard.lock().expect("heard"), None);
    }

    #[test]
    fn a_place_that_can_tell_is_asked_often_and_synced_only_on_a_change() {
        let run = Run::start("change", Says::Nothing);
        // Asked every LOOK (200 ms here), with no sync.
        let asked = run.asked_within(Duration::from_millis(1100));
        assert!((3..=7).contains(&asked), "asked {asked} times");
        assert_eq!(run.syncs(Duration::from_millis(300), 1), 0, "nothing new");
        // Another device changed something: a sync, then quiet again.
        run.place.say(Says::Changed);
        assert_eq!(run.syncs(Duration::from_secs(2), 1), 1, "the change");
        assert_eq!(run.syncs(Duration::from_millis(800), 1), 0, "once");
    }

    #[test]
    fn a_place_is_not_asked_while_the_app_is_away() {
        let run = Run::start("away", Says::Nothing);
        run.worker.went_away();
        std::thread::sleep(LOOK * 2);
        assert_eq!(run.asked_within(Duration::from_millis(1000)), 0, "away");
        // Back: asked again (and no sync, one having just run).
        run.worker.came_back();
        assert!(run.asked_within(Duration::from_millis(1000)) >= 3, "back");
        assert_eq!(run.syncs(Duration::from_millis(300), 1), 0);
    }

    #[test]
    fn a_place_that_cannot_tell_is_asked_once() {
        let run = Run::start("cannot", Says::Cannot);
        std::thread::sleep(LOOK * 3);
        assert_eq!(run.asked_within(Duration::from_millis(1000)), 0);
        assert!(
            run.place.asked().len() <= 2,
            "asked {:?}",
            run.place.asked()
        );
    }

    #[test]
    fn a_busy_place_is_let_be_longer_each_time_and_a_change_here_still_goes() {
        let run = Run::start("busy", Says::Nothing);
        run.place.say(Says::Busy);
        let set = Instant::now();
        std::thread::sleep(BUSY_FIRST + BUSY_MOST + LOOK * 3);
        let asked: Vec<Duration> = run
            .place
            .asked()
            .into_iter()
            .filter(|t| *t >= set)
            .map(|t| t - set)
            .collect();
        // Busy at the first look; then 1 s let be; busy again; then 2 s.
        assert!(asked.len() >= 3, "asked at {asked:?}");
        let gap = |i: usize| asked[i + 1] - asked[i];
        assert!(gap(0) >= BUSY_FIRST, "let be {:?}", gap(0));
        assert!(gap(1) >= BUSY_MOST, "longer {:?}", gap(1));
        // Meanwhile, a change here goes all the same.
        run.worker.now();
        assert_eq!(run.syncs(Duration::from_secs(2), 1), 1, "Sync now");
        // Well again: asked as before.
        run.place.say(Says::Nothing);
        std::thread::sleep(BUSY_MOST + LOOK);
        assert!(
            run.asked_within(Duration::from_millis(1000)) >= 3,
            "well again"
        );
    }

    /// Coming back syncs, unless a sync ran in the last few seconds; a clock
    /// set back since does not hold it off.
    #[test]
    fn coming_back_syncs_unless_one_just_ran() {
        let now = SystemTime::now();
        assert!(back_syncs(None, now), "never synced");
        assert!(!back_syncs(Some(now - Duration::from_secs(3)), now));
        assert!(back_syncs(Some(now - BACK_GAP), now));
        assert!(back_syncs(Some(now - Duration::from_secs(3600)), now));
        assert!(
            back_syncs(Some(now + Duration::from_secs(60)), now),
            "the clock went back"
        );
    }

    /// The worker itself: coming back just after a sync does not sync again,
    /// while Sync now does.
    #[test]
    fn the_worker_does_not_sync_again_on_coming_back_at_once() {
        let dir = std::env::temp_dir().join(format!("shellwing-back-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(dir.join("place")).expect("dir");
        let slot = VaultSlot::open_with(dir.join("vault.db"), MemoryKeys::default());
        let (tx, rx) = async_channel::unbounded();
        let worker = SyncWorker::start(slot, None, tx);
        worker.set_place(Some(SyncPlace::Folder(dir.join("place"))));
        // Each sync starts, then ends one way or the other.
        let round = |within: Duration| -> bool {
            let end = Instant::now() + within;
            let mut started = false;
            while Instant::now() < end {
                match rx.try_recv() {
                    Ok(SyncEvent::Started) => started = true,
                    Ok(SyncEvent::Done(_) | SyncEvent::Failed(_)) if started => return true,
                    Ok(_) => {}
                    Err(_) => std::thread::sleep(Duration::from_millis(20)),
                }
            }
            started
        };
        assert!(round(Duration::from_secs(10)), "the first sync");
        worker.came_back();
        assert!(!round(Duration::from_millis(700)), "just synced: not again");
        worker.now();
        assert!(round(Duration::from_secs(10)), "Sync now still syncs");
        let _ = std::fs::remove_dir_all(&dir);
    }

    /// OneDrive's backend renewed its refresh token: kept as the place's
    /// secret, the backend left open; not over one signed in with since.
    #[test]
    fn a_renewed_onedrive_token_is_kept() {
        let dir = std::env::temp_dir().join(format!("shellwing-renewed-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).expect("dir");
        let keys = MemoryKeys::default();
        let vault = Vault::open(&dir.join("vault.db"), &keys).expect("vault");
        let place = |token: &str| Place::OneDrive {
            account: "me@example.com".into(),
            account_id: "acct".into(),
            refresh_token: token.into(),
        };
        let opened_with = |token: &str, now: &str| {
            Opened(Some(OpenedPlace {
                place: place(token),
                backend: Arc::new(Folder::new(&dir.join("shared"))),
                token: Some(shellwing_remote::Token::new(now)),
                watching: None,
                watched: false,
                looks: true,
            }))
        };
        let secret = |v: &Vault| {
            v.device_secret(PLACE_SECRET)
                .expect("read")
                .map(|s| s.to_string())
        };

        vault
            .set_device_secret(PLACE_SECRET, Some("first"))
            .expect("keep");
        let mut opened = opened_with("first", "renewed");
        opened.keep_renewed(&vault);
        assert_eq!(secret(&vault).as_deref(), Some("renewed"));
        let synced = SyncPlace::OneDrive(shellwing_config::OneDriveSync {
            account: "me@example.com".into(),
            account_id: "acct".into(),
        });
        let before = opened.0.as_ref().map(|o| o.backend.clone()).expect("open");
        let now = opened.get(&synced, &vault).expect("get");
        assert!(Arc::ptr_eq(&before, &now), "left open");

        // Signed in again since: that token stays, and opens anew.
        vault
            .set_device_secret(PLACE_SECRET, Some("signed-in-again"))
            .expect("keep");
        let mut opened = opened_with("renewed", "renewed-again");
        opened.keep_renewed(&vault);
        assert_eq!(secret(&vault).as_deref(), Some("signed-in-again"));
        let _ = std::fs::remove_dir_all(&dir);
    }

    struct Device {
        store: Store,
        vault: Vault,
        _keys: MemoryKeys,
    }

    impl Device {
        fn new(root: &std::path::Path, name: &str, hosts: &str) -> Device {
            let dir = root.join(name);
            std::fs::create_dir_all(&dir).expect("dir");
            std::fs::write(dir.join("hosts.toml"), hosts).expect("hosts");
            let keys = MemoryKeys::default();
            let vault = Vault::open(&dir.join("vault.db"), &keys).expect("vault");
            Device {
                store: Store::new(dir),
                vault,
                _keys: keys,
            }
        }

        /// One round, as the worker does it.
        fn sync(&self, folder: &Folder) {
            let place = SyncPlace::Folder(std::path::PathBuf::new());
            match sync_once(
                &self.vault,
                &place,
                folder,
                Some(&self.store),
                &BTreeSet::new(),
            ) {
                SyncEvent::Done(_) => {}
                SyncEvent::Failed(e) => panic!("sync: {e}"),
                _ => panic!("not a sync"),
            }
        }

        fn config(&self) -> String {
            std::fs::read_to_string(self.store.dir().join("config.toml")).unwrap_or_default()
        }

        fn set_config(&self, text: &str) {
            std::fs::write(self.store.dir().join("config.toml"), text).expect("config");
        }

        fn hosts(&self) -> shellwing_config::Hosts {
            self.store.hosts().expect("hosts")
        }

        fn edit(&self, from: &str, to: &str) {
            let path = self.store.dir().join("hosts.toml");
            let text = std::fs::read_to_string(&path).expect("read");
            assert!(text.contains(from), "{from:?} in\n{text}");
            std::fs::write(&path, text.replacen(from, to, 1)).expect("write");
        }
    }

    /// A folder that takes identities, as a shellwing server does.
    struct Publishing {
        folder: Folder,
        published: Mutex<Vec<shellwing_vault::PublicIdentity>>,
    }

    impl Backend for Publishing {
        fn list(&self, dir: &str) -> std::io::Result<Vec<String>> {
            self.folder.list(dir)
        }
        fn read(&self, name: &str) -> std::io::Result<Option<Vec<u8>>> {
            self.folder.read(name)
        }
        fn write(&self, name: &str, data: &[u8]) -> std::io::Result<()> {
            self.folder.write(name, data)
        }
        fn remove(&self, name: &str) -> std::io::Result<()> {
            self.folder.remove(name)
        }
        fn takes_identity(&self) -> bool {
            true
        }
        fn publish_identity(
            &self,
            identity: &shellwing_vault::PublicIdentity,
        ) -> std::io::Result<()> {
            self.published.lock().expect("lock").push(identity.clone());
            Ok(())
        }
    }

    #[test]
    fn devices_of_one_person_publish_one_identity() {
        let root =
            std::env::temp_dir().join(format!("shellwing-identity-sync-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&root);
        let server = Publishing {
            folder: Folder::new(&root.join("sync")),
            published: Mutex::default(),
        };
        let a = Device::new(&root, "a", "");
        let b = Device::new(&root, "b", "");
        let here = SyncPlace::Folder(root.join("sync"));

        // Only a place that takes identities makes one.
        let elsewhere = Folder::new(&root.join("elsewhere"));
        b.sync(&elsewhere);
        assert!(b.vault.identity().expect("read").is_none());

        assert!(matches!(
            sync_once(&a.vault, &here, &server, None, &BTreeSet::new()),
            SyncEvent::Done(_)
        ));
        let made = a.vault.identity().expect("read").expect("made").public();
        let rk = a.vault.recovery_key().expect("rk").expect("started");
        b.vault.join(&server, &rk.to_string()).expect("join");
        assert!(matches!(
            sync_once(&b.vault, &here, &server, None, &BTreeSet::new()),
            SyncEvent::Done(_)
        ));
        assert_eq!(
            b.vault.identity().expect("read").expect("synced").public(),
            made,
            "the other device's, not a second"
        );
        assert_eq!(
            *server.published.lock().expect("lock"),
            vec![made.clone(), made]
        );
    }

    #[test]
    fn settings_travel_but_each_device_keeps_its_own() {
        let root =
            std::env::temp_dir().join(format!("shellwing-settings-sync-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&root);
        let folder = Folder::new(&root.join("sync"));
        let a = Device::new(&root, "a", "");
        a.set_config("[appearance]\ntheme = \"nord\"\nfont = { size = 16 }\n");
        a.sync(&folder);
        let rk = a.vault.recovery_key().expect("rk").expect("started");

        // The second device had its own theme and a UI font, and a shell of its own.
        let b = Device::new(&root, "b", "");
        b.set_config("# b's\n[appearance]\ntheme = \"dracula\"\nui_font = { size = 15 }\n\n[terminal]\nlocal_shell = \"fish\"\n");
        b.vault.join(&folder, &rk.to_string()).expect("join");
        b.sync(&folder);
        let bs = b.store.settings().expect("b");
        assert_eq!(
            bs.appearance.theme, "nord",
            "the synced ones win, the first time"
        );
        assert_eq!(bs.appearance.font.size, 16.0);
        assert_eq!(bs.appearance.ui_font.size, 15.0, "what only it set stays");
        assert_eq!(bs.terminal.local_shell.as_deref(), Some("fish"));
        assert!(
            b.config().starts_with("# b's"),
            "its file keeps its comments"
        );

        // And goes the other way; edits then travel both ways.
        a.sync(&folder);
        assert_eq!(a.store.settings().expect("a").appearance.ui_font.size, 15.0);
        assert!(
            a.store
                .settings()
                .expect("a")
                .terminal
                .local_shell
                .is_none(),
            "b's own shell stays on b"
        );
        a.set_config(&a.config().replace("\"nord\"", "\"tokyo-night\""));
        a.sync(&folder);
        b.sync(&folder);
        assert_eq!(
            b.store.settings().expect("b").appearance.theme,
            "tokyo-night"
        );

        // Turned off on a device, nothing more comes in.
        b.set_config(&format!("{}\n[sync]\nsettings = false\n", b.config()));
        a.set_config(&a.config().replace("\"tokyo-night\"", "\"nord\""));
        a.sync(&folder);
        b.sync(&folder);
        assert_eq!(
            b.store.settings().expect("b").appearance.theme,
            "tokyo-night"
        );
        let _ = std::fs::remove_dir_all(&root);
    }

    #[test]
    fn hosts_travel_between_devices_and_merge_by_field() {
        let root = std::env::temp_dir().join(format!("shellwing-hostsync-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&root);
        let folder = Folder::new(&root.join("shared"));
        let a = Device::new(
            &root,
            "a",
            "# A's hosts\n[[group]]\nname = \"Production\"\n\n[[host]]\nname = \"web\"\naddress = \"10.0.0.5\"\ngroup = \"Production\"\n\n[[host]]\nname = \"db\"\naddress = \"10.0.0.6\"\n",
        );
        let b = Device::new(
            &root,
            "b",
            "[[host]]\nname = \"nas\"\naddress = \"192.168.1.4\"\n\n[[host]]\nname = \"mine\"\naddress = \"127.0.0.1\"\nlocal_only = true\n",
        );
        let rk = a.vault.start_sync(&folder).expect("start").to_string();
        a.sync(&folder);
        b.vault.join(&folder, &rk).expect("join");
        b.sync(&folder);
        a.sync(&folder);
        let names = |d: &Device| {
            let mut n: Vec<String> = d.hosts().hosts.iter().map(|h| h.name.clone()).collect();
            n.sort();
            n
        };
        assert_eq!(
            names(&a),
            ["db", "nas", "web"],
            "local-only hosts stay home"
        );
        assert_eq!(names(&b), ["db", "mine", "nas", "web"]);
        assert_eq!(b.hosts().groups[0].name, "Production");
        assert!(
            std::fs::read_to_string(a.store.dir().join("hosts.toml"))
                .expect("read")
                .starts_with("# A's hosts"),
            "the comment stays"
        );

        // Both edit "web" offline, different fields: both edits survive.
        a.edit("address = \"10.0.0.5\"", "address = \"10.0.0.50\"");
        b.edit("name = \"web\"", "name = \"web\"\nuser = \"deploy\"");
        a.sync(&folder);
        b.sync(&folder);
        a.sync(&folder);
        for d in [&a, &b] {
            let hosts = d.hosts();
            let web = hosts.find("web").expect("web");
            assert_eq!(
                (web.address.as_str(), web.user.as_deref()),
                ("10.0.0.50", Some("deploy"))
            );
        }

        // A deletes db: gone from B too.
        let text = std::fs::read_to_string(a.store.dir().join("hosts.toml")).expect("read");
        let start = text.find("name = \"db\"").expect("db");
        let table = text[..start].rfind("[[host]]").expect("table");
        let end = text[start..]
            .find("[[host]]")
            .map_or(text.len(), |e| start + e);
        std::fs::write(
            a.store.dir().join("hosts.toml"),
            format!("{}{}", &text[..table], &text[end..]),
        )
        .expect("write");
        a.sync(&folder);
        b.sync(&folder);
        assert!(b.hosts().find("db").is_none());
        assert!(b.hosts().find("mine").is_some());
    }

    #[test]
    fn a_missing_hosts_file_is_written_again_not_taken_as_deleting_all() {
        let root =
            std::env::temp_dir().join(format!("shellwing-hostsync-gone-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&root);
        let folder = Folder::new(&root.join("shared"));
        let a = Device::new(
            &root,
            "a",
            "[[host]]\nname = \"web\"\naddress = \"10.0.0.5\"\n",
        );
        a.vault.start_sync(&folder).expect("start");
        a.sync(&folder);
        std::fs::remove_file(a.store.dir().join("hosts.toml")).expect("remove");
        a.sync(&folder);
        assert!(a.hosts().find("web").is_some());
    }
}
