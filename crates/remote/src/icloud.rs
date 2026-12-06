//! iCloud: the app's own zone in the person's CloudKit private database
//! (docs/design/sync.md, iCloud).
//!
//! **Who reaches it.** Only the app on an Apple device signed in to iCloud,
//! through the system: no sign-in of ours, no secret kept. The platform
//! gives a [`CloudStore`] ([`set_platform_store`]); without one (Windows,
//! Linux, Android) the place cannot be opened.
//!
//! **One record per file.** A record's name is the engine's path
//! (`records/<id>.sw`); its data is the file. A save is conditional on the
//! record's change tag, which CloudKit refuses when another device saved
//! first (`serverRecordChanged`), and a new record on its being absent.
//!
//! **Few round trips.** A request takes about half a second, so files are
//! not read one by one: the zone's changes feed gives whole records, kept
//! here by name. The feed is asked once a round (the engine's
//! [`Backend::refresh`] starts one; those within [`ROUND`] of the last ask
//! are one, as the worker's pairing look, folder check and sync are),
//! however many folders the round lists: a round with nothing new costs
//! that one call.
//!
//! **Told of changes.** The place asks iCloud to push a notice when the
//! private database changes ([`CloudStore::watch`]); the app hands it to
//! [`changed`], which wakes the sync and has it ask the feed again. Without
//! one (no network then, a simulator) the minute's sync finds the changes.

use std::collections::HashMap;
use std::io;
use std::sync::atomic::{AtomicBool, AtomicU64, Ordering};
use std::sync::{Arc, Mutex, MutexGuard};
use std::time::{Duration, Instant};

use shellwing_vault::Backend;

use crate::poisoned;

/// A file as the platform's store has it.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct File {
    pub name: String,
    pub version: Version,
    pub data: Vec<u8>,
}

/// Which save of a record a device saw: CloudKit's change tag, to compare,
/// and what the platform needs to save over exactly that one (CloudKit's
/// archived system fields), opaque here.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Version {
    pub tag: String,
    pub fields: Vec<u8>,
}

/// What changed in the zone since a token.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Changes {
    pub changed: Vec<File>,
    pub deleted: Vec<String>,
    /// Where the feed goes on from.
    pub token: Vec<u8>,
    /// More changes wait: ask again from `token`.
    pub more: bool,
}

/// What a save is conditional on.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Expect {
    /// Nothing: written over whatever is there.
    Any,
    /// That there is no such record yet.
    Absent,
    /// That the record is still this save of it.
    Version(Version),
}

/// One of the records [`CloudStore::save_all`] saves.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Save {
    pub name: String,
    pub data: Vec<u8>,
    pub expect: Expect,
}

/// Records saved in one request, at most: CloudKit takes 400 on Apple
/// devices, 200 through the web.
pub const BATCH: usize = 100;

/// The records' bytes saved in one request, at most (one bigger goes on its
/// own): CloudKit refuses a request too big.
pub const BATCH_BYTES: usize = 1_000_000;

/// What a save did.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Saved {
    /// Saved: the record's new version.
    Done(Version),
    /// Refused: another device saved it (or made it) first.
    Changed,
}

/// The person's CloudKit private database, as the platform reaches it
/// (iOS's CloudKit). Called off the main thread; each call may block on the
/// network.
pub trait CloudStore: Send + Sync {
    /// The signed-in account's id in the app's container; fails when no
    /// account is signed in.
    fn account(&self) -> io::Result<String>;
    /// The zone's changes since `token` (None: every record). `Ok(None)`:
    /// the token is too old; ask from nothing.
    fn changes(&self, token: Option<&[u8]>) -> io::Result<Option<Changes>>;
    fn save(&self, name: &str, data: &[u8], expect: &Expect) -> io::Result<Saved>;
    /// Saves several records, each as [`CloudStore::save`] would: an answer
    /// each, in order. At most [`BATCH`] of them, [`BATCH_BYTES`] in all
    /// (or one bigger). A store that saves many in one request does; the
    /// default saves them one after another.
    fn save_all(&self, files: &[Save]) -> io::Result<Vec<Saved>> {
        files
            .iter()
            .map(|f| self.save(&f.name, &f.data, &f.expect))
            .collect()
    }
    /// Removes the record; one already gone is fine.
    fn delete(&self, name: &str) -> io::Result<()>;
    /// Asks iCloud to tell this device when the database changes: a silent
    /// push, which the app hands to [`changed`]. Asked again until it works.
    fn watch(&self) -> io::Result<()> {
        Ok(())
    }
}

/// iCloud's notices that the database changed, counted: a feed asked before
/// the last one is not trusted to be fresh.
static HEARD: AtomicU64 = AtomicU64::new(0);

/// What a notice wakes: the sync worker.
type Listener = Arc<dyn Fn() + Send + Sync>;

static LISTENER: Mutex<Option<Listener>> = Mutex::new(None);

/// iCloud told the app that the private database changed (a push of the
/// subscription [`CloudStore::watch`] made): the next look asks the feed
/// again, and the sync is woken.
pub fn changed() {
    HEARD.fetch_add(1, Ordering::SeqCst);
    let listener = LISTENER.lock().ok().and_then(|l| l.clone());
    if let Some(wake) = listener {
        wake();
    }
}

/// What [`changed`] wakes: the sync worker sets it.
pub fn on_change(listener: Option<Listener>) {
    if let Ok(mut l) = LISTENER.lock() {
        *l = listener;
    }
}

static PLATFORM: Mutex<Option<Arc<dyn CloudStore>>> = Mutex::new(None);

/// Where [`ICloud`] reaches CloudKit: the app sets it at start.
pub fn set_platform_store(store: Option<Arc<dyn CloudStore>>) {
    if let Ok(mut s) = PLATFORM.lock() {
        *s = store;
    }
}

/// The platform's store, once the app set it.
pub fn platform_store() -> Option<Arc<dyn CloudStore>> {
    PLATFORM.lock().ok()?.clone()
}

/// Whether this app reaches iCloud: the place is offered only then.
pub fn offered() -> bool {
    platform_store().is_some()
}

/// Within this, outside a round (a listing or a read on its own), the feed
/// as last asked is trusted.
const FRESH: Duration = Duration::from_secs(2);

/// Rounds begun within this of the last ask of the feed are one round. What
/// another device saved meanwhile comes at the next; a save over it is
/// refused all the same.
const ROUND: Duration = Duration::from_secs(5);

#[derive(Default)]
struct State {
    /// Whose iCloud this is has been asked, once.
    checked: bool,
    /// iCloud pushes this device a notice when the database changes.
    watching: bool,
    /// [`HEARD`] when the feed was last asked.
    heard: u64,
    /// Where the feed goes on from; None: not listed yet.
    token: Option<Vec<u8>>,
    /// When the feed was last asked; None: ask it at the next look (a round
    /// began, or a save was refused).
    pulled: Option<Instant>,
    /// Every record in the zone, by name, as the feed last gave it.
    files: HashMap<String, File>,
    /// The version of what this device last read or wrote of each file:
    /// what a replace is conditional on. Not what the feed says since, which
    /// may be another device's save this one never read.
    seen: HashMap<String, Version>,
}

/// The backend of the app's zone in the person's iCloud.
pub struct ICloud {
    /// None: the platform's, looked up when first needed. The app may set
    /// it after the sync worker opened this place (iOS: once the core is
    /// made).
    store: Option<Arc<dyn CloudStore>>,
    /// The account this place was connected with; another is refused.
    account_id: String,
    state: Mutex<State>,
    /// One ask of the feed at a time: a sync reads several files at once
    /// ([`Backend::parallel`]), and they wait for the one ask.
    pulling: Mutex<()>,
    /// iCloud's notices, counted: [`HEARD`], but in tests.
    notices: &'static AtomicU64,
    /// iCloud took this device's ask for notices: it is told at once
    /// ([`Backend::watch`]).
    pushes: Arc<AtomicBool>,
}

fn not_here() -> io::Error {
    io::Error::new(
        io::ErrorKind::Unsupported,
        "iCloud syncs only in shellwing's apps for Apple devices",
    )
}

/// `saves` in requests of at most [`BATCH`] records and [`BATCH_BYTES`].
fn batches(saves: &[Save]) -> Vec<&[Save]> {
    let mut out = Vec::new();
    let (mut start, mut bytes) = (0, 0);
    for (i, f) in saves.iter().enumerate() {
        if i > start && (i - start == BATCH || bytes + f.data.len() > BATCH_BYTES) {
            out.push(&saves[start..i]);
            (start, bytes) = (i, 0);
        }
        bytes += f.data.len();
    }
    if start < saves.len() {
        out.push(&saves[start..]);
    }
    out
}

impl ICloud {
    /// Through the platform's store, looked up when first needed. Making it
    /// does not reach iCloud yet.
    pub fn open(account_id: &str) -> io::Result<ICloud> {
        Ok(ICloud::new(None, account_id))
    }

    pub fn with(store: Arc<dyn CloudStore>, account_id: &str) -> ICloud {
        ICloud::new(Some(store), account_id)
    }

    fn new(store: Option<Arc<dyn CloudStore>>, account_id: &str) -> ICloud {
        ICloud {
            store,
            account_id: account_id.to_string(),
            state: Mutex::new(State::default()),
            pulling: Mutex::new(()),
            notices: &HEARD,
            pushes: Arc::default(),
        }
    }

    /// The store: this one's, else the platform's now.
    fn store(&self) -> io::Result<Arc<dyn CloudStore>> {
        match &self.store {
            Some(s) => Ok(s.clone()),
            None => platform_store().ok_or_else(not_here),
        }
    }

    fn state(&self) -> io::Result<MutexGuard<'_, State>> {
        self.state.lock().map_err(poisoned)
    }

    /// Refuses another Apple ID than the one the place was connected with:
    /// its iCloud holds another vault, or none.
    fn check_account(&self) -> io::Result<()> {
        if self.state()?.checked {
            return Ok(());
        }
        let now = self.store()?.account()?;
        if !self.account_id.is_empty() && now != self.account_id {
            return Err(io::Error::new(
                io::ErrorKind::PermissionDenied,
                "this device is signed in to another Apple ID than the one it synced with: sign in with that one, or set up sync again",
            ));
        }
        self.state()?.checked = true;
        Ok(())
    }

    /// Has iCloud push a notice when the database changes, once it works.
    /// Its failing costs nothing but those notices: the minute's sync looks
    /// all the same.
    fn ask_for_notices(&self) {
        if self.state().is_ok_and(|s| s.watching) {
            return;
        }
        if self.store().and_then(|s| s.watch()).is_ok()
            && let Ok(mut state) = self.state()
        {
            state.watching = true;
            self.pushes.store(true, Ordering::Relaxed);
        }
    }

    /// Brings the files up to date: every record the first time, what
    /// changed since afterwards; nothing if the feed was asked in this round
    /// already.
    fn pull(&self) -> io::Result<()> {
        self.check_account()?;
        self.ask_for_notices();
        let _one = self.pulling.lock().map_err(poisoned)?;
        let heard = self.notices.load(Ordering::SeqCst);
        let mut token = {
            let state = self.state()?;
            if state.heard == heard && state.pulled.is_some_and(|at| at.elapsed() < FRESH) {
                return Ok(());
            }
            state.token.clone()
        };
        loop {
            let Some(changes) = self.store()?.changes(token.as_deref())? else {
                // Too old: everything again, from nothing.
                let mut state = self.state()?;
                state.token = None;
                state.files.clear();
                token = None;
                continue;
            };
            let mut state = self.state()?;
            if token.is_none() {
                state.files.clear();
            }
            for f in changes.changed {
                state.files.insert(f.name.clone(), f);
            }
            for name in changes.deleted {
                state.files.remove(&name);
                state.seen.remove(&name);
            }
            state.token = Some(changes.token.clone());
            token = Some(changes.token);
            if !changes.more {
                state.pulled = Some(Instant::now());
                state.heard = heard;
                return Ok(());
            }
        }
    }

    /// What a replace of `name` is conditional on: the version this device
    /// last read or wrote, else as listed, else that there is none.
    fn expect(state: &State, name: &str) -> Expect {
        match state
            .seen
            .get(name)
            .or_else(|| state.files.get(name).map(|f| &f.version))
        {
            Some(v) => Expect::Version(v.clone()),
            None => Expect::Absent,
        }
    }

    fn save(&self, name: &str, data: &[u8], expect: &Expect) -> io::Result<bool> {
        let saved = self.store()?.save(name, data, expect)?;
        self.saved(name, data, saved)
    }

    /// Keeps what a save of `name` did: true when it was saved.
    fn saved(&self, name: &str, data: &[u8], saved: Saved) -> io::Result<bool> {
        match saved {
            Saved::Done(version) => {
                let mut state = self.state()?;
                state.seen.insert(name.to_string(), version.clone());
                state.files.insert(
                    name.to_string(),
                    File {
                        name: name.to_string(),
                        version,
                        data: data.to_vec(),
                    },
                );
                Ok(true)
            }
            Saved::Changed => {
                // Another device's save: the feed has it next, read anew.
                let mut state = self.state()?;
                state.seen.remove(name);
                state.pulled = None;
                Ok(false)
            }
        }
    }
}

impl Backend for ICloud {
    fn list(&self, dir: &str) -> io::Result<Vec<String>> {
        self.pull()?;
        let prefix = format!("{dir}/");
        Ok(self
            .state()?
            .files
            .keys()
            .filter_map(|name| name.strip_prefix(&prefix))
            .filter(|name| !name.contains('/'))
            .map(str::to_string)
            .collect())
    }

    fn read(&self, name: &str) -> io::Result<Option<Vec<u8>>> {
        self.pull()?;
        let mut state = self.state()?;
        let Some(file) = state.files.get(name).cloned() else {
            return Ok(None);
        };
        state.seen.insert(name.to_string(), file.version);
        Ok(Some(file.data))
    }

    fn write(&self, name: &str, data: &[u8]) -> io::Result<()> {
        self.check_account()?;
        self.save(name, data, &Expect::Any).map(|_| ())
    }

    fn remove(&self, name: &str) -> io::Result<()> {
        self.check_account()?;
        self.store()?.delete(name)?;
        let mut state = self.state()?;
        state.files.remove(name);
        state.seen.remove(name);
        Ok(())
    }

    /// Saves take half a second each: several at once.
    fn parallel(&self) -> usize {
        crate::AT_ONCE
    }

    /// Told at once by iCloud's pushes on Apple's devices, once iCloud took
    /// the ask for them (at the first sync); they come through the app
    /// ([`changed`]), not through this. Through the web, no pushes: asked
    /// instead ([`Backend::has_changes`]).
    fn watch(&self, _changed: shellwing_vault::Changed) -> Option<shellwing_vault::Watching> {
        self.store
            .is_none()
            .then(|| shellwing_vault::Watching::on(self.pushes.clone()))
    }

    /// The zone's feed from where it was left: whether a record came, went
    /// or changed, other than as this device saved it (its saves are known
    /// here already). Only through CloudKit Web Services (Windows, Linux,
    /// Android): Apple's devices are told by iCloud's pushes, and asking
    /// too would cost requests for nothing. The round right after takes
    /// this answer (within [`ROUND`]).
    fn has_changes(&self) -> Option<io::Result<bool>> {
        self.store.as_ref()?;
        let tags = |state: &State| {
            state
                .files
                .iter()
                .map(|(name, f)| (name.clone(), f.version.tag.clone()))
                .collect::<HashMap<_, _>>()
        };
        let look = || {
            let before = {
                let mut state = self.state()?;
                // Not listed yet: the sync does that.
                if state.token.is_none() {
                    return Ok(false);
                }
                state.pulled = None;
                tags(&state)
            };
            self.pull()?;
            Ok(tags(&*self.state()?) != before)
        };
        Some(look())
    }

    /// A round begins: its first look asks the feed what other devices
    /// saved.
    fn refresh(&self) -> io::Result<()> {
        let mut state = self.state()?;
        if state.heard != self.notices.load(Ordering::SeqCst)
            || state.pulled.is_some_and(|at| at.elapsed() >= ROUND)
        {
            state.pulled = None;
        }
        Ok(())
    }

    fn replace(&self, name: &str, data: &[u8]) -> io::Result<bool> {
        self.pull()?;
        let expect = Self::expect(&*self.state()?, name);
        self.save(name, data, &expect)
    }

    /// Many records in a request: a first sync of a big vault takes a few
    /// instead of one a record.
    fn batch(&self) -> usize {
        BATCH
    }

    fn replace_all(&self, files: &[(String, Vec<u8>)]) -> io::Result<Vec<bool>> {
        self.pull()?;
        let saves: Vec<Save> = {
            let state = self.state()?;
            files
                .iter()
                .map(|(name, data)| Save {
                    name: name.clone(),
                    data: data.clone(),
                    expect: Self::expect(&state, name),
                })
                .collect()
        };
        let mut done = Vec::with_capacity(saves.len());
        for chunk in batches(&saves) {
            let answers = self.store()?.save_all(chunk)?;
            if answers.len() != chunk.len() {
                return Err(io::Error::other(
                    "iCloud answered for other records than were saved",
                ));
            }
            for (f, saved) in chunk.iter().zip(answers) {
                done.push(self.saved(&f.name, &f.data, saved)?);
            }
        }
        Ok(done)
    }
}

pub mod web;

#[cfg(test)]
mod tests;
