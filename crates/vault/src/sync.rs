//! Sync through any store of files (docs/design/sync.md).
//!
//! The store holds `shellwing/format.json` (which key the records use, and that
//! key wrapped by the recovery key) and `shellwing/records/<id>.sw`, one sealed
//! record per file. Merging is per field, by clock stamp, so it gives the same
//! result in any order and on stores without locking: a write lost to a race is
//! merged back at the next sync by the device that still has it.

use std::collections::{BTreeMap, BTreeSet, VecDeque};
use std::io;
use std::path::{Path, PathBuf};
use std::sync::Mutex;
use std::sync::atomic::{AtomicBool, Ordering};
use std::time::{Duration, Instant};

use base64::Engine as _;
use base64::engine::general_purpose::STANDARD as B64;
use serde::{Deserialize, Serialize};
use sha2::{Digest, Sha256};
use zeroize::Zeroizing;

use crate::attachments::ATTACHMENTS;
use crate::recovery::RecoveryKey;
use crate::{
    Error, Field, KEY_LEN, KEY_VERSION, Record, Result, SPACE, Space, Vault, cipher, clear_kind,
};

const FORMAT: &str = "format.json";
const RECORDS: &str = "records";
const RECOVERY_AAD: &[u8] = b"shellwing space key wrapped by the recovery key v1";

/// What a place calls when it changed ([`Backend::watch`]).
pub type Changed = std::sync::Arc<dyn Fn() + Send + Sync>;

/// A place being watched: dropped, the watching stops.
pub struct Watching {
    stop: std::sync::Arc<std::sync::atomic::AtomicBool>,
    live: std::sync::Arc<std::sync::atomic::AtomicBool>,
}

impl Watching {
    /// What the watcher looks at to know it is still wanted.
    pub fn new() -> (Watching, std::sync::Arc<std::sync::atomic::AtomicBool>) {
        let stop = std::sync::Arc::new(std::sync::atomic::AtomicBool::new(false));
        let watching = Watching {
            stop: stop.clone(),
            live: Default::default(),
        };
        (watching, stop)
    }

    /// Telling at once as `live` says, set by another (iCloud's pushes,
    /// which the app hands on): nothing to stop.
    pub fn on(live: std::sync::Arc<std::sync::atomic::AtomicBool>) -> Watching {
        Watching {
            stop: Default::default(),
            live,
        }
    }

    /// Whether the place tells of its changes at once now: connected (a
    /// WebSocket, a longpoll), the system's watch started (a folder).
    pub fn live(&self) -> bool {
        self.live.load(std::sync::atomic::Ordering::Relaxed)
    }

    /// What the watcher sets while it is connected.
    pub fn live_flag(&self) -> std::sync::Arc<std::sync::atomic::AtomicBool> {
        self.live.clone()
    }
}

impl Drop for Watching {
    fn drop(&mut self) {
        self.stop.store(true, std::sync::atomic::Ordering::Relaxed);
    }
}

/// Where synced files live. Names are relative: `format.json`,
/// `records/<file>`, `pairing/<file>`.
pub trait Backend: Send + Sync {
    /// File names in the folder `dir` (`records`, `pairing`).
    fn list(&self, dir: &str) -> io::Result<Vec<String>>;
    fn read(&self, name: &str) -> io::Result<Option<Vec<u8>>>;
    fn write(&self, name: &str, data: &[u8]) -> io::Result<()>;
    fn remove(&self, name: &str) -> io::Result<()>;
    /// Writes `name` only if it is still as this backend last saw it (in a
    /// listing or a read): unchanged since, or still absent. `Ok(false)`:
    /// another device wrote it meanwhile, and reading it now gives theirs.
    /// A backend that cannot tell (a folder) just writes.
    fn replace(&self, name: &str, data: &[u8]) -> io::Result<bool> {
        self.write(name, data).map(|()| true)
    }
    /// Replaces several files, each as [`Backend::replace`] would: an
    /// answer each, in order. A store that takes many in one request does
    /// (CloudKit); the default replaces them one after another.
    fn replace_all(&self, files: &[(String, Vec<u8>)]) -> io::Result<Vec<bool>> {
        files
            .iter()
            .map(|(name, data)| self.replace(name, data))
            .collect()
    }
    /// How many records a sync hands [`Backend::replace_all`] at once. 1
    /// (the default): each is replaced on its own, [`Backend::parallel`] at
    /// a time.
    fn batch(&self) -> usize {
        1
    }
    /// Takes in what other devices published (a Git fetch), dropping what
    /// this one wrote and did not publish. A folder or a server has nothing
    /// to do: what is written there is published.
    fn refresh(&self) -> io::Result<()> {
        Ok(())
    }
    /// Publishes what this device wrote since the last refresh (a Git commit
    /// and push). `Ok(false)`: another device published first; refresh and
    /// do it again.
    fn publish(&self) -> io::Result<bool> {
        Ok(true)
    }
    /// Starts telling `changed` when the place changes, where it can tell
    /// (a server's WebSocket, Dropbox's longpoll): only so that a sync comes
    /// sooner, as the minute's sync takes every change all the same. Keeps
    /// at it, connecting again when it can, until what it gives is dropped.
    /// `None` (the default): the place cannot tell.
    fn watch(&self, _changed: Changed) -> Option<Watching> {
        None
    }
    /// Whether another device changed something here since this one last
    /// looked, asked in one small request (Drive's changes feed, OneDrive's
    /// delta): the sync worker asks it more often than it syncs, and syncs
    /// only on `true`. What this device wrote itself is no change. `None`
    /// (the default): the place cannot say so cheaply.
    fn has_changes(&self) -> Option<io::Result<bool>> {
        None
    }
    /// Whether people publish their identity here (a shellwing server): a
    /// vault syncing here makes one, for collections.
    fn takes_identity(&self) -> bool {
        false
    }
    /// Publishes the public halves of the person's identity.
    fn publish_identity(&self, _identity: &crate::PublicIdentity) -> io::Result<()> {
        Ok(())
    }
    /// The organizations' collections served here (a shellwing server).
    fn collections(&self) -> Option<&dyn crate::Collections> {
        None
    }
    /// How many files a sync reads or writes here at once. 1 (the default):
    /// one after another, as for a folder or a Git repository. A store over
    /// the network takes several, each request taking long.
    fn parallel(&self) -> usize {
        1
    }
}

/// `work` done on each item, up to `at_once` at a time, the answers in the
/// items' order. Once one fails no other is started, and the first error in
/// that order is given back.
fn each<T: Send, R: Send>(
    at_once: usize,
    items: Vec<T>,
    work: impl Fn(T) -> Result<R> + Sync,
) -> Result<Vec<R>> {
    let threads = at_once.min(items.len());
    if threads <= 1 {
        return items.into_iter().map(work).collect();
    }
    let answers: Vec<Mutex<Option<Result<R>>>> = items.iter().map(|_| Mutex::new(None)).collect();
    // Taken in order, so the items started are the first ones.
    let items = Mutex::new(items.into_iter().enumerate());
    let failed = AtomicBool::new(false);
    std::thread::scope(|s| {
        for _ in 0..threads {
            s.spawn(|| {
                while !failed.load(Ordering::Relaxed) {
                    let next = items.lock().unwrap_or_else(|e| e.into_inner()).next();
                    let Some((i, item)) = next else { break };
                    let answer = work(item);
                    if answer.is_err() {
                        failed.store(true, Ordering::Relaxed);
                    }
                    *answers[i].lock().unwrap_or_else(|e| e.into_inner()) = Some(answer);
                }
            });
        }
    });
    let mut done = Vec::with_capacity(answers.len());
    for answer in answers {
        match answer.into_inner().unwrap_or_else(|e| e.into_inner()) {
            Some(answer) => done.push(answer?),
            // Not started: only after an error, given back above.
            None => return Err(Error::Sync("a sync stopped halfway".into())),
        }
    }
    Ok(done)
}

/// Tries at publishing, each over what the others published just before.
const PUBLISH_TRIES: usize = 3;

/// Runs `op` against `b` as one change: over what others published, and
/// published at the end; done again over theirs if they published first.
/// Not nested: an inner one's refresh would drop the outer one's writes.
pub fn transact<T>(b: &dyn Backend, mut op: impl FnMut(&dyn Backend) -> Result<T>) -> Result<T> {
    for _ in 0..PUBLISH_TRIES {
        b.refresh()?;
        let done = op(b)?;
        if b.publish()? {
            return Ok(done);
        }
    }
    Err(Error::Io(io::Error::other(
        "other devices kept publishing first; trying again at the next sync",
    )))
}

/// Tries at writing a record that others keep writing meanwhile, in one
/// sync; the next one tries again.
const REPLACE_TRIES: usize = 3;

/// A folder on disk: iCloud Drive, Syncthing, a Dropbox or OneDrive folder, a
/// network share. Files go in `<folder>/shellwing/`.
pub struct Folder {
    root: PathBuf,
    /// Asks for a file kept only in iCloud Drive (a placeholder here).
    download: fn(&Path) -> io::Result<()>,
    /// How long a read waits for that download.
    wait: Duration,
    /// The folder's files as this device knows them, which its events are
    /// told against.
    known: std::sync::Arc<std::sync::Mutex<Known>>,
}

/// The files of a [`Folder`] as this device knows them: as it wrote or
/// removed them itself, and as it was told of them since. The system tells
/// of the same file more than once (its own writes, a folder's change for
/// the files in it on Windows): only what differs from this is a change
/// ([`Folder::watch`]). Kept on the phones too, where nothing watches: it
/// is little, and one path the same everywhere.
#[derive(Default)]
#[cfg_attr(any(target_os = "ios", target_os = "android"), allow(dead_code))]
struct Known {
    /// By name (`records/<id>.sw`): its length and when it was modified, or
    /// `None`, gone.
    files: BTreeMap<PathBuf, Option<(u64, std::time::SystemTime)>>,
    /// The folder (`<place>/shellwing`) is known to be there: made here, or
    /// told of.
    root: bool,
}

#[cfg_attr(any(target_os = "ios", target_os = "android"), allow(dead_code))]
impl Known {
    /// Notes `name` as it is now (`meta`): whether that is news.
    fn note(&mut self, name: &Path, meta: Option<(u64, std::time::SystemTime)>) -> bool {
        if self.files.get(name) == Some(&meta) {
            return false;
        }
        self.files.insert(name.to_path_buf(), meta);
        true
    }
}

/// A file's length and when it was modified, as [`Known`] keeps them.
fn file_meta(path: &Path) -> io::Result<Option<(u64, std::time::SystemTime)>> {
    match std::fs::metadata(path) {
        Ok(m) => Ok(Some((m.len(), m.modified()?))),
        Err(e) if e.kind() == io::ErrorKind::NotFound => Ok(None),
        Err(e) => Err(e),
    }
}

/// How long a read waits for iCloud Drive to bring a file down; a longer
/// one is read at the next sync.
const DOWNLOAD_WAIT: Duration = Duration::from_secs(60);

/// How often a read waiting for a download looks again.
const DOWNLOAD_LOOK: Duration = Duration::from_millis(100);

impl Folder {
    pub fn new(folder: &Path) -> Self {
        Folder {
            root: folder.join("shellwing"),
            download: download_from_icloud,
            wait: DOWNLOAD_WAIT,
            known: Default::default(),
        }
    }

    /// Reads `path`, which iCloud Drive keeps elsewhere for now (`stand_in`
    /// is here instead): asks for it, then waits until it is here.
    fn read_downloaded(&self, path: &Path, stand_in: &Path) -> io::Result<Option<Vec<u8>>> {
        (self.download)(path)?;
        let until = Instant::now() + self.wait;
        loop {
            match std::fs::read(path) {
                Ok(b) => return Ok(Some(b)),
                Err(e) if e.kind() != io::ErrorKind::NotFound => return Err(e),
                Err(_) => {}
            }
            if !stand_in.exists() {
                // Gone meanwhile, or brought down just after the read above.
                return match std::fs::read(path) {
                    Ok(b) => Ok(Some(b)),
                    Err(e) if e.kind() == io::ErrorKind::NotFound => Ok(None),
                    Err(e) => Err(e),
                };
            }
            if Instant::now() >= until {
                return Err(io::Error::new(
                    io::ErrorKind::TimedOut,
                    format!(
                        "iCloud Drive has not brought {} to this device yet; the next sync reads it",
                        path.display()
                    ),
                ));
            }
            std::thread::sleep(DOWNLOAD_LOOK);
        }
    }
}

/// What iCloud Drive leaves in place of a file it keeps only in iCloud (on
/// iOS, and on macOS before 14): `.name.icloud` beside where `name` was.
fn placeholder(path: &Path) -> Option<PathBuf> {
    let name = path.file_name()?.to_str()?;
    Some(path.with_file_name(format!(".{name}.icloud")))
}

/// The name of the file a placeholder named `name` stands in for.
fn stands_for(name: &str) -> Option<&str> {
    name.strip_prefix('.')?
        .strip_suffix(".icloud")
        .filter(|n| !n.is_empty())
}

/// Asks iCloud Drive to bring `path` to this device; it comes a while
/// later.
#[cfg(target_vendor = "apple")]
fn download_from_icloud(path: &Path) -> io::Result<()> {
    use objc2_foundation::{NSFileManager, NSString, NSURL};
    let url = NSURL::fileURLWithPath(&NSString::from_str(&path.to_string_lossy()));
    NSFileManager::defaultManager()
        .startDownloadingUbiquitousItemAtURL_error(&url)
        .map_err(|e| {
            io::Error::other(format!(
                "iCloud Drive would not bring {} to this device: {}",
                path.display(),
                e.localizedDescription()
            ))
        })
}

#[cfg(not(target_vendor = "apple"))]
fn download_from_icloud(path: &Path) -> io::Result<()> {
    Err(io::Error::other(format!(
        "{} is kept only in iCloud: open it once on an Apple device, or keep the folder downloaded",
        path.display()
    )))
}

impl Backend for Folder {
    fn list(&self, dir: &str) -> io::Result<Vec<String>> {
        let dir = self.root.join(dir);
        match std::fs::read_dir(&dir) {
            Ok(entries) => {
                let mut names: Vec<String> = entries
                    .flatten()
                    .filter_map(|e| e.file_name().into_string().ok())
                    .filter_map(|n| match n.strip_prefix('.') {
                        // Our own half-written files are hidden; iCloud
                        // Drive's placeholders stand for files that are there.
                        Some(_) => stands_for(&n).map(str::to_string),
                        None => Some(n),
                    })
                    .collect();
                names.sort_unstable();
                names.dedup();
                Ok(names)
            }
            Err(e) if e.kind() == io::ErrorKind::NotFound => Ok(vec![]),
            Err(e) => Err(e),
        }
    }

    fn read(&self, name: &str) -> io::Result<Option<Vec<u8>>> {
        let path = self.root.join(name);
        match std::fs::read(&path) {
            Ok(b) => Ok(Some(b)),
            Err(e) if e.kind() == io::ErrorKind::NotFound => {
                // Absent here is not absent: iCloud Drive may keep it only in
                // iCloud, and a vault taken as missing would be started over.
                match placeholder(&path).filter(|p| p.exists()) {
                    Some(stand_in) => self.read_downloaded(&path, &stand_in),
                    None => Ok(None),
                }
            }
            Err(e) => Err(e),
        }
    }

    fn write(&self, name: &str, data: &[u8]) -> io::Result<()> {
        let path = self.root.join(name);
        let dir = path.parent().unwrap_or(&self.root);
        // Noted before it is made: its event may come at once.
        if !self.root.exists()
            && let Ok(mut known) = self.known.lock()
        {
            known.root = true;
        }
        std::fs::create_dir_all(dir)?;
        // A temp file renamed into place, so a sync tool never copies half of one.
        let tmp = dir.join(format!(
            ".{}.{}.tmp",
            path.file_name().and_then(|n| n.to_str()).unwrap_or("f"),
            std::process::id()
        ));
        std::fs::write(&tmp, data)?;
        std::fs::rename(&tmp, &path)?;
        let meta = file_meta(&path)?;
        let mut known = self
            .known
            .lock()
            .map_err(|_| io::Error::other("poisoned"))?;
        known.files.insert(PathBuf::from(name), meta);
        Ok(())
    }

    /// The folder's own events (FSEvents, inotify, ReadDirectoryChangesW):
    /// what a sync tool (iCloud Drive, Syncthing, Dropbox's app) brings is
    /// told at once, at no cost. Not on the phones.
    #[cfg(not(any(target_os = "ios", target_os = "android")))]
    fn watch(&self, changed: Changed) -> Option<Watching> {
        folder_events::watch(&self.root, self.known.clone(), changed)
    }

    fn remove(&self, name: &str) -> io::Result<()> {
        let path = self.root.join(name);
        // A file kept only in iCloud goes with its placeholder.
        for p in std::iter::once(path.clone()).chain(placeholder(&path)) {
            match std::fs::remove_file(&p) {
                Err(e) if e.kind() != io::ErrorKind::NotFound => return Err(e),
                _ => {}
            }
        }
        if let Ok(mut known) = self.known.lock() {
            known.files.insert(PathBuf::from(name), None);
        }
        Ok(())
    }
}

/// A Folder place's changes, from the system ([`Folder::watch`]).
#[cfg(not(any(target_os = "ios", target_os = "android")))]
mod folder_events {
    use std::path::Path;
    use std::sync::atomic::Ordering;
    use std::sync::{Arc, Mutex, mpsc};
    use std::time::Duration;

    use notify::{RecursiveMode, Watcher};

    use super::{Changed, Known, Watching, file_meta};

    /// Events this close together are one change: a sync tool brings
    /// several files at once.
    const GATHER: Duration = Duration::from_millis(300);
    /// The longest events are gathered before telling: a sync tool that
    /// keeps writing does not hold the change off.
    const GATHER_MOST: Duration = Duration::from_secs(2);
    /// How often the thread looks at whether it is still wanted, and
    /// whether the folder came or went.
    const POLL: Duration = Duration::from_secs(1);

    /// Tells `changed` of changes in `root` (`<place>/shellwing`) until
    /// dropped: what differs from what `known` has (this device's own
    /// writes, what it was told of already). While `root` is not there yet,
    /// its parent is watched, not what is under it (the place may be all of
    /// iCloud Drive), until it comes.
    pub(super) fn watch(
        root: &Path,
        known: Arc<Mutex<Known>>,
        changed: Changed,
    ) -> Option<Watching> {
        let (watching, stop) = Watching::new();
        let live = watching.live_flag();
        let root = root.to_path_buf();
        std::thread::Builder::new()
            .name("shellwing-folder-events".into())
            .spawn(move || {
                let (tx, rx) = mpsc::channel();
                let mut watched: Option<(bool, notify::RecommendedWatcher)> = None;
                while !stop.load(Ordering::Relaxed) {
                    // The folder as it is now: watched where it is.
                    let there = root.is_dir();
                    let was = watched.as_ref().map(|(w, _)| *w);
                    if was != Some(there) {
                        let everything = |k: &mut Known| newer_in(&root, Path::new(""), k);
                        // What is there before the watch starts, known
                        // without telling: the worker has just synced, or
                        // the folder's coming was told.
                        let made = there
                            && known.lock().is_ok_and(|mut k| {
                                let made = !k.root;
                                k.root = true;
                                everything(&mut k);
                                made
                            });
                        watched = start(&root, there, tx.clone()).map(|w| (there, w));
                        // Told at once while the system watches; tried again
                        // at the next turn if it would not.
                        live.store(watched.is_some(), Ordering::Relaxed);
                        // What came while it started (most of a second, for
                        // FSEvents) was told by no event.
                        let came = there && known.lock().is_ok_and(|mut k| everything(&mut k));
                        // Or made meanwhile by another device's sync tool,
                        // untold.
                        if came || was == Some(false) && made {
                            changed();
                        }
                    }
                    let Ok(first) = rx.recv_timeout(POLL) else {
                        continue;
                    };
                    // The system may name it by where a link leads (macOS's
                    // /var is /private/var).
                    let real = root.canonicalize().unwrap_or_else(|_| root.clone());
                    // The rest of what came with it, all looked at after: the
                    // system may tell of a write before the folder has noted
                    // it as its own (inotify does, at once).
                    let mut events = vec![first];
                    let until = std::time::Instant::now() + GATHER_MOST;
                    while let Some(left) = until.checked_duration_since(std::time::Instant::now())
                        && let Ok(more) = rx.recv_timeout(GATHER.min(left))
                    {
                        events.push(more);
                    }
                    // Every event looked at (none skipped once one is news):
                    // each notes what it found.
                    let told = events
                        .iter()
                        .fold(false, |told, e| matters(&[&root, &real], &known, e) | told);
                    if told && !stop.load(Ordering::Relaxed) {
                        changed();
                    }
                }
            })
            .ok()?;
        Some(watching)
    }

    fn start(
        root: &Path,
        there: bool,
        tx: mpsc::Sender<notify::Event>,
    ) -> Option<notify::RecommendedWatcher> {
        let mut watcher =
            notify::recommended_watcher(move |event: notify::Result<notify::Event>| {
                if let Ok(event) = event {
                    let _ = tx.send(event);
                }
            })
            .ok()?;
        let started = if there {
            watcher.watch(root, RecursiveMode::Recursive)
        } else {
            watcher.watch(root.parent()?, RecursiveMode::NonRecursive)
        };
        started.ok().map(|()| watcher)
    }

    /// Whether `event` is news of what syncs: a file in the folder, not
    /// hidden (half-written ones are, and iCloud's placeholders), not merely
    /// read, whose length or modification time is not as `known` has it
    /// (this device's own writes, what was told already), noted now. A
    /// folder is news if a file in it is: inotify watches a new folder only
    /// once told of it, and files a sync tool put in it meanwhile come
    /// untold; Windows tells of a folder for the files in it.
    pub(super) fn matters(roots: &[&Path], known: &Mutex<Known>, event: &notify::Event) -> bool {
        if event.kind.is_access() {
            return false;
        }
        let Ok(mut known) = known.lock() else {
            return true;
        };
        event.paths.iter().fold(false, |news, path| {
            let Some(name) = roots.iter().find_map(|r| path.strip_prefix(r).ok()) else {
                return news;
            };
            if name.as_os_str().is_empty() {
                // The folder itself: made by another device's sync tool.
                let made = !known.root && path.is_dir();
                known.root |= made;
                return news | made;
            }
            if name
                .components()
                .any(|c| c.as_os_str().to_string_lossy().starts_with('.'))
            {
                return news;
            }
            if path.is_dir() {
                return newer_in(path, name, &mut known) | news;
            }
            match file_meta(path) {
                Ok(meta) => known.note(name, meta) | news,
                Err(_) => true,
            }
        })
    }

    /// Notes the files in the folder `path` (`name` in the place): whether
    /// one of them is news.
    fn newer_in(path: &Path, name: &Path, known: &mut Known) -> bool {
        let Ok(entries) = std::fs::read_dir(path) else {
            return false;
        };
        entries.flatten().fold(false, |news, e| {
            let file = e.file_name();
            if file.to_string_lossy().starts_with('.') {
                return news;
            }
            let (path, name) = (e.path(), name.join(&file));
            if path.is_dir() {
                return newer_in(&path, &name, known) | news;
            }
            match file_meta(&path) {
                Ok(meta) => known.note(&name, meta) | news,
                Err(_) => news,
            }
        })
    }
}

#[derive(Serialize, Deserialize)]
struct Format {
    format: u32,
    space: String,
    /// Which space key the records use: a hash of it, safe to show.
    key_id: String,
    /// The space key, sealed with the recovery key.
    recovery: String,
    /// The space key and the recovery key, sealed with a passphrase, when the
    /// user lets a passphrase join devices.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    passphrase: Option<FolderPassphrase>,
}

#[derive(Serialize, Deserialize)]
struct FolderPassphrase {
    kdf: crate::Kdf,
    sealed: String,
}

const FOLDER_PASSPHRASE_AAD: &[u8] =
    b"shellwing space and recovery keys wrapped by a passphrase v1";

/// One record in the store: the clear part and the sealed payload (absent for
/// a deleted record).
#[derive(Serialize, Deserialize)]
struct Envelope {
    id: String,
    kind: String,
    space: String,
    key: i64,
    /// The newest stamp in it (the deletion's, for a tombstone).
    hlc: String,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    data: Option<String>,
}

/// Both sides of a merge: each record's clear kind, its versions in the store
/// with the files they came from, and its version here.
struct Sides {
    kinds: BTreeMap<String, String>,
    remote: BTreeMap<String, Vec<(String, Version)>>,
    local: BTreeMap<String, Version>,
    /// The store's files sealed with an older key than the space's current
    /// one (a collection's key replaced), to seal again.
    stale: BTreeSet<String>,
    /// The personal space's files its key does not open.
    unreadable: usize,
}

/// A record's state on one side of a merge.
#[derive(Clone)]
pub(crate) enum Version {
    Live(Record),
    /// Deleted at this stamp.
    Gone(String),
}

impl Record {
    fn newest(&self) -> &str {
        self.f.values().map(|f| f.t.as_str()).max().unwrap_or("")
    }
}

/// The device a stamp was made on: its end.
fn stamp_device(t: &str) -> Option<&str> {
    t.splitn(3, '-').nth(2)
}

impl Field {
    /// What the value builds on, itself included. A value from before `seen`
    /// has seen only itself.
    pub(crate) fn seen_all(&self) -> BTreeMap<String, String> {
        let mut seen = self.seen.clone();
        if let Some(device) = stamp_device(&self.t) {
            let newest = seen.entry(device.to_string()).or_default();
            if *newest < self.t {
                newest.clone_from(&self.t);
            }
        }
        seen
    }

    /// Whether this value was written after seeing `other`.
    fn has_seen(&self, other: &Field) -> bool {
        stamp_device(&other.t)
            .and_then(|d| self.seen_all().remove(d))
            .is_some_and(|t| t >= other.t)
    }
}

impl Version {
    fn newest(&self) -> &str {
        match self {
            Version::Live(r) => r.newest(),
            Version::Gone(t) => t,
        }
    }

    fn same(&self, other: &Version) -> bool {
        match (self, other) {
            (Version::Live(a), Version::Live(b)) => {
                a.kind == b.kind
                    && a.name == b.name
                    && a.f.len() == b.f.len()
                    && a.f.iter().zip(&b.f).all(|((ka, fa), (kb, fb))| {
                        ka == kb && fa.val == fb.val && fa.t == fb.t && fa.seen == fb.seen
                    })
            }
            (Version::Gone(a), Version::Gone(b)) => a == b,
            _ => false,
        }
    }
}

/// Merges two versions of one record: each field keeps its newest value, and a
/// deletion wins over edits made before it (an edit after it brings it back).
/// A note's text that loses to one written without seeing it comes back too:
/// the losing side's version, to keep as a copy
/// (docs/design/note-conflicts.md).
pub(crate) fn merge(a: Version, b: Version) -> (Version, Option<Record>) {
    match (a, b) {
        (Version::Gone(x), Version::Gone(y)) => (Version::Gone(x.max(y)), None),
        (Version::Live(r), Version::Gone(t)) | (Version::Gone(t), Version::Live(r)) => {
            if t.as_str() > r.newest() {
                (Version::Gone(t), None)
            } else {
                (Version::Live(r), None)
            }
        }
        (Version::Live(a), Version::Live(b)) => {
            let newer_name = if b.newest() > a.newest() {
                b.name.clone()
            } else {
                a.name.clone()
            };
            let mut f: BTreeMap<String, Field> = a.f.clone();
            for (k, fb) in &b.f {
                match f.get(k) {
                    // Ties (the same stamp) keep the larger value, so every
                    // device picks the same one.
                    Some(fa)
                        if (fa.t.as_str(), fa.val.as_str()) >= (fb.t.as_str(), fb.val.as_str()) => {
                    }
                    _ => {
                        f.insert(k.clone(), fb.clone());
                    }
                }
            }
            let mut lost = None;
            if a.kind == "note"
                && let (Some(ta), Some(tb)) = (a.f.get("text"), b.f.get("text"))
                && let Some(text) = f.get_mut("text")
            {
                if ta.val != tb.val && !ta.has_seen(tb) && !tb.has_seen(ta) {
                    let a_won = (&text.t, &text.val) == (&ta.t, &ta.val);
                    lost = Some(if a_won { b.clone() } else { a.clone() });
                }
                // The result has seen both, so neither is found again.
                let mut seen = ta.seen_all();
                for (device, t) in tb.seen_all() {
                    let newest = seen.entry(device).or_default();
                    if *newest < t {
                        *newest = t;
                    }
                }
                text.seen = seen;
            }
            let merged = Record {
                v: a.v.max(b.v),
                kind: a.kind.clone(),
                name: newer_name,
                f,
            };
            (Version::Live(merged), lost)
        }
    }
}

/// A record merged, to keep here and in the store.
struct Pending {
    id: String,
    /// As it is here, and in the store's files.
    here: Option<Version>,
    there: Vec<(String, Version)>,
    merged: Version,
    /// A file of it in the store is sealed with an older key.
    stale: bool,
}

/// What keeping a record did.
#[derive(Default)]
struct Settled {
    /// The notes' texts lost to another device's version written meanwhile.
    lost: Vec<(String, Record)>,
    /// The images the record refers to.
    used: BTreeSet<String>,
    pulled: usize,
    pushed: usize,
}

/// A record to write to the store, merged and kept here already.
struct Write {
    id: String,
    kind: String,
    merged: Version,
    /// Its files in the store, as listed.
    there: Vec<(String, Version)>,
}

impl Write {
    fn path(&self) -> String {
        format!("{RECORDS}/{}.sw", self.id)
    }
}

/// The note to keep a lost text in: `text` is the losing side's version of
/// note `note`. Its id and every stamp come from the losing edit, so each
/// device that finds the loss makes the same note, and a copy deleted since
/// stays deleted (docs/design/note-conflicts.md).
fn copy_of(note: &str, text: &Record) -> Option<(String, Record)> {
    let lost = text.f.get("text")?;
    let ms: u64 = lost.t.split('-').next()?.parse().ok()?;
    let hash = Sha256::new()
        .chain_update(b"shellwing note copy\0")
        .chain_update(note)
        .chain_update(b"\0")
        .chain_update(&lost.t)
        .finalize();
    let hex: String = hash[..10].iter().map(|b| format!("{b:02x}")).collect();
    let title = text.f.get("title").map_or("", |f| f.val.as_str());
    let by = Some(lost.by.as_str()).filter(|b| !b.is_empty());
    let title = crate::copy_title(title, by);
    let mut f = text.f.clone();
    for field in f.values_mut() {
        field.t.clone_from(&lost.t);
    }
    f.insert(
        "title".into(),
        Field {
            val: title.clone(),
            t: lost.t.clone(),
            ..Default::default()
        },
    );
    let copy = Record {
        v: text.v,
        kind: text.kind.clone(),
        name: title,
        f,
    };
    Some((format!("{ms:012x}{hex}"), copy))
}

/// What a sync did.
#[derive(Debug, Default, PartialEq, Eq)]
pub struct SyncReport {
    /// Records changed here from the store.
    pub pulled: usize,
    /// Records written to the store.
    pub pushed: usize,
    /// Images sent to the store.
    pub images_pushed: usize,
    /// Images fetched from it.
    pub images_pulled: usize,
    /// Images a note shows that are not in the store yet.
    pub images_missing: usize,
    /// The titles of notes made here to keep a text another device's edit
    /// replaced without seeing it.
    pub copies: Vec<String>,
    /// How each collection served there went (a shellwing server).
    pub collections: Vec<crate::CollectionOutcome>,
    /// Records there this vault's key does not open, left alone: one a
    /// device of the vault that was there before wrote as this one started
    /// over (docs/design/sync.md), or one damaged.
    pub unreadable: usize,
}

/// Whether a store already holds a vault, and whose.
#[derive(Debug, PartialEq, Eq)]
pub enum FolderState {
    Empty,
    /// This vault's key: syncing can start.
    Ours,
    /// Another vault's: join it with its recovery key.
    Other,
}

pub(crate) fn key_id(key: &[u8; KEY_LEN]) -> String {
    let hash = Sha256::digest(key);
    hash[..8].iter().map(|b| format!("{b:02x}")).collect()
}

fn file_id(name: &str) -> Option<&str> {
    // `<id>.sw`, or a copy a sync tool made of it (`<id> (conflicted copy).sw`,
    // `<id>.sync-conflict-….sw`): the id is the leading run of hex digits.
    let end = name
        .find(|c: char| !c.is_ascii_hexdigit())
        .unwrap_or(name.len());
    (end >= 16 && name.ends_with(".sw")).then(|| &name[..end])
}

impl Vault {
    fn format(&self, b: &dyn Backend) -> Result<Option<Format>> {
        match b.read(FORMAT)? {
            Some(bytes) => Ok(Some(serde_json::from_slice(&bytes)?)),
            None => Ok(None),
        }
    }

    pub fn folder_state(&self, b: &dyn Backend) -> Result<FolderState> {
        Ok(match self.format(b)? {
            None => FolderState::Empty,
            Some(f) if f.key_id == key_id(&self.sk()) => FolderState::Ours,
            Some(_) => FolderState::Other,
        })
    }

    /// Starts syncing into an empty store (or one already holding this vault):
    /// writes `format.json` and returns the recovery key to show the user.
    pub fn start_sync(&self, b: &dyn Backend) -> Result<RecoveryKey> {
        let rk = self.recovery_key_or_new()?;
        match self.folder_state(b)? {
            FolderState::Other => return Err(Error::OtherVault),
            FolderState::Ours => return Ok(rk),
            FolderState::Empty => {}
        }
        b.write(FORMAT, &self.new_format(&rk)?)?;
        Ok(rk)
    }

    /// `format.json` of this vault, starting at a place.
    fn new_format(&self, rk: &RecoveryKey) -> Result<Vec<u8>> {
        let format = Format {
            format: 1,
            space: SPACE.into(),
            key_id: key_id(&self.sk()),
            recovery: B64.encode(cipher::seal(
                self.cipher,
                &rk.0,
                &self.sk()[..],
                RECOVERY_AAD,
            )?),
            passphrase: None,
        };
        Ok(serde_json::to_vec_pretty(&format)?)
    }

    /// Starts again at a place another vault syncs in: this vault's
    /// `format.json` is written over that one's, then what that vault keeps
    /// there (its records, images, pairing) is removed. Gives this vault's
    /// recovery key.
    ///
    /// The new `format.json` first: from their next round on, devices still
    /// syncing the old vault there find another one and stop (they have to
    /// join this one), and the place is never empty for one of them to start
    /// its own in. A record one of them wrote meanwhile is not this vault's
    /// and is left alone ([`SyncReport::unreadable`]). What each device holds
    /// stays on it.
    pub fn start_over_at(&self, b: &dyn Backend) -> Result<RecoveryKey> {
        let rk = self.recovery_key_or_new()?;
        b.write(FORMAT, &self.new_format(&rk)?)?;
        for dir in [RECORDS, ATTACHMENTS, crate::pairing::DIR] {
            for name in b.list(dir)? {
                b.remove(&format!("{dir}/{name}"))?;
            }
        }
        Ok(rk)
    }

    /// Takes the space key of the vault in `b`, opened with its recovery key,
    /// so this device reads and writes the same records. Local records are
    /// sealed again with that key and merged at the next sync.
    pub fn join(&self, b: &dyn Backend, recovery: &str) -> Result<()> {
        let rk = RecoveryKey::parse(recovery).ok_or(Error::WrongRecoveryKey)?;
        let format = self.format(b)?.ok_or(Error::NotSynced)?;
        let sealed = B64
            .decode(&format.recovery)
            .map_err(|_| Error::WrongRecoveryKey)?;
        let (key, _) =
            cipher::open(&rk.0, &sealed, RECOVERY_AAD).map_err(|_| Error::WrongRecoveryKey)?;
        if key.len() != KEY_LEN {
            return Err(Error::WrongRecoveryKey);
        }
        let mut new_key = Zeroizing::new([0u8; KEY_LEN]);
        new_key.copy_from_slice(&key);
        if key_id(&new_key) != format.key_id {
            return Err(Error::WrongRecoveryKey);
        }
        self.adopt(new_key, &rk)
    }

    /// Lets `passphrase` join new devices to the vault in `b` (with None,
    /// stops). Anyone who can read the folder can guess at it, so it must be
    /// hard to guess: [`crate::passphrase_strength`] 3 or more.
    pub fn let_passphrase_join(&self, b: &dyn Backend, passphrase: Option<&str>) -> Result<()> {
        let mut format = self.format(b)?.ok_or(Error::NotSynced)?;
        if format.key_id != key_id(&self.sk()) {
            return Err(Error::OtherVault);
        }
        format.passphrase = match passphrase {
            None => None,
            Some(p) => {
                let strength = crate::passphrase_strength(p);
                if strength < 3 || p.chars().count() < crate::MIN_PASSPHRASE {
                    return Err(Error::GuessablePassphrase(strength));
                }
                let rk = self.recovery_key_or_new()?;
                let kdf = crate::Kdf::new()?;
                let mut both = Zeroizing::new(Vec::with_capacity(2 * KEY_LEN));
                both.extend_from_slice(&self.sk()[..]);
                both.extend_from_slice(&rk.0[..]);
                let key = kdf.key(p)?;
                let sealed = cipher::seal(self.cipher, &key, &both, FOLDER_PASSPHRASE_AAD)?;
                Some(FolderPassphrase {
                    kdf,
                    sealed: B64.encode(sealed),
                })
            }
        };
        b.write(FORMAT, &serde_json::to_vec_pretty(&format)?)?;
        Ok(())
    }

    /// Whether a passphrase joins devices to the vault in `b`.
    pub fn passphrase_joins(&self, b: &dyn Backend) -> Result<bool> {
        Ok(self.format(b)?.is_some_and(|f| f.passphrase.is_some()))
    }

    /// Joins the vault in `b` with the passphrase it lets join, as
    /// [`Vault::join`] does with its recovery key.
    pub fn join_with_passphrase(&self, b: &dyn Backend, passphrase: &str) -> Result<()> {
        let format = self.format(b)?.ok_or(Error::NotSynced)?;
        let fp = format.passphrase.as_ref().ok_or(Error::WrongPassphrase)?;
        let sealed = B64.decode(&fp.sealed).map_err(|_| Error::WrongPassphrase)?;
        let opener = fp.kdf.key(passphrase)?;
        let (both, _) = cipher::open(&opener, &sealed, FOLDER_PASSPHRASE_AAD)
            .map_err(|_| Error::WrongPassphrase)?;
        if both.len() != 2 * KEY_LEN {
            return Err(Error::WrongPassphrase);
        }
        let mut key = Zeroizing::new([0u8; KEY_LEN]);
        key.copy_from_slice(&both[..KEY_LEN]);
        let mut rk = Zeroizing::new([0u8; KEY_LEN]);
        rk.copy_from_slice(&both[KEY_LEN..]);
        if key_id(&key) != format.key_id {
            return Err(Error::WrongPassphrase);
        }
        self.adopt(key, &RecoveryKey(rk))
    }

    /// Whether `key` is the key of the vault in `b`.
    pub(crate) fn is_key_of(&self, b: &dyn Backend, key: &[u8; KEY_LEN]) -> Result<bool> {
        let format = self.format(b)?.ok_or(Error::NotSynced)?;
        Ok(key_id(key) == format.key_id)
    }

    /// Makes `new_key` this vault's key (another vault's, checked by the
    /// caller): local records are sealed again with it, to merge at the next
    /// sync, and `rk` is kept as the recovery key.
    pub(crate) fn adopt(&self, new_key: Zeroizing<[u8; KEY_LEN]>, rk: &RecoveryKey) -> Result<()> {
        let rows = self.raw_rows()?;
        let mut db = self.db.lock().map_err(|_| Error::Decrypt)?;
        let tx = db.transaction()?;
        for crate::RawRow {
            id,
            data,
            deleted,
            kind,
            ..
        } in rows
        {
            if deleted {
                continue;
            }
            let aad = crate::record_aad(&id, &kind);
            let (plain, _) = cipher::open(&self.sk(), &data, &aad)?;
            let resealed = cipher::seal(self.cipher, &new_key, &plain, &aad)?;
            tx.execute(
                "UPDATE records SET data = ?2 WHERE id = ?1",
                rusqlite::params![id, resealed],
            )?;
        }
        self.reseal_attachments(&tx, &new_key)?;
        tx.execute(
            "UPDATE keys SET wrapped = ?1 WHERE id = ?2 AND ver = ?3 AND wrapped_by = 'account'",
            rusqlite::params![
                cipher::seal(self.cipher, &self.account, &new_key[..], crate::SPACE_AAD)?,
                SPACE,
                KEY_VERSION
            ],
        )?;
        tx.commit()?;
        drop(db);
        *self.space_key.write().unwrap_or_else(|e| e.into_inner()) = new_key;
        self.store_recovery_key(rk)?;
        Ok(())
    }

    /// Merges this vault with the store, both ways.
    pub fn sync(&self, b: &dyn Backend) -> Result<SyncReport> {
        self.sync_holding(b, &BTreeSet::new())
    }

    /// As [`Vault::sync`], leaving the records `held` alone both ways (a
    /// note open in its window: it syncs when the window closes).
    pub fn sync_holding(&self, b: &dyn Backend, held: &BTreeSet<String>) -> Result<SyncReport> {
        // A copy made in a round whose publishing was refused is kept here,
        // and goes out in the next round, which finds it made: it is still
        // said.
        let mut copies = Vec::new();
        let mut report = transact(b, |b| {
            let round = self.sync_round(b, held)?;
            copies.extend(round.copies.iter().cloned());
            Ok(round)
        })?;
        report.copies = copies;
        Ok(report)
    }

    /// One sync, over the files as they are now.
    fn sync_round(&self, b: &dyn Backend, held: &BTreeSet<String>) -> Result<SyncReport> {
        match self.folder_state(b)? {
            FolderState::Ours => {}
            FolderState::Empty => return Err(Error::NotSynced),
            FolderState::Other => return Err(Error::OtherVault),
        }
        let personal = Space::Personal;
        let Sides {
            kinds,
            remote,
            local,
            stale,
            unreadable,
        } = self.sides(b, &personal)?;
        let mut report = SyncReport {
            unreadable,
            ..SyncReport::default()
        };
        // Images first: those the notes here refer to that the store lacks,
        // so no device finds a note before its images
        // (docs/design/note-images.md). This also puts back one that went
        // missing.
        let listed: BTreeMap<String, String> = b
            .list(ATTACHMENTS)?
            .into_iter()
            .filter_map(|name| file_id(&name).map(|id| (id.to_string(), name.clone())))
            .collect();
        let refs_here: BTreeSet<String> = local
            .values()
            .filter_map(|v| match v {
                Version::Live(r) => Some(r.attachment_refs()),
                Version::Gone(_) => None,
            })
            .flatten()
            .collect();
        let stored: BTreeSet<String> = self
            .stored_attachments()?
            .into_iter()
            .map(|a| a.id)
            .collect();
        let at_once = b.parallel();
        let unsent: Vec<&String> = refs_here
            .intersection(&stored)
            .filter(|id| !listed.contains_key(*id))
            .collect();
        let sent = each(at_once, unsent, |id| {
            let Some(data) = self.sealed_attachment(id)? else {
                return Ok(false);
            };
            // Refused: another device put it there since the listing.
            b.replace(&format!("{ATTACHMENTS}/{id}.sw"), &data)?;
            Ok(true)
        })?;
        report.images_pushed += sent.into_iter().filter(|s| *s).count();
        let used = self.merge_sides(
            b,
            &personal,
            held,
            Sides {
                kinds,
                remote,
                local,
                stale,
                unreadable,
            },
            true,
            &mut report,
        )?;
        // Images the merged notes show that are not here yet, from the
        // store, checked to be what their ids say.
        let missing: Vec<&String> = used.difference(&stored).collect();
        let fetched = each(at_once, missing, |id| {
            let data = match listed.get(id) {
                Some(name) => b.read(&format!("{ATTACHMENTS}/{name}"))?,
                None => None,
            };
            Ok(
                match data.and_then(|d| self.check_attachment(id, &d).map(|n| (d, n))) {
                    Some((data, bytes)) => {
                        self.store_attachment(id, &data, bytes)?;
                        true
                    }
                    // Not synced yet (another device still sending it), or
                    // damaged: the note shows a placeholder; tried again next
                    // time.
                    None => false,
                },
            )
        })?;
        for got in fetched {
            match got {
                true => report.images_pulled += 1,
                false => report.images_missing += 1,
            }
        }
        // Those no note has shown for long go, here and there.
        let old: Vec<String> = self
            .tend_attachments(&used, crate::now_ms())?
            .into_iter()
            .filter_map(|id| listed.get(&id).cloned())
            .collect();
        each(at_once, old, |name| {
            Ok(b.remove(&format!("{ATTACHMENTS}/{name}"))?)
        })?;
        Ok(report)
    }

    /// Merges a collection's records with its store on the server: both ways,
    /// or only from it for somebody who may not change it (`writes` false).
    /// Its key is the server's to give, so the store holds no format; a record
    /// sealed with a version not held here is left for later.
    pub fn sync_collection(
        &self,
        b: &dyn Backend,
        collection: &str,
        writes: bool,
    ) -> Result<SyncReport> {
        let space = Space::Collection(collection.to_string());
        self.space_version(&space)?;
        transact(b, |b| {
            let mut report = SyncReport::default();
            let sides = self.sides(b, &space)?;
            self.merge_sides(b, &space, &BTreeSet::new(), sides, writes, &mut report)?;
            Ok(report)
        })
    }

    /// Each record's versions in the store and here, with their clear kinds.
    fn sides(&self, b: &dyn Backend, space: &Space) -> Result<Sides> {
        // Each record's clear kind, from either side.
        let mut kinds: BTreeMap<String, String> = BTreeMap::new();
        // Remote versions of each record, with the files they came from.
        let mut remote: BTreeMap<String, Vec<(String, Version)>> = BTreeMap::new();
        let mut stale = BTreeSet::new();
        let mut unreadable = 0;
        let current = self.space_version(space)?;
        let names: Vec<(String, String)> = b
            .list(RECORDS)?
            .into_iter()
            .filter_map(|name| file_id(&name).map(|id| (id.to_string(), name.clone())))
            .collect();
        let files = each(b.parallel(), names, |(id, name)| {
            let bytes = b.read(&format!("{RECORDS}/{name}"))?;
            Ok(bytes.map(|bytes| (id, name, bytes)))
        })?;
        for (id, name, bytes) in files.into_iter().flatten() {
            let (kind, version) = match self.version_in(space, &id, &bytes) {
                Ok(Some(found)) => found,
                Ok(None) => continue,
                // Not this vault's: left there, and the rest synced.
                Err(Error::Decrypt) if matches!(space, Space::Personal) => {
                    unreadable += 1;
                    continue;
                }
                Err(e) => return Err(e),
            };
            if serde_json::from_slice::<Envelope>(&bytes)
                .is_ok_and(|e| e.data.is_some() && e.key < current)
            {
                stale.insert(name.clone());
            }
            kinds.entry(id.clone()).or_insert(kind);
            remote.entry(id).or_default().push((name, version));
        }
        let mut local: BTreeMap<String, Version> = BTreeMap::new();
        for crate::RawRow {
            id,
            data,
            hlc,
            deleted,
            kind,
            key_ver,
        } in self.raw_rows_in(space)?
        {
            let v = self.row_version(space, key_ver, &id, &kind, &data, hlc, deleted)?;
            kinds.insert(id.clone(), kind);
            local.insert(id, v);
        }
        Ok(Sides {
            kinds,
            remote,
            local,
            stale,
            unreadable,
        })
    }

    /// Merges both sides and writes the result here and there. Gives the
    /// images the merged notes refer to.
    fn merge_sides(
        &self,
        b: &dyn Backend,
        space: &Space,
        held: &BTreeSet<String>,
        sides: Sides,
        writes: bool,
        report: &mut SyncReport,
    ) -> Result<BTreeSet<String>> {
        let Sides {
            kinds,
            mut remote,
            mut local,
            stale,
            ..
        } = sides;
        // The images the notes refer to once merged, to fetch the missing.
        let mut used: BTreeSet<String> = BTreeSet::new();
        // Every record is merged before any is written, so the notes' texts
        // lost to an edit made without seeing them are kept as notes of
        // their own (docs/design/note-conflicts.md).
        let mut queue: VecDeque<Pending> = VecDeque::new();
        let mut lost: Vec<(String, Record)> = Vec::new();
        let ids: BTreeSet<String> = remote.keys().chain(local.keys()).cloned().collect();
        for id in ids {
            if held.contains(&id) {
                if let Some(Version::Live(r)) = local.get(&id) {
                    used.extend(r.attachment_refs());
                }
                continue;
            }
            let here = local.remove(&id);
            let there = remote.remove(&id).unwrap_or_default();
            let mut merged = here.clone();
            for (_, v) in &there {
                merged = Some(match merged {
                    Some(m) => {
                        let (m, text) = merge(m, v.clone());
                        lost.extend(text.map(|r| (id.clone(), r)));
                        m
                    }
                    None => v.clone(),
                });
            }
            let Some(merged) = merged else { continue };
            let stale = there.iter().any(|(name, _)| stale.contains(name));
            queue.push_back(Pending {
                id,
                here,
                there,
                merged,
                stale,
            });
        }
        self.keep_copies(space, lost, held, &mut queue, report)?;
        // Written several at once where the store takes it. The texts a
        // write lost to another device's become notes, written after.
        while !queue.is_empty() {
            let wave: Vec<Pending> = queue.drain(..).collect();
            let wave = if writes && b.batch() > 1 {
                self.settle_batched(b, space, wave, &kinds)?
            } else {
                each(b.parallel(), wave, |p| {
                    self.settle(b, space, p, &kinds, writes)
                })?
            };
            for settled in wave {
                used.extend(settled.used);
                report.pulled += settled.pulled;
                report.pushed += settled.pushed;
                self.keep_copies(space, settled.lost, held, &mut queue, report)?;
            }
        }
        Ok(used)
    }

    /// A record row's version.
    #[allow(clippy::too_many_arguments)]
    fn row_version(
        &self,
        space: &Space,
        key_ver: i64,
        id: &str,
        kind: &str,
        data: &[u8],
        hlc: String,
        deleted: bool,
    ) -> Result<Version> {
        Ok(if deleted {
            Version::Gone(hlc)
        } else {
            let plain = self.open_row(space, key_ver, id, kind, data)?;
            Version::Live(serde_json::from_slice(&plain)?)
        })
    }

    /// The record `id` as kept here.
    fn version_here(&self, space: &Space, id: &str) -> Result<Option<Version>> {
        for row in self.raw_rows_in(space)? {
            if row.id == id {
                let v = self.row_version(
                    space,
                    row.key_ver,
                    &row.id,
                    &row.kind,
                    &row.data,
                    row.hlc,
                    row.deleted,
                )?;
                return Ok(Some(v));
            }
        }
        Ok(None)
    }

    /// Keeps a merged record here and in the store.
    fn settle(
        &self,
        b: &dyn Backend,
        space: &Space,
        p: Pending,
        kinds: &BTreeMap<String, String>,
        writes: bool,
    ) -> Result<Settled> {
        let (mut settled, write) = self.settle_here(space, p, kinds, writes)?;
        if let Some(w) = write {
            self.write_record(b, space, w, None, &mut settled)?;
        }
        Ok(settled)
    }

    /// As [`Vault::settle`] for a wave of records, written to the store
    /// [`Backend::batch`] at a time. Those another device wrote meanwhile
    /// are merged with theirs and written again one by one.
    fn settle_batched(
        &self,
        b: &dyn Backend,
        space: &Space,
        wave: Vec<Pending>,
        kinds: &BTreeMap<String, String>,
    ) -> Result<Vec<Settled>> {
        let mut done = Vec::with_capacity(wave.len());
        let mut writes = Vec::new();
        for p in wave {
            let (settled, write) = self.settle_here(space, p, kinds, true)?;
            if let Some(w) = write {
                writes.push((done.len(), w));
            }
            done.push(settled);
        }
        let mut writes = writes.into_iter().peekable();
        while writes.peek().is_some() {
            let chunk: Vec<(usize, Write)> = writes.by_ref().take(b.batch()).collect();
            let files = chunk
                .iter()
                .map(|(_, w)| Ok((w.path(), self.envelope(space, &w.id, &w.kind, &w.merged)?)))
                .collect::<Result<Vec<_>>>()?;
            let answers = b.replace_all(&files)?;
            if answers.len() != chunk.len() {
                return Err(Error::Sync(
                    "the store answered for other files than were written".into(),
                ));
            }
            for ((i, w), written) in chunk.into_iter().zip(answers) {
                self.write_record(b, space, w, Some(written), &mut done[i])?;
            }
        }
        Ok(done)
    }

    /// Keeps a merged record here; what is to be written to the store, if
    /// it is not as merged there.
    fn settle_here(
        &self,
        space: &Space,
        p: Pending,
        kinds: &BTreeMap<String, String>,
        writes: bool,
    ) -> Result<(Settled, Option<Write>)> {
        let Pending {
            id,
            here,
            there,
            merged,
            stale,
        } = p;
        let mut settled = Settled::default();
        if let Version::Live(r) = &merged {
            settled.used.extend(r.attachment_refs());
        }
        let kind = match &merged {
            Version::Live(r) => clear_kind(&r.kind).to_string(),
            Version::Gone(_) => kinds.get(&id).cloned().unwrap_or_else(|| "other".into()),
        };
        if !here.as_ref().is_some_and(|h| h.same(&merged)) {
            self.store_version_in(space, &id, &kind, &merged)?;
            settled.pulled += 1;
        }
        let canonical = format!("{id}.sw");
        let up_to_date =
            !stale && there.len() == 1 && there[0].0 == canonical && there[0].1.same(&merged);
        let write = (!up_to_date && writes).then_some(Write {
            id,
            kind,
            merged,
            there,
        });
        Ok((settled, write))
    }

    /// Writes a record to the store; `written`: how a write of it already
    /// tried (in a batch) went. One another device wrote meanwhile is merged
    /// with theirs and written again.
    fn write_record(
        &self,
        b: &dyn Backend,
        space: &Space,
        w: Write,
        mut written: Option<bool>,
        settled: &mut Settled,
    ) -> Result<()> {
        let path = w.path();
        let Write {
            id,
            kind,
            mut merged,
            there,
        } = w;
        for _ in 0..REPLACE_TRIES {
            let done = match written.take() {
                Some(done) => done,
                None => b.replace(&path, &self.envelope(space, &id, &kind, &merged)?)?,
            };
            if done {
                break;
            }
            // Another device wrote it since the listing: theirs goes in,
            // and the write is tried again.
            if let Some(bytes) = b.read(&path)?
                && let Some((_, theirs)) = self.version_in(space, &id, &bytes)?
            {
                let (m, text) = merge(merged, theirs);
                merged = m;
                settled.lost.extend(text.map(|r| (id.clone(), r)));
                self.store_version_in(space, &id, &kind, &merged)?;
                settled.pulled += 1;
            }
        }
        let canonical = format!("{id}.sw");
        for (name, _) in &there {
            if *name != canonical {
                b.remove(&format!("{RECORDS}/{name}"))?;
            }
        }
        settled.pushed += 1;
        Ok(())
    }

    /// Keeps each text `lost` as a note of its own, to merge and write with
    /// the others. One already there (another device made it, or it was
    /// deleted since) is merged with, so it is made once.
    fn keep_copies(
        &self,
        space: &Space,
        lost: Vec<(String, Record)>,
        held: &BTreeSet<String>,
        queue: &mut VecDeque<Pending>,
        report: &mut SyncReport,
    ) -> Result<()> {
        for (note, text) in lost {
            let Some((id, copy)) = copy_of(&note, &text) else {
                continue;
            };
            if held.contains(&id) {
                continue;
            }
            let copy = Version::Live(copy);
            if let Some(p) = queue.iter_mut().find(|p| p.id == id) {
                p.merged = merge(p.merged.clone(), copy).0;
                continue;
            }
            let here = self.version_here(space, &id)?;
            let merged = match &here {
                Some(h) => merge(h.clone(), copy).0,
                None => copy,
            };
            if here.as_ref().is_some_and(|h| h.same(&merged)) {
                continue;
            }
            if here.is_none()
                && let Version::Live(r) = &merged
            {
                report.copies.push(r.name.clone());
            }
            queue.push_back(Pending {
                id,
                here,
                there: Vec::new(),
                merged,
                stale: false,
            });
        }
        Ok(())
    }

    /// The record `id` in a synced file's `bytes`, with its clear kind; None
    /// for a file that is not one of this space's records.
    fn version_in(
        &self,
        space: &Space,
        id: &str,
        bytes: &[u8],
    ) -> Result<Option<(String, Version)>> {
        let env: Envelope = serde_json::from_slice(bytes)?;
        if env.id != id || env.space != space.id() || !matches!(env.kind.as_str(), "host" | "other")
        {
            return Ok(None);
        }
        let version = match env.data {
            Some(d) => {
                let sealed = B64.decode(d).map_err(|_| Error::Decrypt)?;
                // The personal space has one key, whatever the file says.
                let ver = match space {
                    Space::Personal => KEY_VERSION,
                    Space::Collection(_) => env.key,
                };
                // A collection's record under a key not held here yet: left
                // for when it is.
                if matches!(space, Space::Collection(_)) && self.space_key(space, ver).is_err() {
                    return Ok(None);
                }
                let plain = self.open_row(space, ver, id, &env.kind, &sealed)?;
                Version::Live(serde_json::from_slice(&plain)?)
            }
            None => Version::Gone(env.hlc.clone()),
        };
        self.clock.observe(version.newest());
        Ok(Some((env.kind, version)))
    }

    fn envelope(&self, space: &Space, id: &str, kind: &str, v: &Version) -> Result<Vec<u8>> {
        let mut key = self.space_version(space)?;
        let data = match v {
            Version::Live(r) => {
                let plain = Zeroizing::new(serde_json::to_vec(r)?);
                let (ver, sealed) = self.seal_row(space, id, kind, &plain)?;
                key = ver;
                Some(B64.encode(sealed))
            }
            Version::Gone(_) => None,
        };
        Ok(serde_json::to_vec(&Envelope {
            id: id.into(),
            kind: kind.into(),
            space: space.id().into(),
            key,
            hlc: v.newest().into(),
            data,
        })?)
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::MemoryKeys;
    use std::sync::Arc;

    fn field(val: &str, t: &str) -> Field {
        Field {
            val: val.into(),
            t: t.into(),
            ..Default::default()
        }
    }

    fn rec(fields: &[(&str, &str, &str)]) -> Version {
        Version::Live(Record {
            v: 1,
            kind: "password".into(),
            name: "n".into(),
            f: fields
                .iter()
                .map(|(k, v, t)| (k.to_string(), field(v, t)))
                .collect(),
        })
    }

    fn vals(v: &Version) -> Vec<(String, String)> {
        match v {
            Version::Live(r) => {
                r.f.iter()
                    .map(|(k, f)| (k.clone(), f.val.clone()))
                    .collect()
            }
            Version::Gone(t) => vec![("gone".into(), t.clone())],
        }
    }

    #[test]
    fn merging_keeps_each_fields_newest_in_any_order() {
        let a = rec(&[("user", "deploy", "1-0-a"), ("port", "22", "5-0-a")]);
        let b = rec(&[("user", "root", "3-0-b"), ("port", "2222", "2-0-b")]);
        let ab = merge(a.clone(), b.clone()).0;
        let ba = merge(b, a).0;
        assert_eq!(vals(&ab), vals(&ba));
        assert_eq!(
            vals(&ab),
            [("port".into(), "22".into()), ("user".into(), "root".into())]
        );
    }

    #[test]
    fn deletion_wins_over_older_edits_but_not_newer_ones() {
        let r = rec(&[("password", "x", "3-0-a")]);
        assert!(matches!(
            merge(r.clone(), Version::Gone("4-0-b".into())).0,
            Version::Gone(_)
        ));
        assert!(matches!(
            merge(Version::Gone("2-0-b".into()), r).0,
            Version::Live(_)
        ));
    }

    #[test]
    fn conflict_copies_count_as_the_same_record() {
        assert_eq!(
            file_id("0189abcdef0123456789abcd.sw"),
            Some("0189abcdef0123456789abcd")
        );
        assert_eq!(
            file_id("0189abcdef0123456789abcd (conflicted copy).sw"),
            Some("0189abcdef0123456789abcd")
        );
        assert_eq!(file_id("notes.txt"), None);
    }

    fn temp(name: &str) -> PathBuf {
        let dir =
            std::env::temp_dir().join(format!("shellwing-sync-{}-{name}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).expect("dir");
        dir
    }

    /// Another device's vault at the place, and this one starts over there:
    /// that vault's files go, this one's go up, and the other device's own
    /// copy stays on it.
    #[test]
    fn a_vault_starts_over_where_another_synced() {
        let dir = temp("start-over");
        let folder = Folder::new(&dir.join("shared"));
        let (keys_a, keys_b) = (MemoryKeys::default(), MemoryKeys::default());
        let a = Vault::open(&dir.join("a.db"), &keys_a).expect("a");
        let b = Vault::open(&dir.join("b.db"), &keys_b).expect("b");
        a.set_password("deploy@old", "from-a").expect("save");
        a.start_sync(&folder).expect("start a");
        a.sync(&folder).expect("sync a");
        assert_eq!(b.folder_state(&folder).expect("state"), FolderState::Other);

        b.set_password("deploy@new", "from-b").expect("save");
        let rk = b.start_over_at(&folder).expect("start over").to_string();
        assert_eq!(b.folder_state(&folder).expect("state"), FolderState::Ours);
        b.sync(&folder).expect("sync b");

        // A third device joining finds B's vault alone.
        let c = Vault::open(&dir.join("c.db"), &MemoryKeys::default()).expect("c");
        c.join(&folder, &rk).expect("join");
        c.sync(&folder).expect("sync c");
        let password = |v: &Vault, t: &str| v.password(t).expect("read").map(|p| p.to_string());
        assert_eq!(password(&c, "deploy@new").as_deref(), Some("from-b"));
        assert_eq!(password(&c, "deploy@old"), None, "A's records went");
        // A's own copy stays; at the place, it is another vault now, and A
        // syncing there is refused: it writes nothing more.
        assert_eq!(password(&a, "deploy@old").as_deref(), Some("from-a"));
        assert_eq!(a.folder_state(&folder).expect("state"), FolderState::Other);
        a.set_password("deploy@later", "late").expect("save");
        assert!(matches!(a.sync(&folder), Err(Error::OtherVault)));

        // A record A sealed as B started over (its round was under way):
        // left alone, and the rest syncs.
        let stray = a_record_of(&a);
        std::fs::write(
            dir.join("shared/shellwing/records").join(&stray.0),
            &stray.1,
        )
        .expect("stray");
        let report = b.sync(&folder).expect("sync b with a stray");
        assert_eq!(report.unreadable, 1);
        assert_eq!(password(&b, "deploy@later"), None);
    }

    /// A record file of `v`, as it would write one: its name and bytes,
    /// sealed with `v`'s key.
    fn a_record_of(v: &Vault) -> (String, Vec<u8>) {
        let elsewhere = temp("a-record-of");
        let folder = Folder::new(&elsewhere);
        v.start_sync(&folder).expect("start");
        v.sync(&folder).expect("sync");
        let name = folder
            .list(RECORDS)
            .expect("list")
            .into_iter()
            .next()
            .expect("a record");
        let bytes = folder
            .read(&format!("{RECORDS}/{name}"))
            .expect("read")
            .expect("there");
        (name, bytes)
    }

    #[test]
    fn a_held_record_waits_until_let_go() {
        let dir = temp("held");
        let folder = Folder::new(&dir.join("shared"));
        let (keys_a, keys_b) = (MemoryKeys::default(), MemoryKeys::default());
        let a = Vault::open(&dir.join("a.db"), &keys_a).expect("a");
        let b = Vault::open(&dir.join("b.db"), &keys_b).expect("b");
        let rk = a.start_sync(&folder).expect("start").to_string();
        b.join(&folder, &rk).expect("join");
        let mut note = crate::Note {
            id: String::new(),
            title: "Runbook".into(),
            category: String::new(),
            format: crate::NoteFormat::Markdown,
            hosts: vec![],
            sensitive: false,
            shown_to_ai: false,
            changed: String::new(),
            size: 0,
        };
        note.id = a.save_note(&note, Some("v1")).expect("save");
        a.sync(&folder).expect("sync a");
        b.sync(&folder).expect("sync b");
        let text = |v: &Vault| v.note_text(&note.id).expect("read").map(|t| t.to_string());
        assert_eq!(text(&b).as_deref(), Some("v1"));

        // Open in its window on A: edited, but held from syncs.
        a.save_note(&note, Some("v2")).expect("edit");
        let held: BTreeSet<String> = [note.id.clone()].into();
        a.sync_holding(&folder, &held).expect("sync a, held");
        b.sync(&folder).expect("sync b");
        assert_eq!(text(&b).as_deref(), Some("v1"), "not out while held");
        // Its window closed: let go, it goes.
        a.sync(&folder).expect("sync a");
        b.sync(&folder).expect("sync b");
        assert_eq!(text(&b).as_deref(), Some("v2"));
    }

    /// iCloud Drive, for a test: puts the file back where its placeholder
    /// (holding its bytes here) was.
    fn bring_down(path: &Path) -> io::Result<()> {
        let stand_in = placeholder(path).expect("placeholder");
        std::fs::rename(stand_in, path)
    }

    /// iCloud Drive that never brings anything down.
    fn never(_: &Path) -> io::Result<()> {
        Ok(())
    }

    /// Leaves every file under `dir` only in iCloud: a placeholder instead.
    fn evict_all(dir: &Path) {
        for entry in std::fs::read_dir(dir).expect("list").flatten() {
            let path = entry.path();
            if path.is_dir() {
                evict_all(&path);
            } else if let Some(stand_in) = placeholder(&path) {
                std::fs::rename(&path, stand_in).expect("evict");
            }
        }
    }

    #[test]
    fn a_vault_kept_only_in_icloud_is_not_taken_for_missing() {
        let dir = temp("evicted");
        let shared = dir.join("shared");
        let folder = Folder::new(&shared);
        let (keys_a, keys_b) = (MemoryKeys::default(), MemoryKeys::default());
        let a = Vault::open(&dir.join("a.db"), &keys_a).expect("a");
        let b = Vault::open(&dir.join("b.db"), &keys_b).expect("b");
        a.set_password("deploy@web", "from-a").expect("save");
        let rk = a.start_sync(&folder).expect("start").to_string();
        a.sync(&folder).expect("sync a");

        // On another iPhone, iCloud Drive has none of it here yet.
        evict_all(&shared);
        let fetching = Folder {
            download: bring_down,
            ..Folder::new(&shared)
        };
        assert!(!fetching.list("records").expect("list").is_empty());
        assert_eq!(
            b.folder_state(&fetching).expect("state"),
            FolderState::Other
        );
        b.join(&fetching, &rk).expect("join");
        b.sync(&fetching).expect("sync b");
        let pw = b
            .password("deploy@web")
            .expect("read")
            .map(|p| p.to_string());
        assert_eq!(pw.as_deref(), Some("from-a"));

        // What iCloud does not bring down is a failed sync, not an empty
        // folder to start a vault in.
        evict_all(&shared);
        let stuck = Folder {
            download: never,
            wait: Duration::from_millis(50),
            ..Folder::new(&shared)
        };
        let e = stuck.read(FORMAT).expect_err("not here yet");
        assert_eq!(e.kind(), io::ErrorKind::TimedOut);
        assert!(b.folder_state(&stuck).is_err());
    }

    /// Counts the changes a watched folder tells of.
    #[cfg(not(any(target_os = "ios", target_os = "android")))]
    fn counting(folder: &Folder) -> (Watching, Arc<std::sync::atomic::AtomicUsize>) {
        let told = Arc::new(std::sync::atomic::AtomicUsize::new(0));
        let counting = told.clone();
        let watching = folder
            .watch(Arc::new(move || {
                counting.fetch_add(1, std::sync::atomic::Ordering::SeqCst);
            }))
            .expect("a folder tells");
        // The system's watch takes a while to start (FSEvents: most of a
        // second), and what comes before is not told. Where the folder is
        // there, another device's file until it is told; else a while.
        let root = folder.root.clone();
        if root.is_dir() {
            let probe = Folder {
                root: root.clone(),
                ..Folder::new(Path::new("/"))
            };
            let end = Instant::now() + Duration::from_secs(10);
            for n in 0.. {
                if told.load(std::sync::atomic::Ordering::SeqCst) > 0 {
                    break;
                }
                assert!(Instant::now() < end, "the folder's watch never started");
                probe.write(&format!("probe/{n}"), b"p").expect("probe");
                std::thread::sleep(Duration::from_millis(500));
            }
            std::thread::sleep(Duration::from_millis(800));
            told.store(0, std::sync::atomic::Ordering::SeqCst);
        } else {
            std::thread::sleep(Duration::from_secs(2));
        }
        (watching, told)
    }

    /// Waits up to 5 s for `told` to reach `n`, then a while for more.
    #[cfg(not(any(target_os = "ios", target_os = "android")))]
    fn told_reaches(told: &std::sync::atomic::AtomicUsize, n: usize) -> usize {
        let end = Instant::now() + Duration::from_secs(5);
        while told.load(std::sync::atomic::Ordering::SeqCst) < n && Instant::now() < end {
            std::thread::sleep(Duration::from_millis(20));
        }
        std::thread::sleep(Duration::from_millis(800));
        told.load(std::sync::atomic::Ordering::SeqCst)
    }

    /// What `told` says after a while that should bring nothing.
    #[cfg(not(any(target_os = "ios", target_os = "android")))]
    fn told_after_a_while(told: &std::sync::atomic::AtomicUsize) -> usize {
        std::thread::sleep(Duration::from_millis(1500));
        told.load(std::sync::atomic::Ordering::SeqCst)
    }

    #[test]
    #[cfg(not(any(target_os = "ios", target_os = "android")))]
    fn a_folder_tells_of_what_a_sync_tool_brings_until_dropped() {
        let dir = temp("folder-events");
        let here = Folder::new(&dir);
        // Another device's files, as a sync tool brings them.
        let tool = Folder::new(&dir);
        tool.write("format.json", b"{}").expect("write");
        let (watching, told) = counting(&here);
        assert!(watching.live(), "said to tell at once");
        assert_eq!(
            told.load(std::sync::atomic::Ordering::SeqCst),
            0,
            "nothing yet"
        );

        tool.write("records/a.sw", b"one").expect("write");
        tool.write("records/b.sw", b"two").expect("write");
        assert_eq!(told_reaches(&told, 1), 1, "two files at once: one change");
        tool.remove("records/a.sw").expect("remove");
        assert_eq!(told_reaches(&told, 2), 2, "a removal");
        // Hidden files are no change: half-written ones, iCloud's stand-ins.
        std::fs::write(dir.join("shellwing/records/.c.sw.1.tmp"), b"x").expect("write");
        std::fs::write(dir.join("shellwing/records/.d.sw.icloud"), b"x").expect("write");
        assert_eq!(told_after_a_while(&told), 2, "hidden");
        // Nor is reading.
        here.read("records/b.sw").expect("read");
        here.list("records").expect("list");
        assert_eq!(told_after_a_while(&told), 2, "read");

        drop(watching);
        std::thread::sleep(Duration::from_millis(1500));
        tool.write("records/e.sw", b"after").expect("write");
        assert_eq!(told_after_a_while(&told), 2, "nothing once dropped");
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    #[cfg(not(any(target_os = "ios", target_os = "android")))]
    fn what_this_device_wrote_is_not_told_back_but_others_over_it_are() {
        // Its own writes would wake a sync that finds nothing, each time.
        let dir = temp("folder-own");
        std::fs::create_dir_all(dir.join("shellwing")).expect("dir");
        let here = Folder::new(&dir);
        let (_watching, told) = counting(&here);
        here.write("format.json", b"{}").expect("write");
        here.write("records/a.sw", b"one").expect("write");
        here.write("records/b.sw", b"two").expect("write");
        here.remove("records/b.sw").expect("remove");
        assert_eq!(told_after_a_while(&told), 0, "its own");

        // Another device's write over one of them, and a removal.
        let tool = Folder::new(&dir);
        tool.write("records/a.sw", b"changed there").expect("write");
        assert_eq!(told_reaches(&told, 1), 1, "theirs over its own");
        tool.remove("records/a.sw").expect("remove");
        assert_eq!(told_reaches(&told, 2), 2, "removed there");
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    #[cfg(not(any(target_os = "ios", target_os = "android")))]
    fn a_folder_told_of_again_is_news_only_for_what_is_new_in_it() {
        // Windows tells of a folder for any change in it (a hidden file's
        // too), and inotify of a new folder only: what is in it is news
        // once, whichever way it is told.
        use notify::event::{EventKind, ModifyKind};
        let dir = temp("folder-news");
        let root = dir.join("shellwing");
        let tool = Folder::new(&dir);
        tool.write("records/a.sw", b"one").expect("write");
        let known = std::sync::Mutex::new(Known::default());
        let event =
            |path: PathBuf| notify::Event::new(EventKind::Modify(ModifyKind::Any)).add_path(path);
        let news = |path: PathBuf| folder_events::matters(&[&root], &known, &event(path));
        assert!(news(root.join("records")), "a.sw, unknown");
        assert!(!news(root.join("records")), "told already");
        assert!(
            !news(root.join("records/a.sw")),
            "the file's own event, after"
        );
        std::fs::write(root.join("records/.b.sw.1.tmp"), b"x").expect("write");
        assert!(!news(root.join("records")), "a hidden file in it");
        tool.write("records/c.sw", b"two").expect("write");
        assert!(news(root.join("records")), "c.sw");
        assert!(!news(root.join("records/c.sw")));
        tool.write("records/a.sw", b"changed").expect("write");
        assert!(news(root.join("records/a.sw")), "a.sw changed");
        tool.remove("records/a.sw").expect("remove");
        assert!(news(root.join("records/a.sw")), "a.sw gone");
        assert!(!news(root.join("records/a.sw")), "gone, told");
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    #[cfg(not(any(target_os = "ios", target_os = "android")))]
    fn a_sync_tool_that_keeps_writing_is_told_all_the_same() {
        let dir = temp("folder-busy-tool");
        std::fs::create_dir_all(dir.join("shellwing")).expect("dir");
        let here = Folder::new(&dir);
        let (_watching, told) = counting(&here);
        // A write every 100 ms for 4 s: never quiet for the 300 ms that
        // ends a gathering, so told after its longest instead.
        let tool = Folder::new(&dir);
        let started = Instant::now();
        let mut n = 0;
        while started.elapsed() < Duration::from_secs(4) {
            tool.write(&format!("records/{n}.sw"), b"x").expect("write");
            n += 1;
            std::thread::sleep(Duration::from_millis(100));
        }
        assert!(
            told.load(std::sync::atomic::Ordering::SeqCst) >= 1,
            "told while it kept writing"
        );
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    #[cfg(not(any(target_os = "ios", target_os = "android")))]
    fn a_folder_not_made_yet_is_watched_once_it_comes() {
        let dir = temp("folder-events-later");
        let here = Folder::new(&dir);
        // Beside the place: not its business.
        std::fs::create_dir_all(dir.join("Photos")).expect("dir");
        let (_watching, told) = counting(&here);
        std::fs::write(dir.join("Photos/cat.jpg"), b"x").expect("write");
        std::fs::write(dir.join("notes.txt"), b"x").expect("write");
        assert_eq!(told_after_a_while(&told), 0, "others' files");

        // Another device starts syncing there: told, and what comes in it.
        Folder::new(&dir)
            .write("format.json", b"{}")
            .expect("write");
        let came = told_reaches(&told, 1);
        assert!(came >= 1, "the folder came");
        Folder::new(&dir)
            .write("records/a.sw", b"one")
            .expect("write");
        assert!(told_reaches(&told, came + 1) > came, "what came in it");
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    #[cfg(not(any(target_os = "ios", target_os = "android")))]
    fn a_sync_with_nothing_new_writes_nothing_so_its_own_events_end() {
        // A sync's own writes are told back to it: harmless as long as the
        // sync they wake, with nothing new, writes nothing.
        let dir = temp("folder-quiet");
        let place = Folder::new(&dir);
        let keys = MemoryKeys::default();
        let a = Vault::open(&dir.join("a.db"), &keys).expect("a");
        a.set_password("deploy@web", "from-a").expect("save");
        a.start_sync(&place).expect("start");
        a.sync(&place).expect("sync");
        a.sync(&place).expect("sync");
        let (_watching, told) = counting(&place);
        a.sync(&place).expect("sync");
        assert_eq!(told_after_a_while(&told), 0, "a quiet sync wrote something");
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    fn a_file_kept_only_in_icloud_is_listed_once_and_removed_with_its_placeholder() {
        let dir = temp("placeholders");
        let folder = Folder::new(&dir);
        folder.write("records/a", b"a").expect("write");
        folder.write("records/b", b"b").expect("write");
        let records = dir.join("shellwing/records");
        std::fs::rename(records.join("b"), records.join(".b.icloud")).expect("evict");
        // Both there for a moment, as while iCloud Drive brings it down.
        std::fs::write(records.join(".a.icloud"), b"a").expect("stand-in");
        std::fs::write(records.join(".c.tmp"), b"half").expect("ours");
        assert_eq!(folder.list("records").expect("list"), ["a", "b"]);

        folder.remove("records/b").expect("remove");
        assert!(!records.join(".b.icloud").exists());
        assert_eq!(folder.list("records").expect("list"), ["a"]);
    }

    #[test]
    fn two_devices_share_secrets_through_a_folder() {
        let dir = temp("two");
        let folder = Folder::new(&dir.join("shared"));
        let (keys_a, keys_b) = (MemoryKeys::default(), MemoryKeys::default());
        let a = Vault::open(&dir.join("a.db"), &keys_a).expect("a");
        let b = Vault::open(&dir.join("b.db"), &keys_b).expect("b");
        a.set_password("deploy@web", "from-a").expect("save");
        b.set_password("root@db", "from-b").expect("save");

        // A starts; B sees another vault and joins with the recovery key.
        let rk = a.start_sync(&folder).expect("start").to_string();
        a.sync(&folder).expect("sync a");
        assert_eq!(b.folder_state(&folder).expect("state"), FolderState::Other);
        assert!(matches!(
            b.join(&folder, "0000-0000"),
            Err(Error::WrongRecoveryKey)
        ));
        b.join(&folder, &rk).expect("join");
        assert_eq!(b.folder_state(&folder).expect("state"), FolderState::Ours);
        b.sync(&folder).expect("sync b");
        a.sync(&folder).expect("sync a again");
        let pw = |v: &Vault, t: &str| v.password(t).expect("read").map(|p| p.to_string());
        assert_eq!(pw(&a, "root@db").as_deref(), Some("from-b"));
        assert_eq!(pw(&b, "deploy@web").as_deref(), Some("from-a"));

        // An edit and a deletion travel too.
        b.set_password("deploy@web", "changed-on-b").expect("edit");
        let gone = a
            .items()
            .expect("items")
            .into_iter()
            .find_map(|i| match i {
                crate::Item::Password { id, target } if target == "root@db" => Some(id),
                _ => None,
            })
            .expect("id");
        a.delete(&gone).expect("delete");
        b.sync(&folder).expect("sync");
        a.sync(&folder).expect("sync");
        b.sync(&folder).expect("sync");
        assert_eq!(pw(&a, "deploy@web").as_deref(), Some("changed-on-b"));
        assert_eq!(pw(&b, "root@db"), None);

        // Nothing readable in the folder.
        for entry in std::fs::read_dir(dir.join("shared/shellwing/records")).expect("dir") {
            let raw = std::fs::read(entry.expect("entry").path()).expect("read");
            let has = |s: &str| raw.windows(s.len()).any(|w| w == s.as_bytes());
            assert!(!has("changed-on-b") && !has("deploy@web"));
        }
        // A second sync with nothing new writes nothing.
        assert_eq!(a.sync(&folder).expect("idle"), SyncReport::default());
    }

    #[test]
    fn a_strong_passphrase_joins_a_new_device() {
        let dir = temp("passphrase");
        let folder = Folder::new(&dir.join("shared"));
        let (keys_a, keys_b) = (MemoryKeys::default(), MemoryKeys::default());
        let a = Vault::open(&dir.join("a.db"), &keys_a).expect("a");
        let b = Vault::open(&dir.join("b.db"), &keys_b).expect("b");
        a.set_password("deploy@web", "from-a").expect("save");
        assert!(matches!(
            a.let_passphrase_join(&folder, Some("correct horse battery")),
            Err(Error::NotSynced)
        ));
        let rk = a.start_sync(&folder).expect("start").to_string();
        a.sync(&folder).expect("sync a");
        assert!(!b.passphrase_joins(&folder).expect("read"));

        for weak in ["password123456", "qwertyuiop", "shellwing"] {
            assert!(
                matches!(
                    a.let_passphrase_join(&folder, Some(weak)),
                    Err(Error::GuessablePassphrase(_))
                ),
                "{weak}"
            );
        }
        let strong = "tangerine copper lantern 49";
        assert!(crate::passphrase_strength(strong) >= 3);
        a.let_passphrase_join(&folder, Some(strong)).expect("let");
        assert!(b.passphrase_joins(&folder).expect("read"));
        let format =
            std::fs::read_to_string(dir.join("shared/shellwing/format.json")).expect("format");
        assert!(!format.contains("tangerine"), "{format}");

        assert!(matches!(
            b.join_with_passphrase(&folder, "tangerine copper lantern 48"),
            Err(Error::WrongPassphrase)
        ));
        b.join_with_passphrase(&folder, strong).expect("join");
        assert_eq!(b.folder_state(&folder).expect("state"), FolderState::Ours);
        assert_eq!(
            b.recovery_key().expect("rk").map(|k| k.to_string()),
            Some(rk),
            "the same recovery key on both"
        );
        b.sync(&folder).expect("sync b");
        assert_eq!(
            b.password("deploy@web")
                .expect("read")
                .map(|p| p.to_string())
                .as_deref(),
            Some("from-a")
        );

        // Stopping takes it out of the folder; a sync keeps it out.
        a.let_passphrase_join(&folder, None).expect("stop");
        a.sync(&folder).expect("sync");
        assert!(!b.passphrase_joins(&folder).expect("read"));
        let _ = std::fs::remove_dir_all(&dir);
    }

    /// A folder where another device writes between this one's listing and
    /// its write of the record `on`, as a server's conditional write would
    /// report.
    struct Racing<'a> {
        inner: Folder,
        meanwhile: std::sync::Mutex<Option<Box<dyn FnOnce() + Send + 'a>>>,
        on: String,
        at_once: usize,
        /// Records written in one request; how many, request by request.
        batch: usize,
        batches: std::sync::Mutex<Vec<usize>>,
    }

    impl Backend for Racing<'_> {
        fn parallel(&self) -> usize {
            self.at_once
        }
        fn batch(&self) -> usize {
            self.batch
        }
        fn replace_all(&self, files: &[(String, Vec<u8>)]) -> io::Result<Vec<bool>> {
            self.batches.lock().expect("lock").push(files.len());
            files
                .iter()
                .map(|(name, data)| self.replace(name, data))
                .collect()
        }
        fn list(&self, dir: &str) -> io::Result<Vec<String>> {
            self.inner.list(dir)
        }
        fn read(&self, name: &str) -> io::Result<Option<Vec<u8>>> {
            self.inner.read(name)
        }
        fn write(&self, name: &str, data: &[u8]) -> io::Result<()> {
            self.inner.write(name, data)
        }
        fn remove(&self, name: &str) -> io::Result<()> {
            self.inner.remove(name)
        }
        fn replace(&self, name: &str, data: &[u8]) -> io::Result<bool> {
            let other = (name == self.on)
                .then(|| self.meanwhile.lock().expect("lock").take())
                .flatten();
            match other {
                Some(write_theirs) => {
                    write_theirs();
                    Ok(false)
                }
                None => self.inner.replace(name, data),
            }
        }
    }

    #[test]
    fn a_record_written_meanwhile_is_taken_in_before_writing_again() {
        written_meanwhile("racing", 1);
    }

    #[test]
    fn a_record_written_meanwhile_is_taken_in_when_writing_several_at_once() {
        written_meanwhile("racing-several", 8);
    }

    #[test]
    fn records_go_in_batches_and_one_written_meanwhile_is_taken_in() {
        let batches = written_meanwhile_in("racing-batches", 1, 5);
        // The thirteen A changed, five a request; the one B wrote meanwhile
        // is written again on its own, not in a batch.
        assert_eq!(batches, [5, 5, 3]);
    }

    fn written_meanwhile(name: &str, at_once: usize) {
        let batches = written_meanwhile_in(name, at_once, 1);
        assert!(batches.is_empty(), "no batches: {batches:?}");
    }

    /// The batches the syncing device wrote.
    fn written_meanwhile_in(name: &str, at_once: usize, batch: usize) -> Vec<usize> {
        let dir = temp(name);
        let folder = Folder::new(&dir.join("shared"));
        let (keys_a, keys_b) = (MemoryKeys::default(), MemoryKeys::default());
        let a = Vault::open(&dir.join("a.db"), &keys_a).expect("a");
        let b = Vault::open(&dir.join("b.db"), &keys_b).expect("b");
        a.set_password("deploy@web", "first").expect("save");
        let rk = a.start_sync(&folder).expect("start").to_string();
        a.sync(&folder).expect("sync a");
        b.join(&folder, &rk).expect("join");
        b.sync(&folder).expect("sync b");
        let on = match folder.list(RECORDS).expect("list").as_slice() {
            [name] => format!("{RECORDS}/{name}"),
            names => panic!("one record: {names:?}"),
        };

        // Others for A to write beside it, several at once.
        for i in 0..12 {
            a.set_password(&format!("h{i}@web"), "x").expect("save");
        }
        // A changes it; B changes it later, and writes it while A syncs.
        a.set_password("deploy@web", "from-a").expect("edit a");
        // Later by the clock: B's edit is the newer.
        std::thread::sleep(std::time::Duration::from_millis(5));
        b.set_password("deploy@web", "from-b").expect("edit b");
        let racing = Racing {
            inner: Folder::new(&dir.join("shared")),
            meanwhile: std::sync::Mutex::new(Some(Box::new(|| {
                b.sync(&Folder::new(&dir.join("shared")))
                    .expect("b meanwhile");
            }))),
            on,
            at_once,
            batch,
            batches: Default::default(),
        };
        let report = a.sync(&racing).expect("sync a");
        let batches = racing.batches.lock().expect("lock").clone();
        assert!(report.pulled >= 1, "B's write was taken in: {report:?}");
        let pw = |v: &Vault| {
            v.password("deploy@web")
                .expect("read")
                .map(|p| p.to_string())
        };
        assert_eq!(pw(&a).as_deref(), Some("from-b"), "the newer edit, at once");
        b.sync(&folder).expect("sync b");
        assert_eq!(pw(&b).as_deref(), Some("from-b"));
        assert_eq!(
            b.password("h11@web").expect("read").map(|p| p.to_string()),
            Some("x".into())
        );
        let _ = std::fs::remove_dir_all(&dir);
        batches
    }

    #[test]
    fn each_keeps_the_order_and_its_limit() {
        use std::sync::atomic::AtomicUsize;
        let now = AtomicUsize::new(0);
        let most = AtomicUsize::new(0);
        let done = each(4, (0..40).collect(), |i: usize| {
            let n = now.fetch_add(1, Ordering::SeqCst) + 1;
            most.fetch_max(n, Ordering::SeqCst);
            std::thread::sleep(std::time::Duration::from_millis(5));
            now.fetch_sub(1, Ordering::SeqCst);
            Ok(i * 2)
        })
        .expect("each");
        assert_eq!(done, (0..40).map(|i| i * 2).collect::<Vec<_>>());
        let most = most.load(Ordering::SeqCst);
        assert!((2..=4).contains(&most), "at once: {most}");
    }

    #[test]
    fn each_stops_at_an_error_and_gives_the_first() {
        use std::sync::atomic::AtomicUsize;
        let started = AtomicUsize::new(0);
        let failed = each(4, (0..100).collect(), |i: usize| {
            started.fetch_add(1, Ordering::SeqCst);
            std::thread::sleep(std::time::Duration::from_millis(2));
            match i {
                3 => Err(Error::Sync("three".into())),
                7 => Err(Error::Sync("seven".into())),
                _ => Ok(i),
            }
        });
        assert!(matches!(failed, Err(Error::Sync(e)) if e == "three"));
        assert!(started.load(Ordering::SeqCst) < 100, "it stopped");
        // One at a time: nothing after the error is started.
        let started = AtomicUsize::new(0);
        let failed = each(1, (0..10).collect(), |i: usize| {
            started.fetch_add(1, Ordering::SeqCst);
            if i == 3 {
                Err(Error::Sync("three".into()))
            } else {
                Ok(i)
            }
        });
        assert!(failed.is_err());
        assert_eq!(started.load(Ordering::SeqCst), 4);
    }

    /// A folder whose every request takes a while, as over the network,
    /// counting how many run at once.
    struct Slow {
        inner: Folder,
        at_once: usize,
        now: std::sync::atomic::AtomicUsize,
        most: std::sync::atomic::AtomicUsize,
    }

    impl Slow {
        fn new(dir: &Path, at_once: usize) -> Slow {
            Slow {
                inner: Folder::new(dir),
                at_once,
                now: Default::default(),
                most: Default::default(),
            }
        }
        fn slowly<T>(&self, f: impl FnOnce() -> T) -> T {
            let n = self.now.fetch_add(1, Ordering::SeqCst) + 1;
            self.most.fetch_max(n, Ordering::SeqCst);
            std::thread::sleep(std::time::Duration::from_millis(10));
            let answer = f();
            self.now.fetch_sub(1, Ordering::SeqCst);
            answer
        }
    }

    impl Backend for Slow {
        fn parallel(&self) -> usize {
            self.at_once
        }
        fn list(&self, dir: &str) -> io::Result<Vec<String>> {
            self.inner.list(dir)
        }
        fn read(&self, name: &str) -> io::Result<Option<Vec<u8>>> {
            self.slowly(|| self.inner.read(name))
        }
        fn write(&self, name: &str, data: &[u8]) -> io::Result<()> {
            self.slowly(|| self.inner.write(name, data))
        }
        fn remove(&self, name: &str) -> io::Result<()> {
            self.slowly(|| self.inner.remove(name))
        }
    }

    #[test]
    fn a_store_over_the_network_is_read_and_written_several_files_at_once() {
        let dir = temp("several");
        let (_, a, b) = two_devices(&dir);
        for i in 0..24 {
            a.set_password(&format!("h{i}@web"), &format!("pw{i}"))
                .expect("save");
        }
        let slow = Slow::new(&dir.join("shared"), 8);
        let report = a.sync(&slow).expect("sync a");
        assert_eq!(report.pushed, 24);
        let most = slow.most.load(Ordering::SeqCst);
        assert!((2..=8).contains(&most), "writes at once: {most}");

        let slow = Slow::new(&dir.join("shared"), 8);
        let report = b.sync(&slow).expect("sync b");
        assert_eq!(report.pulled, 24);
        let most = slow.most.load(Ordering::SeqCst);
        assert!((2..=8).contains(&most), "reads at once: {most}");
        for i in [0, 11, 23] {
            assert_eq!(
                b.password(&format!("h{i}@web"))
                    .expect("read")
                    .map(|p| p.to_string()),
                Some(format!("pw{i}"))
            );
        }

        // One at a time where the store says so.
        a.set_password("h0@web", "again").expect("edit");
        a.set_password("h1@web", "again").expect("edit");
        let slow = Slow::new(&dir.join("shared"), 1);
        a.sync(&slow).expect("sync a");
        assert_eq!(slow.most.load(Ordering::SeqCst), 1);
        let _ = std::fs::remove_dir_all(&dir);
    }

    /// Records the names written, in order.
    struct Recording {
        inner: Folder,
        written: std::sync::Mutex<Vec<String>>,
    }

    impl Backend for Recording {
        fn list(&self, dir: &str) -> io::Result<Vec<String>> {
            self.inner.list(dir)
        }
        fn read(&self, name: &str) -> io::Result<Option<Vec<u8>>> {
            self.inner.read(name)
        }
        fn write(&self, name: &str, data: &[u8]) -> io::Result<()> {
            self.written.lock().expect("lock").push(name.to_string());
            self.inner.write(name, data)
        }
        fn remove(&self, name: &str) -> io::Result<()> {
            self.inner.remove(name)
        }
        fn replace(&self, name: &str, data: &[u8]) -> io::Result<bool> {
            self.written.lock().expect("lock").push(name.to_string());
            self.inner.replace(name, data)
        }
    }

    /// A small PNG: its signature, then bytes enough to stand for one.
    fn png(n: u8) -> Vec<u8> {
        let mut b = b"\x89PNG\r\n\x1a\n".to_vec();
        b.extend(std::iter::repeat_n(n, 200));
        b
    }

    /// A Markdown note showing `images`, saved in `v`: its id.
    fn note_showing(v: &Vault, images: &[&str]) -> String {
        let text: Vec<String> = images.iter().map(|id| crate::attachment_line(id)).collect();
        let note = crate::Note {
            id: String::new(),
            title: "Disk usage".into(),
            category: String::new(),
            format: crate::NoteFormat::Markdown,
            hosts: vec![],
            sensitive: false,
            shown_to_ai: false,
            changed: String::new(),
            size: 0,
        };
        v.save_note(&note, Some(&text.join("\n"))).expect("note")
    }

    /// Two devices of one vault, syncing through a folder in `dir`.
    fn two_devices(dir: &Path) -> (Folder, Vault, Vault) {
        let folder = Folder::new(&dir.join("shared"));
        let a = Vault::open(&dir.join("a.db"), &MemoryKeys::default()).expect("a");
        let b = Vault::open(&dir.join("b.db"), &MemoryKeys::default()).expect("b");
        let rk = a.start_sync(&folder).expect("start").to_string();
        b.join(&folder, &rk).expect("join");
        (folder, a, b)
    }

    #[test]
    fn an_image_goes_with_its_note_and_before_it() {
        let dir = temp("image");
        let (folder, a, b) = two_devices(&dir);
        let id = a.add_attachment(&png(1)).expect("image");
        let note = note_showing(&a, &[&id]);
        let recording = Recording {
            inner: Folder::new(&dir.join("shared")),
            written: Default::default(),
        };
        let report = a.sync(&recording).expect("sync a");
        assert_eq!(report.images_pushed, 1);
        let written = recording.written.lock().expect("lock").clone();
        let image_at = written
            .iter()
            .position(|n| *n == format!("attachments/{id}.sw"));
        let note_at = written
            .iter()
            .position(|n| *n == format!("records/{note}.sw"));
        assert!(
            image_at.is_some() && image_at < note_at,
            "the image goes first: {written:?}"
        );

        let report = b.sync(&folder).expect("sync b");
        assert_eq!((report.images_pulled, report.images_missing), (1, 0));
        assert_eq!(
            b.attachment(&id).expect("read").map(|i| i.to_vec()),
            Some(png(1))
        );
        // Nothing new: nothing sent or fetched again.
        assert_eq!(a.sync(&folder).expect("again"), SyncReport::default());
        assert_eq!(b.sync(&folder).expect("again"), SyncReport::default());
    }

    #[test]
    fn a_missing_image_is_put_back() {
        let dir = temp("missing");
        let (folder, a, b) = two_devices(&dir);
        let id = a.add_attachment(&png(2)).expect("image");
        note_showing(&a, &[&id]);
        a.sync(&folder).expect("sync a");
        // Lost from the store (a sync tool's mistake, a cleanup by hand).
        std::fs::remove_file(dir.join(format!("shared/shellwing/attachments/{id}.sw")))
            .expect("remove");
        let report = b.sync(&folder).expect("sync b");
        assert_eq!(report.images_missing, 1, "the note came; its image not");
        assert!(b.attachment(&id).expect("read").is_none());
        assert_eq!(a.sync(&folder).expect("sync a").images_pushed, 1);
        assert_eq!(b.sync(&folder).expect("sync b").images_pulled, 1);
        assert!(b.attachment(&id).expect("read").is_some());
    }

    #[test]
    fn a_damaged_image_is_not_taken() {
        let dir = temp("damaged");
        let (folder, a, b) = two_devices(&dir);
        let id = a.add_attachment(&png(3)).expect("image");
        note_showing(&a, &[&id]);
        a.sync(&folder).expect("sync a");
        let path = dir.join(format!("shared/shellwing/attachments/{id}.sw"));
        let mut data = std::fs::read(&path).expect("read");
        let last = data.len() - 1;
        data[last] ^= 1;
        std::fs::write(&path, data).expect("write");
        assert_eq!(b.sync(&folder).expect("sync b").images_missing, 1);
        assert!(b.attachment(&id).expect("read").is_none());
    }

    /// Every file under `dir`, nested ones too.
    fn files_under(dir: &Path) -> Vec<PathBuf> {
        let mut found = Vec::new();
        for entry in std::fs::read_dir(dir).expect("list") {
            let path = entry.expect("entry").path();
            if path.is_dir() {
                found.extend(files_under(&path));
            } else {
                found.push(path);
            }
        }
        found
    }

    #[test]
    fn nothing_of_an_image_is_in_the_clear() {
        let dir = temp("clear");
        let (folder, a, b) = two_devices(&dir);
        // A PNG holding a text chunk, then bytes no file holds by chance.
        let mut image = b"\x89PNG\r\n\x1a\n\0\0\0\x1btEXtComment\0".to_vec();
        image.extend_from_slice(b"shellwing-plaintext-canary");
        image.extend((0..200u32).map(|i| (i * 37 + 11) as u8));
        let id = a.add_attachment(&image).expect("image");
        note_showing(&a, &[&id]);
        a.sync(&folder).expect("sync a");
        assert_eq!(b.sync(&folder).expect("sync b").images_pulled, 1);
        assert_eq!(
            b.attachment(&id).expect("read").map(|i| i.to_vec()),
            Some(image.clone())
        );

        // The store, and each device's vault.db (and its journal).
        let files = files_under(&dir);
        assert!(
            files
                .iter()
                .any(|f| f.ends_with(format!("attachments/{id}.sw"))),
            "the image is in the store: {files:?}"
        );
        for file in &files {
            let data = std::fs::read(file).expect("read");
            for piece in image.windows(16) {
                assert!(
                    !data.windows(16).any(|w| w == piece),
                    "{} holds the image's bytes {piece:02x?}",
                    file.display()
                );
            }
        }
    }

    #[test]
    fn joining_another_vault_keeps_the_images() {
        let dir = temp("join-images");
        let folder = Folder::new(&dir.join("shared"));
        let a = Vault::open(&dir.join("a.db"), &MemoryKeys::default()).expect("a");
        let b = Vault::open(&dir.join("b.db"), &MemoryKeys::default()).expect("b");
        // A had notes with images before it joined B's vault.
        let id = a.add_attachment(&png(4)).expect("image");
        note_showing(&a, &[&id]);
        let rk = b.start_sync(&folder).expect("start").to_string();
        a.join(&folder, &rk).expect("join");
        assert_eq!(
            a.attachment(&id).expect("read").map(|i| i.to_vec()),
            Some(png(4)),
            "sealed again with the new key"
        );
        a.sync(&folder).expect("sync a");
        b.sync(&folder).expect("sync b");
        assert_eq!(
            b.attachment(&id).expect("read").map(|i| i.to_vec()),
            Some(png(4))
        );
    }

    #[test]
    fn an_image_no_note_shows_for_long_goes_from_the_store() {
        let dir = temp("unused-image");
        let (folder, a, _b) = two_devices(&dir);
        let id = a.add_attachment(&png(5)).expect("image");
        let note = note_showing(&a, &[&id]);
        a.sync(&folder).expect("sync a");
        let stored = dir.join(format!("shared/shellwing/attachments/{id}.sw"));
        assert!(stored.exists());
        a.delete(&note).expect("delete the note");
        a.sync(&folder).expect("sync a");
        assert!(stored.exists(), "kept for a while, for an undo");
        // As if that were 31 days ago.
        a.db.lock()
            .expect("db")
            .execute(
                "UPDATE attachments SET unused_since = 1 WHERE id = ?1",
                rusqlite::params![id],
            )
            .expect("age");
        a.sync(&folder).expect("sync a");
        assert!(!stored.exists());
        assert!(a.attachment(&id).expect("read").is_none());
    }

    /// A note's version whose text `val` was written at `t` on "laptop",
    /// after seeing the edits `seen` (stamps).
    fn note_v(val: &str, t: &str, seen: &[&str]) -> Version {
        let mut text = field(val, t);
        text.by = "laptop".into();
        for s in seen.iter().chain([&t]) {
            let device = stamp_device(s).expect("stamp");
            text.seen.insert(device.into(), s.to_string());
        }
        note_with(text)
    }

    /// A note's version from before `seen`.
    fn note_before_seen(val: &str, t: &str) -> Version {
        note_with(field(val, t))
    }

    fn note_with(text: Field) -> Version {
        let t = text.t.clone();
        Version::Live(Record {
            v: 1,
            kind: "note".into(),
            name: "Disk usage".into(),
            f: BTreeMap::from([
                ("title".to_string(), field("Disk usage", &t)),
                ("text".to_string(), text),
            ]),
        })
    }

    fn text_of(v: &Version) -> String {
        match v {
            Version::Live(r) => r.f["text"].val.clone(),
            Version::Gone(_) => "gone".into(),
        }
    }

    fn lost_text(lost: &Option<Record>) -> Option<String> {
        lost.as_ref().map(|r| r.f["text"].val.clone())
    }

    #[test]
    fn an_edit_made_after_another_makes_no_copy() {
        let first = note_v("df -h", "1-0-a", &[]);
        let then = note_v("df -h /var", "2-0-b", &["1-0-a"]);
        for (x, y) in [(first.clone(), then.clone()), (then.clone(), first)] {
            let (merged, lost) = merge(x, y);
            assert_eq!(text_of(&merged), "df -h /var");
            assert!(lost.is_none());
        }
        // A's next edit, made from B's: still one line of edits.
        let again = note_v("du -sh", "3-0-a", &["1-0-a", "2-0-b"]);
        assert!(merge(then, again).1.is_none());
    }

    #[test]
    fn edits_made_without_seeing_each_other_keep_both() {
        let a = note_v("df -h /var", "2-0-a", &["1-0-a"]);
        let b = note_v("du -sh /var/log", "3-0-b", &["1-0-a"]);
        let (ab, lost_ab) = merge(a.clone(), b.clone());
        let (ba, lost_ba) = merge(b.clone(), a.clone());
        assert_eq!(text_of(&ab), "du -sh /var/log", "the later stays the note");
        assert_eq!(lost_text(&lost_ab).as_deref(), Some("df -h /var"));
        assert_eq!(lost_text(&lost_ba), lost_text(&lost_ab));
        assert!(ab.same(&ba));
        // The result has seen both: merging either again finds nothing.
        assert!(merge(ab.clone(), a).1.is_none());
        assert!(merge(b, ab.clone()).1.is_none());
        assert!(merge(ab.clone(), ab).1.is_none());
    }

    #[test]
    fn the_same_text_written_on_two_devices_makes_no_copy() {
        let a = note_v("df -h", "2-0-a", &["1-0-a"]);
        let b = note_v("df -h", "3-0-b", &["1-0-a"]);
        assert!(merge(a, b).1.is_none());
    }

    #[test]
    fn three_concurrent_edits_keep_the_latest_and_two_copies_in_any_order() {
        let a = note_v("a", "2-0-a", &["1-0-a"]);
        let b = note_v("b", "3-0-b", &["1-0-a"]);
        let c = note_v("c", "4-0-c", &["1-0-a"]);
        for [x, y, z] in [[&a, &b, &c], [&c, &a, &b], [&b, &c, &a], [&c, &b, &a]] {
            let (merged, first) = merge(x.clone(), y.clone());
            let (merged, second) = merge(merged, z.clone());
            assert_eq!(text_of(&merged), "c");
            let mut lost: Vec<String> = [first, second].iter().filter_map(lost_text).collect();
            lost.sort();
            assert_eq!(lost, ["a", "b"]);
        }
    }

    #[test]
    fn texts_from_before_seen_are_never_lost() {
        // A device's later edit has seen its earlier one.
        let (x, y) = (
            note_before_seen("x", "1-0-a"),
            note_before_seen("y", "2-0-a"),
        );
        assert!(merge(x, y).1.is_none());
        // Two devices': nothing tells, so both stay.
        let (x, y) = (
            note_before_seen("x", "1-0-a"),
            note_before_seen("y", "2-0-b"),
        );
        assert_eq!(lost_text(&merge(x, y).1).as_deref(), Some("x"));
        // An edit made from one of them has seen it.
        let x = note_before_seen("x", "1-0-a");
        assert!(merge(x, note_v("y", "2-0-b", &["1-0-a"])).1.is_none());
    }

    #[test]
    fn a_lost_text_is_kept_the_same_way_on_every_device() {
        let Version::Live(lost) = note_v("df -h /var", "2-0-a", &["1-0-a"]) else {
            unreachable!()
        };
        let (id, copy) = copy_of("0190aa", &lost).expect("copy");
        let (again, copy_again) = copy_of("0190aa", &lost).expect("copy");
        assert_eq!(id, again);
        assert!(Version::Live(copy.clone()).same(&Version::Live(copy_again)));
        assert_eq!(id.len(), 32);
        assert!(id.bytes().all(|b| b.is_ascii_hexdigit()));
        assert_ne!(copy_of("0190bb", &lost).expect("copy").0, id);
        assert_eq!(copy.name, "Disk usage (from laptop)");
        assert_eq!(copy.f["title"].val, "Disk usage (from laptop)");
        assert_eq!(copy.f["text"].val, "df -h /var");
        assert!(copy.f.values().all(|f| f.t == "2-0-a"));
        // Deleted since: it stays deleted.
        let deleted = Version::Gone("9-0-c".into());
        assert!(matches!(
            merge(deleted, Version::Live(copy)).0,
            Version::Gone(_)
        ));
    }

    /// Note `id` (new when empty), "Disk usage", holding `text`: its id.
    fn write_note(v: &Vault, id: &str, text: &str) -> String {
        let note = crate::Note {
            id: id.into(),
            title: "Disk usage".into(),
            category: String::new(),
            format: crate::NoteFormat::Markdown,
            hosts: vec![],
            sensitive: false,
            shown_to_ai: false,
            changed: String::new(),
            size: 0,
        };
        v.save_note(&note, Some(text)).expect("note")
    }

    /// Each note's title and text, in order.
    fn notes_of(v: &Vault) -> Vec<(String, String)> {
        let mut notes: Vec<(String, String)> = v
            .notes()
            .expect("notes")
            .into_iter()
            .map(|n| {
                let text = v.note_text(&n.id).expect("text").expect("there");
                (n.title, text.to_string())
            })
            .collect();
        notes.sort();
        notes
    }

    /// Two devices that synced note "Disk usage", then changed its text
    /// before seeing each other's change, B later: the note's id.
    fn changed_on_both(folder: &Folder, a: &Vault, b: &Vault) -> String {
        a.set_device_name("desk");
        b.set_device_name("laptop");
        let note = write_note(a, "", "df -h");
        a.sync(folder).expect("sync a");
        b.sync(folder).expect("sync b");
        write_note(a, &note, "df -h /var");
        std::thread::sleep(std::time::Duration::from_millis(5));
        write_note(b, &note, "du -sh /var/log");
        note
    }

    fn both_kept() -> Vec<(String, String)> {
        vec![
            ("Disk usage".into(), "du -sh /var/log".into()),
            ("Disk usage (from desk)".into(), "df -h /var".into()),
        ]
    }

    #[test]
    fn a_note_changed_on_two_devices_keeps_both_texts() {
        let dir = temp("both-texts");
        let (folder, a, b) = two_devices(&dir);
        changed_on_both(&folder, &a, &b);
        assert!(a.sync(&folder).expect("sync a").copies.is_empty());
        let report = b.sync(&folder).expect("sync b");
        assert_eq!(report.copies, ["Disk usage (from desk)"]);
        assert!(
            a.sync(&folder).expect("sync a").copies.is_empty(),
            "made once"
        );
        assert_eq!(notes_of(&a), both_kept());
        assert_eq!(notes_of(&b), both_kept());
        // Nothing new.
        assert_eq!(a.sync(&folder).expect("again"), SyncReport::default());
        assert_eq!(b.sync(&folder).expect("again"), SyncReport::default());
        let _ = std::fs::remove_dir_all(&dir);
    }

    /// Copies folder `from` to `to`, as a sync tool's copy on another device.
    fn copy_dir(from: &Path, to: &Path) {
        std::fs::create_dir_all(to).expect("dir");
        for entry in std::fs::read_dir(from).expect("list") {
            let path = entry.expect("entry").path();
            let dest = to.join(path.file_name().expect("name"));
            if path.is_dir() {
                copy_dir(&path, &dest);
            } else {
                std::fs::copy(&path, &dest).expect("copy");
            }
        }
    }

    /// Both devices sync at once, each with its own copy of the folder; the
    /// sync tool then puts B's file of the note beside A's, as a
    /// "conflicted copy". Neither device has found the conflict yet.
    fn both_write_at_once(dir: &Path, a: &Vault, b: &Vault, note: &str) {
        let shared = dir.join("shared");
        copy_dir(&shared, &dir.join("shared-b"));
        assert!(
            a.sync(&Folder::new(&shared))
                .expect("sync a")
                .copies
                .is_empty()
        );
        let report = b.sync(&Folder::new(&dir.join("shared-b"))).expect("sync b");
        assert!(report.copies.is_empty());
        std::fs::copy(
            dir.join(format!("shared-b/shellwing/records/{note}.sw")),
            shared.join(format!("shellwing/records/{note} (conflicted copy).sw")),
        )
        .expect("conflicted copy");
    }

    #[test]
    fn two_devices_writing_at_once_through_a_sync_tool_make_one_copy() {
        let dir = temp("at-once");
        let (folder, a, b) = two_devices(&dir);
        let note = changed_on_both(&folder, &a, &b);
        both_write_at_once(&dir, &a, &b, &note);
        let report = a.sync(&folder).expect("sync a");
        assert_eq!(report.copies, ["Disk usage (from desk)"]);
        assert!(
            b.sync(&folder).expect("sync b").copies.is_empty(),
            "made once"
        );
        assert_eq!(notes_of(&a), both_kept());
        assert_eq!(notes_of(&b), both_kept());
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    fn a_deleted_copy_stays_deleted_when_another_device_finds_the_loss() {
        let dir = temp("deleted-copy");
        let (folder, a, b) = two_devices(&dir);
        let note = changed_on_both(&folder, &a, &b);
        both_write_at_once(&dir, &a, &b, &note);
        // B's sync tool is behind: its folder still holds both files.
        copy_dir(&dir.join("shared"), &dir.join("shared-late"));
        a.sync(&folder).expect("sync a");
        let copy = a
            .notes()
            .expect("notes")
            .into_iter()
            .find(|n| n.title == "Disk usage (from desk)")
            .expect("the copy");
        a.delete(&copy.id).expect("delete the copy");
        a.sync(&folder).expect("sync a");

        let late = Folder::new(&dir.join("shared-late"));
        assert_eq!(b.sync(&late).expect("sync b").copies.len(), 1);
        b.sync(&folder).expect("sync b");
        let note_only = vec![("Disk usage".to_string(), "du -sh /var/log".to_string())];
        assert_eq!(notes_of(&b), note_only);
        a.sync(&folder).expect("sync a");
        assert_eq!(notes_of(&a), note_only);
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    fn a_note_open_in_its_window_merges_when_let_go() {
        let dir = temp("held-note");
        let (folder, a, b) = two_devices(&dir);
        let note = changed_on_both(&folder, &a, &b);
        a.sync(&folder).expect("sync a");
        let held = BTreeSet::from([note.clone()]);
        let report = b.sync_holding(&folder, &held).expect("sync b");
        assert!(report.copies.is_empty());
        assert_eq!(
            b.note_text(&note).expect("text").map(|t| t.to_string()),
            Some("du -sh /var/log".into())
        );
        assert_eq!(b.sync(&folder).expect("sync b").copies.len(), 1);
        assert_eq!(notes_of(&b), both_kept());
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    fn a_text_lost_to_a_write_made_meanwhile_is_kept() {
        lost_meanwhile("lost-meanwhile", 1);
    }

    #[test]
    fn a_text_lost_to_a_write_made_meanwhile_is_kept_when_writing_several_at_once() {
        lost_meanwhile("lost-meanwhile-several", 8);
    }

    #[test]
    fn a_text_lost_to_a_write_made_meanwhile_is_kept_when_writing_in_batches() {
        lost_meanwhile_in("lost-meanwhile-batches", 1, 4);
    }

    fn lost_meanwhile(name: &str, at_once: usize) {
        lost_meanwhile_in(name, at_once, 1);
    }

    fn lost_meanwhile_in(name: &str, at_once: usize, batch: usize) {
        let dir = temp(name);
        let (folder, a, b) = two_devices(&dir);
        // Others for A to write beside it, several at once.
        for i in 0..12 {
            a.set_password(&format!("h{i}@web"), "x").expect("save");
        }
        let note = changed_on_both(&folder, &a, &b);
        let racing = Racing {
            inner: Folder::new(&dir.join("shared")),
            meanwhile: std::sync::Mutex::new(Some(Box::new(|| {
                b.sync(&Folder::new(&dir.join("shared")))
                    .expect("b meanwhile");
            }))),
            on: format!("{RECORDS}/{note}.sw"),
            at_once,
            batch,
            batches: Default::default(),
        };
        let report = a.sync(&racing).expect("sync a");
        assert_eq!(report.copies, ["Disk usage (from desk)"]);
        assert_eq!(notes_of(&a), both_kept());
        assert!(b.sync(&folder).expect("sync b").copies.is_empty());
        assert_eq!(notes_of(&b), both_kept());
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    fn the_images_of_a_lost_text_are_kept() {
        let dir = temp("lost-images");
        let (folder, a, b) = two_devices(&dir);
        let note = changed_on_both(&folder, &a, &b);
        let image = a.add_attachment(&png(7)).expect("image");
        write_note(&a, &note, &crate::attachment_line(&image));
        std::thread::sleep(std::time::Duration::from_millis(5));
        write_note(&b, &note, "du -sh /var/log");
        a.sync(&folder).expect("sync a");
        let report = b.sync(&folder).expect("sync b");
        assert_eq!(report.copies.len(), 1);
        assert_eq!(report.images_pulled, 1, "the copy shows it");
        a.sync(&folder).expect("sync a");
        // As if no note had shown it for 31 days: the copy still does.
        a.db.lock()
            .expect("db")
            .execute(
                "UPDATE attachments SET unused_since = 1 WHERE id = ?1",
                rusqlite::params![image],
            )
            .expect("age");
        a.sync(&folder).expect("sync a");
        assert!(a.attachment(&image).expect("read").is_some());
        let stored = dir.join(format!("shared/shellwing/attachments/{image}.sw"));
        assert!(stored.exists());
        let _ = std::fs::remove_dir_all(&dir);
    }
}
