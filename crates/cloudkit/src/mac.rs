//! CloudKit through objc2. Each call starts a CloudKit operation and waits
//! for its blocks on this thread (the sync worker's): never the UI thread.
//! What the blocks give is turned into plain data there, on CloudKit's
//! queue, and sent back.
#![allow(unsafe_code)]

use std::collections::HashMap;
use std::io;
use std::ptr::NonNull;
use std::sync::{Arc, Mutex, mpsc};
use std::time::Duration;

use block2::RcBlock;
use objc2::rc::Retained;
use objc2::runtime::{AnyClass, AnyObject, Bool, Imp, ProtocolObject, Sel};
use objc2::{AnyThread, ClassType, Message, msg_send, sel};
use objc2_cloud_kit::{
    CKAccountStatus, CKAsset, CKContainer, CKCurrentUserDefaultName, CKDatabase,
    CKDatabaseSubscription, CKErrorCode, CKErrorRetryAfterKey,
    CKFetchRecordZoneChangesConfiguration, CKFetchRecordZoneChangesOperation,
    CKModifyRecordsOperation, CKNotificationInfo, CKPartialErrorsByItemIDKey, CKRecord,
    CKRecordChangedErrorServerRecordKey, CKRecordID, CKRecordSavePolicy, CKRecordType,
    CKRecordZone, CKRecordZoneID, CKServerChangeToken, CKSubscription,
};
use objc2_core_foundation::CFString;
use objc2_foundation::{
    NSArray, NSCoding, NSData, NSDictionary, NSError, NSKeyedArchiver, NSKeyedUnarchiver, NSNumber,
    NSString, NSURL,
};
use objc2_security::SecTask;
use shellwing_remote::icloud::{Changes, CloudStore, Expect, File, Save, Saved, Version};

/// The app's container, as on the iPhone.
pub const CONTAINER: &str = "iCloud.com.hivepaas.shellwing";
const ZONE: &str = "shellwing";
const RECORD_TYPE: &str = "File";
/// A record holds about 1 MB in all: past this, the file is an asset.
const INLINE_LIMIT: usize = 700_000;
/// CloudKit answers within this, or the call fails.
const WAIT: Duration = Duration::from_secs(120);
/// The private database's subscription: a silent push when anything in it
/// changes. The iPhone's has the same id: one per database.
const SUBSCRIPTION: &str = "shellwing-changes";

/// Whether this process carries the iCloud container entitlement: only then
/// may it ask CloudKit anything.
pub fn entitled() -> bool {
    let Some(task) = (unsafe { SecTask::from_self(None) }) else {
        return false;
    };
    let key = CFString::from_static_str("com.apple.developer.icloud-container-identifiers");
    unsafe { task.value_for_entitlement(&key, std::ptr::null_mut()) }.is_some()
}

/// Has the app hand iCloud's pushes to [`shellwing_remote::icloud::changed`]:
/// GPUI's application delegate, made when the program starts, gets the method
/// AppKit calls with them. Before the app runs, so that AppKit finds it.
pub(crate) fn hear_pushes() {
    static ONCE: std::sync::Once = std::sync::Once::new();
    ONCE.call_once(|| {
        let Some(delegate) = AnyClass::get(c"GPUIApplicationDelegate") else {
            return;
        };
        let received: extern "C-unwind" fn(&AnyObject, Sel, *mut AnyObject, *mut AnyObject) =
            received;
        // SAFETY: the function takes what the method's types say (nothing
        // back; self, _cmd, the application, the notice's dictionary), and
        // only adds a method GPUI's class does not have.
        unsafe {
            let imp = std::mem::transmute::<
                extern "C-unwind" fn(&AnyObject, Sel, *mut AnyObject, *mut AnyObject),
                Imp,
            >(received);
            objc2::ffi::class_addMethod(
                (delegate as *const AnyClass).cast_mut(),
                sel!(application:didReceiveRemoteNotification:),
                imp,
                c"v@:@@".as_ptr(),
            );
        }
    });
}

/// `-application:didReceiveRemoteNotification:`: only CloudKit pushes this
/// app, and only for its subscription.
extern "C-unwind" fn received(_: &AnyObject, _: Sel, _: *mut AnyObject, _: *mut AnyObject) {
    shellwing_remote::icloud::changed();
}

/// Registers the app for pushes, on the main thread as AppKit wants.
fn register_for_pushes() {
    dispatch2::DispatchQueue::main().exec_async(|| {
        let app: *mut AnyObject =
            unsafe { msg_send![objc2::class!(NSApplication), sharedApplication] };
        if !app.is_null() {
            let _: () = unsafe { msg_send![app, registerForRemoteNotifications] };
        }
    });
}

/// The person's CloudKit private database, from this Mac.
pub struct MacCloudKit;

/// A CloudKit error, as plain data.
struct CkError {
    code: isize,
    message: String,
    retry_after: Option<f64>,
    /// `serverRecordChanged`: the server's record now, its system fields.
    server_fields: Option<Vec<u8>>,
}

impl CkError {
    fn is(&self, code: CKErrorCode) -> bool {
        self.code == code.0
    }

    fn other(message: impl Into<String>) -> CkError {
        CkError {
            code: CKErrorCode::InternalError.0,
            message: message.into(),
            retry_after: None,
            server_fields: None,
        }
    }

    /// CloudKit is busy, or the network came and went: ask again later.
    fn passing(&self) -> bool {
        [
            CKErrorCode::NetworkFailure,
            CKErrorCode::NetworkUnavailable,
            CKErrorCode::ServiceUnavailable,
            CKErrorCode::RequestRateLimited,
            CKErrorCode::ZoneBusy,
        ]
        .iter()
        .any(|c| self.is(*c))
    }

    fn io(self) -> io::Error {
        io::Error::other(self.message)
    }
}

/// An `NSError` from CloudKit as data. A partial failure (one record of an
/// operation) is the record's own error.
fn ck_error(e: &NSError) -> CkError {
    let info = e.userInfo();
    let get = |key: &NSString| info.objectForKey(key);
    if e.code() == CKErrorCode::PartialFailure.0
        && let Some(partial) = get(unsafe { CKPartialErrorsByItemIDKey })
        && let Ok(partial) = partial.downcast::<NSDictionary>()
        && let Some(first) = partial.allValues().firstObject()
        && let Ok(first) = first.downcast::<NSError>()
    {
        return ck_error(&first);
    }
    CkError {
        code: e.code(),
        message: e.localizedDescription().to_string(),
        retry_after: get(unsafe { CKErrorRetryAfterKey })
            .and_then(|n| n.downcast::<NSNumber>().ok())
            .map(|n| n.doubleValue()),
        server_fields: get(unsafe { CKRecordChangedErrorServerRecordKey })
            .and_then(|r| r.downcast::<CKRecord>().ok())
            .map(|r| system_fields(&r)),
    }
}

/// Retains what a block was given, if anything.
fn held<T: objc2::Message>(p: *mut T) -> Option<Retained<T>> {
    unsafe { Retained::retain(p) }
}

/// Starts an operation with `start`, which hands its result to the sender,
/// and waits for the first.
fn wait<T: Send + 'static>(
    start: impl FnOnce(mpsc::SyncSender<Result<T, CkError>>),
) -> Result<T, CkError> {
    let (tx, rx) = mpsc::sync_channel(1);
    start(tx);
    rx.recv_timeout(WAIT)
        .map_err(|_| CkError::other("iCloud did not answer"))?
}

/// Asks again after what CloudKit says to wait, while it is busy or the
/// network comes and goes: three times at most.
fn retrying<T>(mut work: impl FnMut() -> Result<T, CkError>) -> Result<T, CkError> {
    let mut tries = 0;
    loop {
        match work() {
            Err(e) if tries < 3 && e.passing() => {
                tries += 1;
                let seconds = e.retry_after.unwrap_or(f64::from(tries));
                std::thread::sleep(Duration::from_secs_f64(seconds.clamp(0.1, 30.0)));
            }
            done => return done,
        }
    }
}

fn container() -> Retained<CKContainer> {
    unsafe { CKContainer::containerWithIdentifier(&NSString::from_str(CONTAINER)) }
}

fn database() -> Retained<CKDatabase> {
    unsafe { container().privateCloudDatabase() }
}

fn zone_id() -> Retained<CKRecordZoneID> {
    unsafe {
        CKRecordZoneID::initWithZoneName_ownerName(
            CKRecordZoneID::alloc(),
            &NSString::from_str(ZONE),
            CKCurrentUserDefaultName,
        )
    }
}

fn record_id(name: &str) -> Retained<CKRecordID> {
    unsafe {
        CKRecordID::initWithRecordName_zoneID(
            CKRecordID::alloc(),
            &NSString::from_str(name),
            &zone_id(),
        )
    }
}

/// A record's system fields, archived: what saving over exactly this save
/// of it needs.
fn system_fields(record: &CKRecord) -> Vec<u8> {
    let coder = NSKeyedArchiver::initRequiringSecureCoding(NSKeyedArchiver::alloc(), true);
    unsafe { record.encodeSystemFieldsWithCoder(&coder) };
    coder.finishEncoding();
    coder.encodedData().to_vec()
}

fn version_of(record: &CKRecord) -> Version {
    Version {
        tag: unsafe { record.recordChangeTag() }
            .map(|t| t.to_string())
            .unwrap_or_default(),
        fields: system_fields(record),
    }
}

/// The record a version's fields describe, with no values yet.
fn record_from(fields: &[u8]) -> Result<Retained<CKRecord>, CkError> {
    let data = NSData::with_bytes(fields);
    let coder = unsafe {
        NSKeyedUnarchiver::initForReadingFromData_error(NSKeyedUnarchiver::alloc(), &data)
    }
    .map_err(|e| ck_error(&e))?;
    unsafe { coder.setRequiresSecureCoding(true) };
    let record = unsafe { CKRecord::initWithCoder(CKRecord::alloc(), &coder) };
    unsafe { coder.finishDecoding() };
    record.ok_or_else(|| CkError::other("a sync record's version could not be read"))
}

fn key(name: &str) -> Retained<NSString> {
    NSString::from_str(name)
}

/// The file a record holds: its bytes, or its asset's.
fn file_of(record: &CKRecord) -> io::Result<File> {
    let name = unsafe { record.recordID().recordName() }.to_string();
    let value = |k: &str| unsafe { record.objectForKey(&key(k)) };
    let as_object =
        |v: &ProtocolObject<dyn objc2_cloud_kit::CKRecordValue>| -> Retained<AnyObject> {
            let o: &AnyObject = v.as_ref();
            o.retain()
        };
    let data = if let Some(d) = value("data").and_then(|v| as_object(&v).downcast::<NSData>().ok())
    {
        d.to_vec()
    } else if let Some(path) = value("asset")
        .and_then(|v| as_object(&v).downcast::<CKAsset>().ok())
        .and_then(|a| unsafe { a.fileURL() })
        .and_then(|u| u.path())
    {
        std::fs::read(path.to_string())?
    } else {
        vec![]
    };
    Ok(File {
        name,
        version: version_of(record),
        data,
    })
}

/// What a fetch of the zone's changes gathers, block by block.
#[derive(Default)]
struct Gathered {
    changed: Vec<File>,
    deleted: Vec<String>,
    token: Option<Vec<u8>>,
    more: bool,
    failed: Option<String>,
    zone_error: Option<CkError>,
}

impl MacCloudKit {
    fn fetch_changes(token: Option<&[u8]>) -> Result<Changes, CkError> {
        let since = match token.filter(|t| !t.is_empty()) {
            Some(t) => {
                let data = NSData::with_bytes(t);
                unsafe {
                    NSKeyedUnarchiver::unarchivedObjectOfClass_fromData_error(
                        CKServerChangeToken::class(),
                        &data,
                    )
                }
                .ok()
                .and_then(|o| o.downcast::<CKServerChangeToken>().ok())
            }
            None => None,
        };
        let zone = zone_id();
        let config = unsafe { CKFetchRecordZoneChangesConfiguration::new() };
        unsafe { config.setPreviousServerChangeToken(since.as_deref()) };
        let zones = NSArray::from_retained_slice(std::slice::from_ref(&zone));
        let by_zone = NSDictionary::from_slices(&[&*zone], &[&*config]);
        let op = unsafe {
            CKFetchRecordZoneChangesOperation::initWithRecordZoneIDs_configurationsByRecordZoneID(
                CKFetchRecordZoneChangesOperation::alloc(),
                &zones,
                Some(&by_zone),
            )
        };
        unsafe { op.setFetchAllChanges(false) };
        let gathered = Arc::new(Mutex::new(Gathered::default()));

        let g = gathered.clone();
        let changed = RcBlock::new(
            move |_: NonNull<CKRecordID>, record: *mut CKRecord, _: *mut NSError| {
                if let Some(r) = held(record)
                    && let Ok(mut g) = g.lock()
                {
                    match file_of(&r) {
                        Ok(f) => g.changed.push(f),
                        Err(e) => g.failed = Some(e.to_string()),
                    }
                }
            },
        );
        unsafe { op.setRecordWasChangedBlock(Some(&changed)) };

        let g = gathered.clone();
        let deleted = RcBlock::new(move |id: NonNull<CKRecordID>, _: NonNull<CKRecordType>| {
            if let Ok(mut g) = g.lock() {
                g.deleted
                    .push(unsafe { id.as_ref().recordName() }.to_string());
            }
        });
        unsafe { op.setRecordWithIDWasDeletedBlock(Some(&deleted)) };

        let g = gathered.clone();
        let zone_done = RcBlock::new(
            move |_: NonNull<CKRecordZoneID>,
                  token: *mut CKServerChangeToken,
                  _: *mut NSData,
                  more: Bool,
                  error: *mut NSError| {
                let Ok(mut g) = g.lock() else { return };
                g.more = more.as_bool();
                if let Some(e) = held(error) {
                    g.zone_error = Some(ck_error(&e));
                }
                if let Some(t) = held(token) {
                    g.token = unsafe {
                        NSKeyedArchiver::archivedDataWithRootObject_requiringSecureCoding_error(
                            &t, true,
                        )
                    }
                    .ok()
                    .map(|d| d.to_vec());
                }
            },
        );
        unsafe { op.setRecordZoneFetchCompletionBlock(Some(&zone_done)) };

        let g = gathered.clone();
        wait(move |tx| {
            let done = RcBlock::new(move |error: *mut NSError| {
                let result = match (held(error), g.lock()) {
                    (_, Ok(mut g)) if g.zone_error.is_some() => {
                        Err(g.zone_error.take().expect("zone error"))
                    }
                    (Some(e), _) => Err(ck_error(&e)),
                    (None, Ok(mut g)) => match g.failed.take() {
                        Some(f) => Err(CkError::other(f)),
                        None => Ok(Changes {
                            changed: std::mem::take(&mut g.changed),
                            deleted: std::mem::take(&mut g.deleted),
                            token: g.token.take().unwrap_or_default(),
                            more: g.more,
                        }),
                    },
                    (None, Err(_)) => Err(CkError::other("a sync thread panicked")),
                };
                let _ = tx.try_send(result);
            });
            unsafe { op.setFetchRecordZoneChangesCompletionBlock(Some(&done)) };
            unsafe { database().addOperation(&op) };
        })
    }

    /// Saves `record` holding `data` with `policy`: its new version.
    /// Puts `data` in `record`: its bytes, or past [`INLINE_LIMIT`] an asset
    /// of a file written for it, to remove once saved.
    fn fill(record: &CKRecord, data: &[u8]) -> Result<Option<std::path::PathBuf>, CkError> {
        if data.len() > INLINE_LIMIT {
            let path = std::env::temp_dir().join(format!(
                "shellwing-cloudkit-{}-{}",
                std::process::id(),
                unsafe { record.recordID().recordName() }
                    .to_string()
                    .replace('/', "_")
            ));
            std::fs::write(&path, data).map_err(|e| CkError::other(e.to_string()))?;
            let url = NSURL::fileURLWithPath(&NSString::from_str(&path.to_string_lossy()));
            let asset = unsafe { CKAsset::initWithFileURL(CKAsset::alloc(), &url) };
            unsafe {
                record.setObject_forKey(Some(ProtocolObject::from_ref(&*asset)), &key("asset"));
                record.setObject_forKey(None, &key("data"));
            }
            Ok(Some(path))
        } else {
            let bytes = NSData::with_bytes(data);
            unsafe {
                record.setObject_forKey(Some(ProtocolObject::from_ref(&*bytes)), &key("data"));
                record.setObject_forKey(None, &key("asset"));
            }
            Ok(None)
        }
    }

    fn save_record(
        record: &CKRecord,
        data: &[u8],
        policy: CKRecordSavePolicy,
    ) -> Result<Version, CkError> {
        let asset_file = Self::fill(record, data)?;
        let name = unsafe { record.recordID().recordName() }.to_string();
        let saved = retrying(|| {
            Self::save_records(&[record], policy)?
                .remove(&name)
                .unwrap_or_else(|| Err(CkError::other("iCloud saved nothing")))
        });
        if let Some(path) = asset_file {
            let _ = std::fs::remove_file(path);
        }
        saved
    }

    /// Saves `records` in one operation: each one's result, by name. Fails
    /// as a whole only when CloudKit said nothing of some.
    fn save_records(
        records: &[&CKRecord],
        policy: CKRecordSavePolicy,
    ) -> Result<HashMap<String, Result<Version, CkError>>, CkError> {
        let count = records.len();
        let op = unsafe {
            CKModifyRecordsOperation::initWithRecordsToSave_recordIDsToDelete(
                CKModifyRecordsOperation::alloc(),
                Some(&NSArray::from_slice(records)),
                None,
            )
        };
        unsafe {
            op.setSavePolicy(policy);
            op.setAtomic(false);
        }
        wait(|tx| {
            let got: Arc<Mutex<HashMap<String, Result<Version, CkError>>>> = Arc::default();
            let each = got.clone();
            let one = RcBlock::new(
                move |id: NonNull<CKRecordID>, saved: *mut CKRecord, error: *mut NSError| {
                    let name = unsafe { id.as_ref().recordName() }.to_string();
                    let result = match (held(saved), held(error)) {
                        (_, Some(e)) => Err(ck_error(&e)),
                        (Some(r), None) => Ok(version_of(&r)),
                        (None, None) => Err(CkError::other("iCloud saved nothing")),
                    };
                    if let Ok(mut got) = each.lock() {
                        got.insert(name, result);
                    }
                },
            );
            unsafe { op.setPerRecordSaveBlock(Some(&one)) };
            let all = RcBlock::new(
                move |_: *mut NSArray<CKRecord>,
                      _: *mut NSArray<CKRecordID>,
                      error: *mut NSError| {
                    // Each record's own result came first; this is the
                    // operation's failure, for those that had none.
                    let got = got
                        .lock()
                        .map(|mut g| std::mem::take(&mut *g))
                        .unwrap_or_default();
                    let _ = tx.try_send(match held(error) {
                        Some(e) if got.len() < count => Err(ck_error(&e)),
                        _ => Ok(got),
                    });
                },
            );
            unsafe { op.setModifyRecordsCompletionBlock(Some(&all)) };
            unsafe { database().addOperation(&op) };
        })
    }

    /// New records, and saves over a version: one operation for them all,
    /// those CloudKit asks to wait for asked again, the zone made if there
    /// is none.
    fn save_batch(files: &[&Save]) -> Result<Vec<Saved>, CkError> {
        let mut records = Vec::with_capacity(files.len());
        let mut asset_files = Vec::new();
        let mut failed = None;
        for f in files {
            let record = match &f.expect {
                Expect::Version(v) => record_from(&v.fields),
                Expect::Absent | Expect::Any => Ok(unsafe {
                    CKRecord::initWithRecordType_recordID(
                        CKRecord::alloc(),
                        &NSString::from_str(RECORD_TYPE),
                        &record_id(&f.name),
                    )
                }),
            };
            match record.and_then(|r| Self::fill(&r, &f.data).map(|a| (r, a))) {
                Ok((r, a)) => {
                    records.push(r);
                    asset_files.extend(a);
                }
                Err(e) => {
                    failed = Some(e);
                    break;
                }
            }
        }
        let saved = match failed {
            Some(e) => Err(e),
            None => Self::save_each(files, &records),
        };
        for path in asset_files {
            let _ = std::fs::remove_file(path);
        }
        saved
    }

    fn save_each(files: &[&Save], records: &[Retained<CKRecord>]) -> Result<Vec<Saved>, CkError> {
        let mut answers: Vec<Option<Saved>> = vec![None; files.len()];
        let mut todo: Vec<usize> = (0..files.len()).collect();
        let (mut tries, mut zone_made) = (0, false);
        while !todo.is_empty() {
            let batch: Vec<&CKRecord> = todo.iter().map(|&i| &*records[i]).collect();
            let mut got = retrying(|| {
                Self::save_records(&batch, CKRecordSavePolicy::IfServerRecordUnchanged)
            })?;
            let (mut again, mut zone, mut wait_for) = (Vec::new(), false, None::<f64>);
            for i in todo {
                match got.remove(&files[i].name) {
                    Some(Ok(v)) => answers[i] = Some(Saved::Done(v)),
                    Some(Err(e)) if e.is(CKErrorCode::ServerRecordChanged) => {
                        answers[i] = Some(Saved::Changed);
                    }
                    Some(Err(e)) if e.is(CKErrorCode::ZoneNotFound) && !zone_made => {
                        zone = true;
                        again.push(i);
                    }
                    Some(Err(e)) if e.passing() && tries < 3 => {
                        wait_for = Some(wait_for.unwrap_or(0.0).max(e.retry_after.unwrap_or(1.0)));
                        again.push(i);
                    }
                    Some(Err(e)) => return Err(e),
                    None => return Err(CkError::other("iCloud said nothing of a record")),
                }
            }
            if zone {
                Self::make_zone()?;
                zone_made = true;
            } else if let Some(seconds) = wait_for {
                tries += 1;
                std::thread::sleep(Duration::from_secs_f64(seconds.clamp(0.1, 30.0)));
            }
            todo = again;
        }
        Ok(answers.into_iter().flatten().collect())
    }

    fn make_zone() -> Result<(), CkError> {
        let zone = unsafe { CKRecordZone::initWithZoneID(CKRecordZone::alloc(), &zone_id()) };
        retrying(|| {
            wait(|tx| {
                let done = RcBlock::new(move |_: *mut CKRecordZone, error: *mut NSError| {
                    let _ = tx.try_send(match held(error) {
                        Some(e) => Err(ck_error(&e)),
                        None => Ok(()),
                    });
                });
                unsafe { database().saveRecordZone_completionHandler(&zone, &done) };
            })
        })
    }

    /// Saves, making the zone first if there is none.
    fn save_in_zone(
        record: &CKRecord,
        data: &[u8],
        policy: CKRecordSavePolicy,
    ) -> Result<Version, CkError> {
        match Self::save_record(record, data, policy) {
            Err(e) if e.is(CKErrorCode::ZoneNotFound) => {
                Self::make_zone()?;
                Self::save_record(record, data, policy)
            }
            done => done,
        }
    }
}

impl CloudStore for MacCloudKit {
    fn account(&self) -> io::Result<String> {
        let status = wait(|tx| {
            let done = RcBlock::new(move |status: CKAccountStatus, error: *mut NSError| {
                let _ = tx.try_send(match held(error) {
                    Some(e) => Err(ck_error(&e)),
                    None => Ok(status.0),
                });
            });
            unsafe { container().accountStatusWithCompletionHandler(&done) };
        })
        .map_err(CkError::io)?;
        if status != CKAccountStatus::Available.0 {
            return Err(io::Error::new(
                io::ErrorKind::PermissionDenied,
                match CKAccountStatus(status) {
                    CKAccountStatus::Restricted => "iCloud is restricted on this Mac",
                    CKAccountStatus::TemporarilyUnavailable => {
                        "iCloud is not available right now: check that you are signed in, in System Settings"
                    }
                    _ => {
                        "this Mac is not signed in to iCloud: sign in in System Settings, then try again"
                    }
                },
            ));
        }
        wait(|tx| {
            let done = RcBlock::new(move |id: *mut CKRecordID, error: *mut NSError| {
                let _ = tx.try_send(match (held(id), held(error)) {
                    (_, Some(e)) => Err(ck_error(&e)),
                    (Some(id), None) => Ok(unsafe { id.recordName() }.to_string()),
                    (None, None) => Err(CkError::other("iCloud gave no account")),
                });
            });
            unsafe { container().fetchUserRecordIDWithCompletionHandler(&done) };
        })
        .map_err(CkError::io)
    }

    fn changes(&self, token: Option<&[u8]>) -> io::Result<Option<Changes>> {
        match retrying(|| Self::fetch_changes(token)) {
            Ok(c) => Ok(Some(c)),
            Err(e) if e.is(CKErrorCode::ChangeTokenExpired) => Ok(None),
            // No zone yet: nothing there. One that went (iCloud's data
            // reset) is asked about from nothing.
            Err(e) if e.is(CKErrorCode::ZoneNotFound) => {
                if token.is_some_and(|t| !t.is_empty()) {
                    Ok(None)
                } else {
                    Ok(Some(Changes::default()))
                }
            }
            Err(e) => Err(e.io()),
        }
    }

    fn save(&self, name: &str, data: &[u8], expect: &Expect) -> io::Result<Saved> {
        let (record, policy) = match expect {
            Expect::Version(v) => (
                record_from(&v.fields).map_err(CkError::io)?,
                CKRecordSavePolicy::IfServerRecordUnchanged,
            ),
            Expect::Absent | Expect::Any => {
                let record = unsafe {
                    CKRecord::initWithRecordType_recordID(
                        CKRecord::alloc(),
                        &NSString::from_str(RECORD_TYPE),
                        &record_id(name),
                    )
                };
                let policy = if matches!(expect, Expect::Any) {
                    CKRecordSavePolicy::AllKeys
                } else {
                    CKRecordSavePolicy::IfServerRecordUnchanged
                };
                (record, policy)
            }
        };
        match Self::save_in_zone(&record, data, policy) {
            Ok(v) => Ok(Saved::Done(v)),
            Err(e) if e.is(CKErrorCode::ServerRecordChanged) => {
                // Written over whatever is there: over theirs, then.
                match (expect, e.server_fields) {
                    (Expect::Any, Some(fields)) => {
                        let theirs = record_from(&fields).map_err(CkError::io)?;
                        Self::save_in_zone(
                            &theirs,
                            data,
                            CKRecordSavePolicy::IfServerRecordUnchanged,
                        )
                        .map(Saved::Done)
                        .map_err(CkError::io)
                    }
                    _ => Ok(Saved::Changed),
                }
            }
            Err(e) => Err(e.io()),
        }
    }

    /// New records and saves over a version in one operation; one written
    /// over whatever is there (none in a sync) on its own.
    fn save_all(&self, files: &[Save]) -> io::Result<Vec<Saved>> {
        let (any, batched): (Vec<usize>, Vec<usize>) =
            (0..files.len()).partition(|&i| matches!(files[i].expect, Expect::Any));
        let mut answers: Vec<Option<Saved>> = vec![None; files.len()];
        if !batched.is_empty() {
            let these: Vec<&Save> = batched.iter().map(|&i| &files[i]).collect();
            let saved = Self::save_batch(&these).map_err(CkError::io)?;
            for (i, s) in batched.into_iter().zip(saved) {
                answers[i] = Some(s);
            }
        }
        for i in any {
            let f = &files[i];
            answers[i] = Some(self.save(&f.name, &f.data, &f.expect)?);
        }
        Ok(answers.into_iter().flatten().collect())
    }

    fn delete(&self, name: &str) -> io::Result<()> {
        let id = record_id(name);
        let gone = retrying(|| {
            wait(|tx| {
                let done = RcBlock::new(move |_: *mut CKRecordID, error: *mut NSError| {
                    let _ = tx.try_send(match held(error) {
                        Some(e) => Err(ck_error(&e)),
                        None => Ok(()),
                    });
                });
                unsafe { database().deleteRecordWithID_completionHandler(&id, &done) };
            })
        });
        match gone {
            Err(e) if e.is(CKErrorCode::UnknownItem) || e.is(CKErrorCode::ZoneNotFound) => Ok(()),
            done => done.map_err(CkError::io),
        }
    }

    fn watch(&self) -> io::Result<()> {
        let subscription = unsafe {
            CKDatabaseSubscription::initWithSubscriptionID(
                CKDatabaseSubscription::alloc(),
                &NSString::from_str(SUBSCRIPTION),
            )
        };
        let info = unsafe { CKNotificationInfo::new() };
        // Silent: it wakes the app, and shows nothing.
        unsafe {
            info.setShouldSendContentAvailable(true);
            subscription.setNotificationInfo(Some(&info));
        }
        retrying(|| {
            wait(|tx| {
                let done = RcBlock::new(move |_: *mut CKSubscription, error: *mut NSError| {
                    let _ = tx.try_send(match held(error) {
                        Some(e) => Err(ck_error(&e)),
                        None => Ok(()),
                    });
                });
                unsafe { database().saveSubscription_completionHandler(&subscription, &done) };
            })
        })
        .map_err(CkError::io)?;
        register_for_pushes();
        Ok(())
    }
}
