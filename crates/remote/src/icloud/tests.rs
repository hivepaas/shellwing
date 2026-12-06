use super::*;

use shellwing_vault::{FolderState, MemoryKeys, Vault};

/// CloudKit's private database as the spike found it (docs/design/sync.md,
/// iCloud): records by name with a change tag, saves refused on a stale tag
/// (or on a record that exists, for a new one), a changes feed by token.
#[derive(Default)]
struct Fake {
    account: String,
    /// name → (tag, data).
    records: HashMap<String, (u64, Vec<u8>)>,
    /// Every change, in order: (sequence, name, deleted).
    log: Vec<(u64, String, bool)>,
    sequence: u64,
    /// The next token given is found too old, once (CloudKit forgot it).
    forget_token: bool,
    /// The feed gives at most this many changes a call.
    page: usize,
    calls: usize,
    /// Asks for notices: (made, refused).
    watches: (usize, usize),
    refuse_watch: bool,
    /// Records saved together, request by request.
    batches: Vec<usize>,
}

impl Fake {
    fn next(&mut self) -> u64 {
        self.sequence += 1;
        self.sequence
    }
}

struct Store(Arc<Mutex<Fake>>);

fn version(tag: u64) -> Version {
    Version {
        tag: tag.to_string(),
        fields: tag.to_be_bytes().to_vec(),
    }
}

impl CloudStore for Store {
    fn account(&self) -> io::Result<String> {
        let f = self.0.lock().expect("fake");
        if f.account.is_empty() {
            return Err(io::Error::other("no iCloud account"));
        }
        Ok(f.account.clone())
    }

    fn changes(&self, token: Option<&[u8]>) -> io::Result<Option<Changes>> {
        let mut f = self.0.lock().expect("fake");
        f.calls += 1;
        let since = match token {
            None => 0,
            Some(t) => u64::from_be_bytes(t.try_into().expect("token")),
        };
        if token.is_some() && f.forget_token {
            f.forget_token = false;
            return Ok(None);
        }
        let page = if f.page == 0 { usize::MAX } else { f.page };
        let after: Vec<(u64, String, bool)> = f
            .log
            .iter()
            .filter(|(s, _, _)| *s > since)
            .cloned()
            .collect();
        let taken: Vec<_> = after.iter().take(page).cloned().collect();
        let mut changes = Changes {
            token: taken
                .last()
                .map_or(
                    since.max(f.sequence * u64::from(after.is_empty())),
                    |(s, _, _)| *s,
                )
                .to_be_bytes()
                .to_vec(),
            more: after.len() > taken.len(),
            ..Default::default()
        };
        for (_, name, deleted) in taken {
            match f.records.get(&name) {
                // As CloudKit: the record as it is now, once.
                Some((tag, data)) if !deleted => changes.changed.push(File {
                    name: name.clone(),
                    version: version(*tag),
                    data: data.clone(),
                }),
                None if deleted => changes.deleted.push(name),
                _ => {}
            }
        }
        Ok(Some(changes))
    }

    fn save(&self, name: &str, data: &[u8], expect: &Expect) -> io::Result<Saved> {
        let mut f = self.0.lock().expect("fake");
        f.calls += 1;
        let now = f.records.get(name).map(|(t, _)| *t);
        let ok = match expect {
            Expect::Any => true,
            Expect::Absent => now.is_none(),
            Expect::Version(v) => now.map(version).as_ref() == Some(v),
        };
        if !ok {
            return Ok(Saved::Changed);
        }
        let tag = f.next();
        f.records.insert(name.to_string(), (tag, data.to_vec()));
        f.log.push((tag, name.to_string(), false));
        Ok(Saved::Done(version(tag)))
    }

    fn delete(&self, name: &str) -> io::Result<()> {
        let mut f = self.0.lock().expect("fake");
        f.calls += 1;
        if f.records.remove(name).is_some() {
            let s = f.next();
            f.log.push((s, name.to_string(), true));
        }
        Ok(())
    }

    fn save_all(&self, files: &[Save]) -> io::Result<Vec<Saved>> {
        {
            let mut f = self.0.lock().expect("fake");
            assert!(files.len() <= BATCH, "{} records in a request", files.len());
            let bytes: usize = files.iter().map(|s| s.data.len()).sum();
            assert!(
                files.len() == 1 || bytes <= BATCH_BYTES,
                "{bytes} bytes in a request"
            );
            f.batches.push(files.len());
        }
        files
            .iter()
            .map(|f| self.save(&f.name, &f.data, &f.expect))
            .collect()
    }

    fn watch(&self) -> io::Result<()> {
        let mut f = self.0.lock().expect("fake");
        if f.refuse_watch {
            f.watches.1 += 1;
            return Err(io::Error::other("network down"));
        }
        f.watches.0 += 1;
        Ok(())
    }
}

fn fake() -> Arc<Mutex<Fake>> {
    Arc::new(Mutex::new(Fake {
        account: "_me".into(),
        ..Default::default()
    }))
}

/// A round that begins later than [`ROUND`] after the last: the engine's
/// next sync.
fn later(c: &ICloud) {
    {
        let mut state = c.state().expect("state");
        if let Some(at) = state.pulled {
            state.pulled = at.checked_sub(ROUND);
        }
    }
    c.refresh().expect("refresh");
}

fn icloud(fake: &Arc<Mutex<Fake>>) -> ICloud {
    let mut c = ICloud::with(Arc::new(Store(fake.clone())), "_me");
    // Notices of its own: other tests' do not reach it.
    c.notices = Box::leak(Box::new(AtomicU64::new(0)));
    c
}

fn sorted(mut names: Vec<String>) -> Vec<String> {
    names.sort();
    names
}

#[test]
fn a_notice_from_icloud_has_the_feed_asked_again() {
    let cloud = fake();
    let (here, there) = (icloud(&cloud), icloud(&cloud));
    here.write("records/a", b"1").expect("write");
    assert_eq!(there.list("records").expect("list"), ["a"]);
    here.write("records/b", b"2").expect("write");
    // Just asked: the feed is trusted as it was.
    assert_eq!(there.list("records").expect("list"), ["a"]);
    there.notices.fetch_add(1, Ordering::SeqCst);
    assert_eq!(sorted(there.list("records").expect("list")), ["a", "b"]);

    // A round begun after a notice asks too, however soon.
    here.write("records/c", b"3").expect("write");
    there.notices.fetch_add(1, Ordering::SeqCst);
    there.refresh().expect("refresh");
    assert_eq!(
        sorted(there.list("records").expect("list")),
        ["a", "b", "c"]
    );
}

#[test]
fn the_place_asks_for_notices_until_icloud_takes_it() {
    let cloud = fake();
    cloud.lock().expect("fake").refuse_watch = true;
    let c = icloud(&cloud);
    c.list("records").expect("syncs without notices");
    c.list("records").expect("list");
    assert_eq!(cloud.lock().expect("fake").watches, (0, 2));
    cloud.lock().expect("fake").refuse_watch = false;
    c.list("records").expect("list");
    c.list("records").expect("list");
    assert_eq!(cloud.lock().expect("fake").watches, (1, 2));
}

#[test]
fn a_notice_wakes_the_sync() {
    let (tx, rx) = std::sync::mpsc::channel();
    let tx = Mutex::new(tx);
    on_change(Some(Arc::new(move || {
        let _ = tx.lock().expect("sender").send(());
    })));
    changed();
    assert!(rx.recv_timeout(Duration::from_secs(1)).is_ok());
    on_change(None);
    changed();
    assert!(rx.recv_timeout(Duration::from_millis(50)).is_err());
}

#[test]
fn a_big_vault_goes_up_in_a_few_requests() {
    let dir = std::env::temp_dir().join(format!("shellwing-icloud-batches-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).expect("dir");
    let cloud = fake();
    let here = icloud(&cloud);
    let a = Vault::open(&dir.join("a.db"), &MemoryKeys::default()).expect("a");
    for i in 0..250 {
        a.set_password(&format!("h{i}@web"), "x").expect("save");
    }
    a.start_sync(&here).expect("start");
    a.sync(&here).expect("sync");
    let batches = cloud.lock().expect("fake").batches.clone();
    assert_eq!(batches.iter().sum::<usize>(), 250, "{batches:?}");
    assert_eq!(batches.len(), 3, "{batches:?}");
    let records = here.list("records").expect("list");
    assert_eq!(records.len(), 250);
    let _ = std::fs::remove_dir_all(&dir);
}

#[test]
fn a_batch_keeps_to_its_bytes_and_says_which_were_saved_first_elsewhere() {
    let cloud = fake();
    let (here, there) = (icloud(&cloud), icloud(&cloud));
    let big = vec![7u8; BATCH_BYTES * 2 / 5];
    let files: Vec<(String, Vec<u8>)> = (0..5)
        .map(|i| (format!("records/{i}.sw"), big.clone()))
        .collect();
    assert_eq!(here.replace_all(&files).expect("saved"), [true; 5]);
    assert_eq!(cloud.lock().expect("fake").batches, [2, 2, 1]);

    // Another device saves one meanwhile: that one is refused, the rest go.
    assert_eq!(
        there.read("records/1.sw").expect("read").as_deref(),
        Some(&big[..])
    );
    there.write("records/1.sw", b"theirs").expect("theirs");
    let small: Vec<(String, Vec<u8>)> = (0..3)
        .map(|i| (format!("records/{i}.sw"), b"ours".to_vec()))
        .collect();
    assert_eq!(
        here.replace_all(&small).expect("saved"),
        [true, false, true]
    );
    assert_eq!(
        here.read("records/1.sw").expect("read").as_deref(),
        Some(&b"theirs"[..])
    );
    assert_eq!(here.replace_all(&small[1..2]).expect("saved"), [true]);
}

#[test]
fn two_devices_share_a_vault_through_icloud() {
    let dir = std::env::temp_dir().join(format!("shellwing-icloud-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).expect("dir");
    let cloud = fake();
    let here = icloud(&cloud);
    let there = icloud(&cloud);
    let a = Vault::open(&dir.join("a.db"), &MemoryKeys::default()).expect("a");
    let b = Vault::open(&dir.join("b.db"), &MemoryKeys::default()).expect("b");

    assert!(here.list("records").expect("empty").is_empty());
    assert_eq!(here.read("format.json").expect("none"), None);
    a.set_password("deploy@web", "from-a").expect("save");
    let key = a.start_sync(&here).expect("start").to_string();
    a.sync(&here).expect("sync a");
    assert_eq!(b.folder_state(&there).expect("state"), FolderState::Other);
    b.join(&there, &key).expect("join");
    b.sync(&there).expect("sync b");
    let password = |v: &Vault| {
        v.password("deploy@web")
            .expect("read")
            .map(|p| p.to_string())
    };
    assert_eq!(password(&b).as_deref(), Some("from-a"));

    b.set_password("deploy@web", "from-b").expect("change");
    b.sync(&there).expect("sync b");
    // A's next sync, a while later.
    later(&here);
    a.sync(&here).expect("sync a");
    assert_eq!(password(&a).as_deref(), Some("from-b"));
    let _ = std::fs::remove_dir_all(&dir);
}

#[test]
fn a_replace_over_what_another_device_saved_is_refused() {
    let cloud = fake();
    let one = icloud(&cloud);
    let two = icloud(&cloud);
    assert!(one.replace("records/a.sw", b"one").expect("new"));
    later(&two);
    assert_eq!(two.list("records").expect("list"), ["a.sw"]);
    assert!(two.replace("records/a.sw", b"two").expect("as seen"));
    // The feed now has their save; this device has not read it, so a
    // replace is still on the save it saw, and refused.
    later(&one);
    one.list("records").expect("list");
    assert!(!one.replace("records/a.sw", b"three").expect("stale"));
    assert_eq!(
        one.read("records/a.sw").expect("read").as_deref(),
        Some(&b"two"[..]),
        "theirs"
    );
    assert!(one.replace("records/a.sw", b"three").expect("seen now"));
    later(&two);
    two.list("records").expect("list");
    assert_eq!(
        two.read("records/a.sw").expect("read").as_deref(),
        Some(&b"three"[..])
    );
}

#[test]
fn two_devices_making_one_name_the_second_is_refused() {
    let cloud = fake();
    let one = icloud(&cloud);
    let two = icloud(&cloud);
    one.list("records").expect("list");
    two.list("records").expect("list");
    assert!(one.replace("records/new.sw", b"mine").expect("first"));
    assert!(!two.replace("records/new.sw", b"theirs").expect("second"));
    assert_eq!(
        two.read("records/new.sw").expect("read").as_deref(),
        Some(&b"mine"[..])
    );
}

#[test]
fn a_round_with_nothing_new_is_one_call() {
    let cloud = fake();
    let one = icloud(&cloud);
    for i in 0..20 {
        one.write(&format!("records/{i}.sw"), b"x").expect("write");
    }
    let two = icloud(&cloud);
    assert_eq!(two.list("records").expect("list").len(), 20);
    // As the engine goes: a round begins, its folders are listed, then
    // every record is read.
    let round = || {
        let before = cloud.lock().expect("fake").calls;
        later(&two);
        for dir in ["records", "pairing", "attachments"] {
            two.list(dir).expect("list");
        }
        for i in 0..20 {
            two.read(&format!("records/{i}.sw")).expect("read");
        }
        cloud.lock().expect("fake").calls - before
    };
    assert_eq!(round(), 1);
    // The next round asks again, and sees another device's save.
    one.write("records/new.sw", b"x").expect("write");
    assert_eq!(round(), 1);
    assert_eq!(two.list("records").expect("list").len(), 21);
}

/// A sync reads and writes several files at once: they wait for one ask of
/// the feed, and every save lands.
#[test]
fn several_files_at_once_ask_the_feed_once() {
    let cloud = fake();
    let one = icloud(&cloud);
    for i in 0..16 {
        one.write(&format!("records/{i}.sw"), b"x").expect("write");
    }
    let two = Arc::new(icloud(&cloud));
    assert_eq!(two.parallel(), crate::AT_ONCE);
    let before = cloud.lock().expect("fake").calls;
    let readers: Vec<_> = (0..16)
        .map(|i| {
            let two = two.clone();
            std::thread::spawn(move || two.read(&format!("records/{i}.sw")).expect("read"))
        })
        .collect();
    for r in readers {
        assert_eq!(r.join().expect("reader").as_deref(), Some(&b"x"[..]));
    }
    assert_eq!(cloud.lock().expect("fake").calls - before, 1, "one ask");
    let writers: Vec<_> = (0..16)
        .map(|i| {
            let two = two.clone();
            std::thread::spawn(move || {
                two.replace(&format!("records/{i}.sw"), b"y")
                    .expect("replace")
            })
        })
        .collect();
    for w in writers {
        assert!(w.join().expect("writer"));
    }
    later(&one);
    for i in 0..16 {
        assert_eq!(
            one.read(&format!("records/{i}.sw"))
                .expect("read")
                .as_deref(),
            Some(&b"y"[..])
        );
    }
}

/// The worker's pairing look, folder check and sync, one after the other:
/// one ask of the feed.
#[test]
fn rounds_close_together_ask_the_feed_once() {
    let cloud = fake();
    let one = icloud(&cloud);
    one.write("records/a.sw", b"x").expect("write");
    let before = cloud.lock().expect("fake").calls;
    for dir in ["pairing", "records", "records"] {
        one.refresh().expect("refresh");
        one.list(dir).expect("list");
    }
    assert_eq!(cloud.lock().expect("fake").calls - before, 1);
}

#[test]
fn the_feed_is_followed_page_by_page_and_from_nothing_when_too_old() {
    let cloud = fake();
    cloud.lock().expect("fake").page = 3;
    let one = icloud(&cloud);
    for i in 0..10 {
        one.write(&format!("records/{i}.sw"), b"x").expect("write");
    }
    let two = icloud(&cloud);
    assert_eq!(two.list("records").expect("list").len(), 10);
    one.remove("records/0.sw").expect("remove");
    later(&two);
    assert_eq!(two.list("records").expect("list").len(), 9, "removed");
    // CloudKit forgot that token: everything again.
    cloud.lock().expect("fake").forget_token = true;
    one.write("records/new.sw", b"x").expect("write");
    later(&two);
    let mut names = two.list("records").expect("list");
    names.sort();
    assert_eq!(names.len(), 10);
    assert!(names.contains(&"new.sw".to_string()));
    assert!(!names.contains(&"0.sw".to_string()));
}

#[test]
fn another_apple_id_is_refused() {
    let cloud = fake();
    cloud.lock().expect("fake").account = "_someone-else".into();
    let err = icloud(&cloud).list("records").expect_err("refused");
    assert_eq!(err.kind(), io::ErrorKind::PermissionDenied);
    assert!(err.to_string().contains("another Apple ID"), "{err}");
}

#[test]
fn the_platforms_store_is_looked_up_when_needed() {
    set_platform_store(None);
    assert!(!offered());
    // Opened before the app set its store (iOS sets it once the core is
    // made): it is looked up when first needed.
    let opened = ICloud::open("_me").expect("opens");
    assert_eq!(
        opened.list("records").err().map(|e| e.kind()),
        Some(io::ErrorKind::Unsupported)
    );
    set_platform_store(Some(Arc::new(Store(fake()))));
    assert!(opened.list("records").expect("now it is there").is_empty());
    set_platform_store(None);
}

#[test]
fn over_the_web_another_devices_save_is_seen_and_this_ones_own_is_not() {
    let cloud = fake();
    let here = icloud(&cloud);
    let there = icloud(&cloud);
    let look = |c: &ICloud| c.has_changes().expect("can tell").expect("asked");
    assert!(!look(&here), "not listed yet: the sync's");
    here.list("records").expect("list");
    there.list("records").expect("list");
    assert!(!look(&here), "nothing yet");

    // Its own saves and removals are no change to it.
    here.write("records/a.sw", b"one").expect("write");
    assert!(here.replace("records/b.sw", b"two").expect("new"));
    here.remove("records/b.sw").expect("remove");
    assert!(!look(&here), "its own");

    // Another device's are, once.
    assert!(look(&there), "new there");
    assert!(!look(&there));
    assert!(there.replace("records/a.sw", b"three").expect("as seen"));
    assert!(look(&here), "changed there");
    there.remove("records/a.sw").expect("remove");
    assert!(look(&here), "removed there");

    // The round right after a look takes its answer: no call of its own.
    let before = cloud.lock().expect("fake").calls;
    here.refresh().expect("refresh");
    here.list("records").expect("list");
    assert_eq!(cloud.lock().expect("fake").calls, before);
}

#[test]
fn apples_devices_are_told_by_pushes_and_not_asked() {
    // The platform's store (an Apple device): iCloud's silent pushes tell.
    let c = ICloud::open("_me").expect("open");
    assert!(c.has_changes().is_none());
}
