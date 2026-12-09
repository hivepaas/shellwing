//! Syncing on a phone: the desktop's own worker (`shellwing_core::sync`),
//! with a place set up here (a WebDAV folder, S3-compatible storage, a Git
//! repository over HTTPS, or a folder the app was given, such as one in
//! iCloud Drive or, on Android, one another app syncs), or joined from the desktop with the recovery key, a
//! passphrase, or pairing. iOS runs no `git`: there, libgit2 does
//! (`shellwing_remote::LibGitRepo`), the desktop's repository as it is.

use std::sync::{Arc, Mutex};
use std::time::SystemTime;

use shellwing_config::{
    DropboxSync, GitSync, GoogleDriveSync, ICloudSync, OneDriveSync, S3Sync, ServerSync, SyncPlace,
    SyncPlaceText, WebDavSync,
};
use shellwing_core::sync::{self as worker, SyncEvent, SyncWorker};
use shellwing_i18n::tr;
use shellwing_remote::{documents, icloud};
use shellwing_vault::{AskState, FolderState, Request};

use crate::{MobileError, Shellwing};

/// Told when the sync's state moved: a sync done (hosts may have changed),
/// a device asking to join, pairing going on. Off the main thread.
#[uniffi::export(with_foreign)]
pub trait SyncListener: Send + Sync {
    fn changed(&self);
}

/// Access tokens for Google Drive from the phone's own sign-in (Android:
/// Google Play services' AuthorizationClient). The core asks whenever it
/// needs one, off the main thread.
#[uniffi::export(with_foreign)]
pub trait GoogleTokens: Send + Sync {
    /// A token for `drive.appdata` of `account` (its address). `again`:
    /// Drive refused the last one. Fails when the person has to sign in
    /// again, on screen.
    fn access_token(&self, account: String, again: bool) -> Result<String, MobileError>;
}

/// Signing in to Google in the app's browser sheet (iOS's
/// ASWebAuthenticationSession): open `url`, wait for the sheet to come back
/// to `scheme`, and give that address to `finish`.
#[derive(uniffi::Object)]
pub struct GoogleSignIn(shellwing_remote::gdrive::AppSignIn);

/// What signing in gave: the refresh token (the place's secret) and whose
/// account it is.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct GoogleSignedIn {
    pub refresh_token: String,
    pub account: GoogleAccount,
}

#[uniffi::export]
impl GoogleSignIn {
    #[uniffi::constructor]
    pub fn new() -> Result<Arc<Self>, MobileError> {
        let sign_in = shellwing_remote::gdrive::AppSignIn::begin().map_err(MobileError::of)?;
        Ok(Arc::new(GoogleSignIn(sign_in)))
    }

    /// What to open in the browser sheet.
    pub fn url(&self) -> String {
        self.0.browser_url().to_string()
    }

    /// The scheme the sheet comes back to.
    pub fn scheme(&self) -> String {
        self.0.scheme().to_string()
    }

    /// The address the sheet came back to: its code, exchanged. Blocks on
    /// the network: off the main thread.
    pub fn finish(&self, callback: String) -> Result<GoogleSignedIn, MobileError> {
        let (refresh_token, a) = self.0.finish(&callback).map_err(MobileError::of)?;
        Ok(GoogleSignedIn {
            refresh_token,
            account: GoogleAccount {
                email: a.email,
                id: a.id,
            },
        })
    }
}

/// Signing in to a shellwing server in the browser sheet (iOS) or a tab
/// (Android): open `url`; it comes back to the app's scheme
/// (`com.hivepaas.shellwing://server`), and that address goes to `finish`.
/// The server signs the person in its own way, and they approve this phone.
#[derive(uniffi::Object)]
pub struct ServerSignIn(shellwing_remote::server::AppSignIn);

/// What signing in to a server gave: its address as checked (the place's)
/// and the refresh token (the place's secret).
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct ServerSignedIn {
    pub url: String,
    pub refresh_token: String,
}

#[uniffi::export]
impl ServerSignIn {
    /// `address` as typed; `device`, how the server lists this phone (empty:
    /// the system's name for it).
    #[uniffi::constructor]
    pub fn new(address: String, device: String) -> Result<Arc<Self>, MobileError> {
        if address.trim().is_empty() {
            return Err(MobileError::Failed(tr!("Fill in the server's address.")));
        }
        if shellwing_remote::server::check_address(&address).is_err() {
            return Err(MobileError::Failed(tr!(
                "The address starts with https://."
            )));
        }
        let device = match device.trim() {
            "" => worker::device_name(),
            d => d.to_string(),
        };
        let sign_in =
            shellwing_remote::server::AppSignIn::begin(&address, &device, std::env::consts::OS)
                .map_err(MobileError::of)?;
        Ok(Arc::new(ServerSignIn(sign_in)))
    }

    /// What to open in the browser.
    pub fn url(&self) -> String {
        self.0.browser_url().to_string()
    }

    /// The scheme the browser comes back to (iOS's browser sheet waits for
    /// it).
    pub fn scheme(&self) -> String {
        scheme_of(shellwing_remote::server::APP_REDIRECT)
    }

    /// The address the browser came back to: its code, exchanged. Blocks on
    /// the network: off the main thread.
    pub fn finish(&self, address: String) -> Result<ServerSignedIn, MobileError> {
        let refresh_token = self.0.finish(&address).map_err(MobileError::of)?;
        Ok(ServerSignedIn {
            url: self.0.server().to_string(),
            refresh_token,
        })
    }
}

/// The scheme of an app's redirect (`scheme://host`).
fn scheme_of(redirect: &str) -> String {
    redirect.split("://").next().unwrap_or(redirect).to_string()
}

/// Signing in to Microsoft in a browser tab (Android's Custom Tab, iOS's
/// browser sheet): open
/// `url`; the tab comes back to the app's scheme (`com.hivepaas.shellwing://auth`),
/// and that address goes to `finish`.
#[derive(uniffi::Object)]
pub struct MicrosoftSignIn(shellwing_remote::onedrive::AppSignIn);

/// What signing in to Microsoft gave: the refresh token (the place's
/// secret) and whose account it is.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct MicrosoftSignedIn {
    pub refresh_token: String,
    pub account: MicrosoftAccount,
}

/// A Microsoft account, as Graph names it.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct MicrosoftAccount {
    /// Its address, to show.
    pub email: String,
    /// Its id, which the place keeps: another account is refused.
    pub id: String,
}

#[uniffi::export]
impl MicrosoftSignIn {
    #[uniffi::constructor]
    pub fn new() -> Result<Arc<Self>, MobileError> {
        let sign_in = shellwing_remote::onedrive::AppSignIn::begin().map_err(MobileError::of)?;
        Ok(Arc::new(MicrosoftSignIn(sign_in)))
    }

    /// What to open in the browser tab.
    pub fn url(&self) -> String {
        self.0.browser_url().to_string()
    }

    /// The scheme the tab comes back to (iOS's browser sheet waits for it).
    pub fn scheme(&self) -> String {
        scheme_of(shellwing_remote::onedrive::APP_REDIRECT)
    }

    /// The address the tab came back to: its code, exchanged. Blocks on the
    /// network: off the main thread.
    pub fn finish(&self, address: String) -> Result<MicrosoftSignedIn, MobileError> {
        let (refresh_token, a) = self.0.finish(&address).map_err(MobileError::of)?;
        Ok(MicrosoftSignedIn {
            refresh_token,
            account: MicrosoftAccount {
                email: a.email,
                id: a.id,
            },
        })
    }
}

/// Signing in to Dropbox in a browser tab (Android's Custom Tab, iOS's
/// browser sheet): open `url`; the tab comes back to the app's scheme
/// (`com.hivepaas.shellwing://auth`, as Microsoft's does), and that address
/// goes to `finish`.
#[derive(uniffi::Object)]
pub struct DropboxSignIn(shellwing_remote::dropbox::AppSignIn);

/// What signing in to Dropbox gave: the refresh token (the place's secret)
/// and whose account it is.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct DropboxSignedIn {
    pub refresh_token: String,
    pub account: DropboxAccount,
}

/// A Dropbox account, as Dropbox names it.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct DropboxAccount {
    /// Its address, to show.
    pub email: String,
    /// Its id (`dbid:…`), which the place keeps: another account is refused.
    pub id: String,
}

#[uniffi::export]
impl DropboxSignIn {
    #[uniffi::constructor]
    pub fn new() -> Result<Arc<Self>, MobileError> {
        let sign_in = shellwing_remote::dropbox::AppSignIn::begin().map_err(MobileError::of)?;
        Ok(Arc::new(DropboxSignIn(sign_in)))
    }

    /// What to open in the browser tab.
    pub fn url(&self) -> String {
        self.0.browser_url().to_string()
    }

    /// The scheme the tab comes back to (iOS's browser sheet waits for it).
    pub fn scheme(&self) -> String {
        let redirect = shellwing_remote::dropbox::APP_REDIRECT;
        redirect.split("://").next().unwrap_or(redirect).to_string()
    }

    /// The address the tab came back to: its code, exchanged. Blocks on the
    /// network: off the main thread.
    pub fn finish(&self, address: String) -> Result<DropboxSignedIn, MobileError> {
        let (refresh_token, a) = self.0.finish(&address).map_err(MobileError::of)?;
        Ok(DropboxSignedIn {
            refresh_token,
            account: DropboxAccount {
                email: a.email,
                id: a.id,
            },
        })
    }
}

/// Signing in to iCloud in a browser tab, where the system does not reach
/// iCloud (Android's Custom Tab; docs/design/sync.md, through the web): open
/// `url`; Apple sends the tab back to the app's scheme
/// (`cloudkit-icloud.com.hivepaas.shellwing://signed-in`), and that address
/// goes to `finish`.
#[derive(uniffi::Object)]
pub struct ICloudSignIn {
    url: String,
}

/// What signing in to iCloud gave: the web auth token (the place's secret,
/// which the core renews as it syncs) and whose iCloud it is.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct ICloudSignedIn {
    pub web_token: String,
    pub account_id: String,
}

#[uniffi::export]
impl ICloudSignIn {
    /// Asks iCloud where to sign in. Blocks on the network: off the main
    /// thread.
    #[uniffi::constructor]
    pub fn new() -> Result<Arc<Self>, MobileError> {
        let url = icloud::web::sign_in_address().map_err(MobileError::of)?;
        Ok(Arc::new(ICloudSignIn { url }))
    }

    /// What to open in the browser tab.
    pub fn url(&self) -> String {
        self.url.clone()
    }

    /// The address the tab came back to: its token, and whose iCloud that
    /// is. Blocks on the network: off the main thread.
    pub fn finish(&self, address: String) -> Result<ICloudSignedIn, MobileError> {
        let token = icloud::web::token_from_callback(&address).ok_or_else(|| {
            MobileError::Failed(tr!("iCloud did not send a sign-in back: sign in again."))
        })?;
        let token = shellwing_remote::Token::new(&token);
        let store = icloud::web::WebStore::open(token.clone()).map_err(MobileError::of)?;
        let account_id = icloud::CloudStore::account(&store).map_err(MobileError::of)?;
        Ok(ICloudSignedIn {
            web_token: token.current(),
            account_id,
        })
    }
}

/// Whether this phone reaches iCloud through the web, signing in in a
/// browser tab: off Apple's devices, in a build that has the API token.
#[uniffi::export]
pub fn icloud_through_the_web() -> bool {
    !cfg!(target_vendor = "apple") && icloud::web::offered()
}

/// The Google account a token is of, as Drive names it.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct GoogleAccount {
    /// Its address, to show and to sign in with again.
    pub email: String,
    /// Its id in Drive (`permissionId`).
    pub id: String,
}

/// [`GoogleTokens`] as the core asks for them: for the account of the place
/// now.
struct PlatformTokens {
    tokens: Arc<dyn GoogleTokens>,
    store: shellwing_config::Store,
}

impl shellwing_remote::gdrive::AccessTokens for PlatformTokens {
    fn access_token(&self, again: bool) -> std::io::Result<String> {
        let account = match self.store.settings().ok().and_then(|s| s.sync.google_drive) {
            Some(g) => g.account,
            None => String::new(),
        };
        self.tokens
            .access_token(account, again)
            .map_err(|e| std::io::Error::new(std::io::ErrorKind::PermissionDenied, e.to_string()))
    }
}

/// The person's CloudKit private database, as the app reaches it (iOS's
/// CloudKit, the container `iCloud.com.hivepaas.shellwing`, the zone
/// `shellwing`). The core calls it off the main thread and waits: each call
/// blocks until CloudKit answers.
#[uniffi::export(with_foreign)]
pub trait ICloudStore: Send + Sync {
    /// The signed-in account's id in the container (its user record's
    /// name); fails when no account is signed in.
    fn account(&self) -> Result<String, MobileError>;
    /// The zone's changes since `token` (None: every record). None: the
    /// token is too old.
    fn changes(&self, token: Option<Vec<u8>>) -> Result<Option<CloudChanges>, MobileError>;
    fn save(
        &self,
        name: String,
        data: Vec<u8>,
        expect: CloudExpect,
    ) -> Result<CloudSaved, MobileError>;
    /// Saves several records in one request, each as `save` would: an
    /// answer each, in order. At most 100, about 1 MB in all (or one
    /// bigger).
    fn save_all(&self, files: Vec<CloudSave>) -> Result<Vec<CloudSaved>, MobileError>;
    /// Removes the record; one already gone is fine.
    fn delete(&self, name: String) -> Result<(), MobileError>;
    /// Has iCloud push this device a silent notice when the database
    /// changes (a database subscription), and registers for it; the app
    /// hands each to [`icloud_changed`].
    fn watch(&self) -> Result<(), MobileError>;
}

/// A record of the zone: a file of the engine's.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct CloudFile {
    pub name: String,
    pub version: CloudVersion,
    pub data: Vec<u8>,
}

/// A save of a record: its change tag, and its archived system fields, to
/// save over exactly that one.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct CloudVersion {
    pub tag: String,
    pub fields: Vec<u8>,
}

#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct CloudChanges {
    pub changed: Vec<CloudFile>,
    pub deleted: Vec<String>,
    pub token: Vec<u8>,
    /// More wait: ask again from `token`.
    pub more: bool,
}

/// One of the records `save_all` saves.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct CloudSave {
    pub name: String,
    pub data: Vec<u8>,
    pub expect: CloudExpect,
}

/// What a save is conditional on.
#[derive(Clone, Debug, PartialEq, uniffi::Enum)]
pub enum CloudExpect {
    /// Nothing (`allKeys`).
    Any,
    /// No such record yet: a new one, `ifServerRecordUnchanged`.
    Absent,
    /// Still this save of it: from its fields, `ifServerRecordUnchanged`.
    Version { version: CloudVersion },
}

impl From<icloud::Expect> for CloudExpect {
    fn from(e: icloud::Expect) -> Self {
        match e {
            icloud::Expect::Any => CloudExpect::Any,
            icloud::Expect::Absent => CloudExpect::Absent,
            icloud::Expect::Version(v) => CloudExpect::Version { version: v.into() },
        }
    }
}

impl From<CloudSaved> for icloud::Saved {
    fn from(s: CloudSaved) -> Self {
        match s {
            CloudSaved::Done { version } => icloud::Saved::Done(version.into()),
            CloudSaved::Changed => icloud::Saved::Changed,
        }
    }
}

#[derive(Clone, Debug, PartialEq, uniffi::Enum)]
pub enum CloudSaved {
    Done {
        version: CloudVersion,
    },
    /// `serverRecordChanged`: another device saved it first.
    Changed,
}

/// [`ICloudStore`] as the core's backend asks it.
struct PlatformCloud(Arc<dyn ICloudStore>);

fn cloud_err(e: MobileError) -> std::io::Error {
    std::io::Error::other(e.to_string())
}

impl From<CloudVersion> for icloud::Version {
    fn from(v: CloudVersion) -> Self {
        icloud::Version {
            tag: v.tag,
            fields: v.fields,
        }
    }
}

impl From<icloud::Version> for CloudVersion {
    fn from(v: icloud::Version) -> Self {
        CloudVersion {
            tag: v.tag,
            fields: v.fields,
        }
    }
}

impl icloud::CloudStore for PlatformCloud {
    fn account(&self) -> std::io::Result<String> {
        self.0.account().map_err(cloud_err)
    }

    fn changes(&self, token: Option<&[u8]>) -> std::io::Result<Option<icloud::Changes>> {
        Ok(self
            .0
            .changes(token.map(<[u8]>::to_vec))
            .map_err(cloud_err)?
            .map(|c| icloud::Changes {
                changed: c
                    .changed
                    .into_iter()
                    .map(|f| icloud::File {
                        name: f.name,
                        version: f.version.into(),
                        data: f.data,
                    })
                    .collect(),
                deleted: c.deleted,
                token: c.token,
                more: c.more,
            }))
    }

    fn save(
        &self,
        name: &str,
        data: &[u8],
        expect: &icloud::Expect,
    ) -> std::io::Result<icloud::Saved> {
        let saved = self
            .0
            .save(name.to_string(), data.to_vec(), expect.clone().into())
            .map_err(cloud_err)?;
        Ok(saved.into())
    }

    fn save_all(&self, files: &[icloud::Save]) -> std::io::Result<Vec<icloud::Saved>> {
        let files = files
            .iter()
            .map(|f| CloudSave {
                name: f.name.clone(),
                data: f.data.clone(),
                expect: f.expect.clone().into(),
            })
            .collect();
        let saved = self.0.save_all(files).map_err(cloud_err)?;
        Ok(saved.into_iter().map(Into::into).collect())
    }

    fn delete(&self, name: &str) -> std::io::Result<()> {
        self.0.delete(name.to_string()).map_err(cloud_err)
    }

    fn watch(&self) -> std::io::Result<()> {
        self.0.watch().map_err(cloud_err)
    }
}

/// Where the core reaches iCloud: the phone's CloudKit. Set before the core
/// is made ([`Shellwing::new`]): its sync worker opens the place at once.
#[uniffi::export]
pub fn set_icloud_store(store: Arc<dyn ICloudStore>) {
    icloud::set_platform_store(Some(Arc::new(PlatformCloud(store))));
}

/// Folders Android lends the app by their address (`content://…/tree/…`,
/// from the system's folder picker), as the app reaches them through its
/// content resolver. `path` is a file's under the folder, `/`-separated.
/// The core calls it off the main thread and waits.
#[uniffi::export(with_foreign)]
pub trait DocumentTrees: Send + Sync {
    /// The names in the folder `path`; none when it is not there.
    fn list(&self, tree: String, path: String) -> Result<Vec<String>, MobileError>;
    /// The file at `path`; None when it is not there.
    fn read(&self, tree: String, path: String) -> Result<Option<Vec<u8>>, MobileError>;
    /// Writes the file at `path` whole, making its folders.
    fn write(&self, tree: String, path: String, data: Vec<u8>) -> Result<(), MobileError>;
    /// Removes the file at `path`; one already gone is fine.
    fn remove(&self, tree: String, path: String) -> Result<(), MobileError>;
}

/// [`DocumentTrees`] as the core's backend asks it.
struct PlatformTrees(Arc<dyn DocumentTrees>);

impl documents::DocumentTrees for PlatformTrees {
    fn list(&self, tree: &str, path: &str) -> std::io::Result<Vec<String>> {
        self.0.list(tree.into(), path.into()).map_err(cloud_err)
    }
    fn read(&self, tree: &str, path: &str) -> std::io::Result<Option<Vec<u8>>> {
        self.0.read(tree.into(), path.into()).map_err(cloud_err)
    }
    fn write(&self, tree: &str, path: &str, data: &[u8]) -> std::io::Result<()> {
        self.0
            .write(tree.into(), path.into(), data.to_vec())
            .map_err(cloud_err)
    }
    fn remove(&self, tree: &str, path: &str) -> std::io::Result<()> {
        self.0.remove(tree.into(), path.into()).map_err(cloud_err)
    }
}

/// Where the core reaches a folder given by its address ([`Place::Folder`]
/// with a `content://` path): Android's content resolver. Set before the
/// core is made ([`Shellwing::new`]): its sync worker opens the place at once.
#[uniffi::export]
pub fn set_document_trees(trees: Arc<dyn DocumentTrees>) {
    documents::set_platform(Some(Arc::new(PlatformTrees(trees))));
}

/// iCloud pushed a notice that the database changed: the sync asks it
/// again, at once.
#[uniffi::export]
pub fn icloud_changed() {
    icloud::changed();
}

/// Where the vault syncs.
#[derive(Clone, Debug, PartialEq, uniffi::Enum)]
pub enum Place {
    WebDav {
        /// The folder's address: `https://cloud.example.com/remote.php/dav/files/me/`.
        url: String,
        user: String,
    },
    S3 {
        endpoint: String,
        /// Empty: `auto`, as R2 takes.
        region: String,
        bucket: String,
        /// A folder in the bucket; empty: its top.
        prefix: String,
        access_key: String,
    },
    /// A shellwing server, signed in to in the browser ([`ServerSignIn`]):
    /// the device's refresh token is the place's secret.
    Server { url: String },
    /// A folder on the phone the app may use: on iOS a path (one in iCloud
    /// Drive, chosen in Files); on Android the address the folder picker
    /// gave (`content://…`), reached through [`DocumentTrees`].
    Folder { path: String },
    /// A Git repository, by its `https://` address, signed in to with a
    /// token (the place's secret).
    Git {
        url: String,
        /// Empty: the repository's default.
        branch: String,
        /// Who the token signs in as, where the host needs it; empty: any.
        user: String,
    },
    /// The app's hidden folder in a Google account's Drive, signed in to on
    /// the phone ([`GoogleTokens`]): no secret is kept.
    GoogleDrive { account: String, account_id: String },
    /// The app's zone in the person's iCloud, the account it was connected
    /// with: on Apple's devices through [`ICloudStore`], no secret kept;
    /// elsewhere through the web ([`ICloudSignIn`]), its web auth token the
    /// place's secret.
    ICloud { account_id: String },
    /// The app folder in a Microsoft account's OneDrive
    /// ([`MicrosoftSignIn`]): its refresh token is the place's secret.
    OneDrive { account: String, account_id: String },
    /// The app folder in a Dropbox account ([`DropboxSignIn`]): its refresh
    /// token is the place's secret.
    Dropbox { account: String, account_id: String },
}

impl Place {
    fn config(&self) -> SyncPlace {
        match self.clone() {
            Place::WebDav { url, user } => SyncPlace::WebDav(WebDavSync { url, user }),
            Place::S3 {
                endpoint,
                region,
                bucket,
                prefix,
                access_key,
            } => SyncPlace::S3(S3Sync {
                endpoint,
                region,
                bucket,
                prefix,
                access_key,
            }),
            Place::Server { url } => SyncPlace::Server(ServerSync { url }),
            Place::Folder { path } => SyncPlace::Folder(path.into()),
            Place::Git { url, branch, user } => SyncPlace::Git(GitSync {
                url,
                branch,
                user,
                // Not read on a phone: it has only the built-in git.
                ..Default::default()
            }),
            Place::GoogleDrive {
                account,
                account_id,
            } => SyncPlace::GoogleDrive(GoogleDriveSync {
                account,
                account_id,
            }),
            Place::ICloud { account_id } => SyncPlace::ICloud(ICloudSync { account_id }),
            Place::OneDrive {
                account,
                account_id,
            } => SyncPlace::OneDrive(OneDriveSync {
                account,
                account_id,
            }),
            Place::Dropbox {
                account,
                account_id,
            } => SyncPlace::Dropbox(DropboxSync {
                account,
                account_id,
            }),
        }
    }

    /// The place, as the phones set it.
    fn of(place: &SyncPlace) -> Option<Place> {
        Some(match place.clone() {
            SyncPlace::WebDav(w) => Place::WebDav {
                url: w.url,
                user: w.user,
            },
            SyncPlace::S3(s) => Place::S3 {
                endpoint: s.endpoint,
                region: s.region,
                bucket: s.bucket,
                prefix: s.prefix,
                access_key: s.access_key,
            },
            SyncPlace::Server(s) => Place::Server { url: s.url },
            SyncPlace::Folder(f) => Place::Folder {
                path: f.to_string_lossy().into_owned(),
            },
            SyncPlace::Git(g) => Place::Git {
                url: g.url,
                branch: g.branch,
                user: g.user,
            },
            SyncPlace::GoogleDrive(g) => Place::GoogleDrive {
                account: g.account,
                account_id: g.account_id,
            },
            SyncPlace::ICloud(c) => Place::ICloud {
                account_id: c.account_id,
            },
            SyncPlace::OneDrive(o) => Place::OneDrive {
                account: o.account,
                account_id: o.account_id,
            },
            SyncPlace::Dropbox(d) => Place::Dropbox {
                account: d.account,
                account_id: d.account_id,
            },
        })
    }
}

/// What connecting to a place found.
#[derive(Clone, Debug, PartialEq, uniffi::Enum)]
pub enum Connected {
    /// It was empty (or this vault's): it syncs there now. The recovery key
    /// opens it on other devices: shown to write down.
    Started { recovery_key: String },
    /// Another device's vault is there: joined with its recovery key, its
    /// passphrase (`passphrase`: one is set), or by pairing.
    Other { passphrase: bool },
}

/// A device asking to join the vault, from another one that syncs there.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct JoinRequest {
    pub id: String,
    pub device: String,
    /// What both devices show: approved only when they match.
    pub code: String,
}

/// This device's request to join, while pairing.
#[derive(Clone, Debug, PartialEq, uniffi::Enum)]
pub enum Pairing {
    /// No device that syncs has answered yet.
    Waiting,
    /// `device` answered: approve there if it shows `code`.
    Compare {
        device: String,
        code: String,
    },
    Joined,
    Refused,
    /// Nobody approved in 10 minutes.
    Expired,
}

#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct SyncStatus {
    pub place: Option<Place>,
    /// The place, said: `WebDAV: cloud.example.com`.
    pub said: Option<String>,
    pub syncing: bool,
    /// Seconds since the epoch of the last sync done.
    pub last: Option<u64>,
    /// Changes the last sync brought from other devices.
    pub pulled: u32,
    pub error: Option<String>,
    pub pairing: Option<Pairing>,
    pub requests: Vec<JoinRequest>,
    /// The collections whose key the last sync replaced here, as somebody
    /// lost access: what they could read is in `key_checklists`.
    pub replaced: Vec<String>,
    /// Syncing through this service needs Plus, and the key that gave it
    /// ended: nothing syncs until one is back.
    pub needs_plus: Option<String>,
    /// How other devices' changes reach this one, said after the place:
    /// "changes arrive at once", "checked every minute"; None: it syncs
    /// nowhere.
    pub hearing: Option<String>,
}

/// What the worker said, kept for the app to read.
#[derive(Default)]
pub(crate) struct State {
    syncing: bool,
    last: Option<u64>,
    pulled: u32,
    error: Option<String>,
    pairing: Option<Pairing>,
    replaced: Vec<String>,
    /// Where this device asked to join, to sync at once it is in.
    asking_at: Option<SyncPlace>,
    requests: Vec<Request>,
    listener: Option<Arc<dyn SyncListener>>,
    hearing: Option<shellwing_core::sync::Hearing>,
}

pub(crate) struct Syncing {
    pub worker: SyncWorker,
    pub state: Arc<Mutex<State>>,
}

impl Syncing {
    /// The worker, started on the vault and the configuration; its events
    /// kept in `state` by a task on `rt`.
    pub fn start(
        vault: shellwing_core::secrets::VaultSlot,
        store: shellwing_config::Store,
        rt: &tokio::runtime::Handle,
    ) -> Syncing {
        let place = store.settings().ok().and_then(|s| s.sync.place());
        let (tx, rx) = async_channel::unbounded::<SyncEvent>();
        let worker = SyncWorker::start(vault, Some(store.clone()), tx);
        // Through a service, held until the key in the vault says the plan
        // (license::load).
        worker
            .pause(crate::license::LIMITS && place.as_ref().is_some_and(|p| p.service().is_some()));
        worker.set_place(place);
        let state: Arc<Mutex<State>> = Arc::default();
        let kept = state.clone();
        let (w, joined_store) = (worker.clone(), store);
        rt.spawn(async move {
            while let Ok(ev) = rx.recv().await {
                let listener = {
                    let mut s = lock(&kept);
                    match ev {
                        SyncEvent::Started => s.syncing = true,
                        SyncEvent::Hearing(h) => s.hearing = h,
                        SyncEvent::Done(r) => {
                            s.syncing = false;
                            s.error = None;
                            s.pulled = u32::try_from(r.pulled).unwrap_or(u32::MAX);
                            s.replaced = r
                                .collections
                                .iter()
                                .filter(|o| o.replaced.is_some())
                                .map(|o| o.collection.name.clone())
                                .collect();
                            s.last = SystemTime::now()
                                .duration_since(SystemTime::UNIX_EPOCH)
                                .ok()
                                .map(|d| d.as_secs());
                        }
                        SyncEvent::Failed(e) => {
                            s.syncing = false;
                            s.error = Some(e);
                        }
                        // Started over from another device: stopped here.
                        SyncEvent::Replaced(place) => {
                            s.syncing = false;
                            s.last = None;
                            let _ = keep_place(&joined_store, None);
                            s.error = Some(replaced(&place));
                        }
                        SyncEvent::Asking(a) => {
                            let p = pairing(&a);
                            if p != Pairing::Waiting && !matches!(p, Pairing::Compare { .. }) {
                                // Over: in, or not. In, the place asked at is
                                // this device's now.
                                let at = s.asking_at.take();
                                if let (Pairing::Joined, Some(place)) = (&p, at) {
                                    if let Err(e) = keep_place(&joined_store, Some(&place)) {
                                        s.error = Some(e);
                                    }
                                    w.set_place(Some(place));
                                    w.now();
                                }
                            }
                            s.pairing = Some(p);
                        }
                        SyncEvent::Requests(r) => s.requests = r,
                        SyncEvent::PairingFailed(e) => s.error = Some(e),
                        SyncEvent::PassphraseJoins(_) => {}
                    }
                    s.listener.clone()
                };
                if let Some(l) = listener {
                    l.changed();
                }
            }
        });
        Syncing { worker, state }
    }
}

fn pairing(a: &AskState) -> Pairing {
    match a {
        AskState::Waiting => Pairing::Waiting,
        AskState::Compare { device, code } => Pairing::Compare {
            device: device.clone(),
            code: code.clone(),
        },
        AskState::Joined => Pairing::Joined,
        AskState::Refused => Pairing::Refused,
        AskState::Expired => Pairing::Expired,
    }
}

/// What the phone says once another device started over at `place`.
fn replaced(place: &SyncPlace) -> String {
    tr!(
        "Another device started over at {place}: this phone stopped syncing there. Connect again to join the vault there.",
        place = worker::describe(place)
    )
}

/// `[sync]` in config.toml: where this device syncs.
fn keep_place(store: &shellwing_config::Store, place: Option<&SyncPlace>) -> Result<(), String> {
    let text = place.map(|p| match p {
        SyncPlace::Folder(f) => SyncPlaceText::Folder(f.to_string_lossy().into_owned()),
        SyncPlace::Server(s) => SyncPlaceText::Server(s.clone()),
        SyncPlace::WebDav(w) => SyncPlaceText::WebDav(w.clone()),
        SyncPlace::S3(s) => SyncPlaceText::S3(s.clone()),
        SyncPlace::Git(g) => SyncPlaceText::Git(g.clone()),
        SyncPlace::GoogleDrive(g) => SyncPlaceText::GoogleDrive(g.clone()),
        SyncPlace::ICloud(c) => SyncPlaceText::ICloud(c.clone()),
        SyncPlace::OneDrive(o) => SyncPlaceText::OneDrive(o.clone()),
        SyncPlace::Dropbox(d) => SyncPlaceText::Dropbox(d.clone()),
    });
    store
        .set_sync_place(text.as_ref())
        .map_err(|e| e.to_string())
}

fn lock<T>(m: &Mutex<T>) -> std::sync::MutexGuard<'_, T> {
    m.lock().unwrap_or_else(|e| e.into_inner())
}

#[uniffi::export]
impl Shellwing {
    pub fn set_sync_listener(&self, listener: Arc<dyn SyncListener>) {
        lock(&self.sync.state).listener = Some(listener);
    }

    pub fn sync_status(&self) -> SyncStatus {
        self.load_license();
        let place = self.sync.worker.place();
        let needs_plus = self.sync_held_for(place.as_ref());
        let s = lock(&self.sync.state);
        SyncStatus {
            said: place.as_ref().map(worker::describe),
            place: place.as_ref().and_then(Place::of),
            syncing: s.syncing,
            last: s.last,
            pulled: s.pulled,
            error: s.error.clone(),
            pairing: s.pairing.clone(),
            requests: s
                .requests
                .iter()
                .map(|r| JoinRequest {
                    id: r.id.clone(),
                    device: r.device.clone(),
                    code: r.code.clone(),
                })
                .collect(),
            replaced: s.replaced.clone(),
            needs_plus,
            hearing: s.hearing.as_ref().map(|h| h.said(SystemTime::now())),
        }
    }

    /// Connects to `place` (`secret`: its password or secret key, kept as
    /// this device's own in the vault). Blocks on the network: off the main
    /// thread.
    pub fn connect_sync(
        &self,
        place: Place,
        secret: Option<String>,
    ) -> Result<Connected, MobileError> {
        let vault = self.open_vault()?;
        if let Some(service) = place.config().service()
            && self.sync_needs_plus(&place.config())
        {
            return Err(MobileError::Failed(tr!(
                "Sync through {service} needs Plus",
                service = service
            )));
        }
        vault
            .set_device_secret(worker::PLACE_SECRET, secret.as_deref())
            .map_err(MobileError::of)?;
        // Whose account: another, signed in to later, is asked about first.
        let account = match &place {
            Place::GoogleDrive { account_id, .. } => Some((worker::GOOGLE_ACCOUNT, account_id)),
            Place::OneDrive { account_id, .. } => Some((worker::MICROSOFT_ACCOUNT, account_id)),
            Place::Dropbox { account_id, .. } => Some((worker::DROPBOX_ACCOUNT, account_id)),
            _ => None,
        };
        if let Some((name, id)) = account {
            vault
                .set_device_secret(name, Some(id))
                .map_err(MobileError::of)?;
        }
        let config = place.config();
        let backend = worker::open(&config, &vault).map_err(MobileError::of)?;
        let found =
            shellwing_vault::transact(backend.as_ref(), |b| match vault.folder_state(b)? {
                FolderState::Empty | FolderState::Ours => Ok(Connected::Started {
                    recovery_key: vault.start_sync(b)?.to_string(),
                }),
                FolderState::Other => Ok(Connected::Other {
                    passphrase: vault.passphrase_joins(b)?,
                }),
            })
            .map_err(MobileError::of)?;
        if matches!(found, Connected::Started { .. }) {
            self.sync_at(config)?;
        }
        Ok(found)
    }

    /// Starts again at `place`, where another device's vault is: what that
    /// vault keeps there is removed, for every device, and this one starts
    /// syncing there. Gives the recovery key. Blocks on the network: off the
    /// main thread.
    pub fn start_over(&self, place: Place) -> Result<String, MobileError> {
        let vault = self.open_vault()?;
        let config = place.config();
        let backend = worker::open(&config, &vault).map_err(MobileError::of)?;
        let key = shellwing_vault::transact(backend.as_ref(), |b| vault.start_over_at(b))
            .map_err(MobileError::of)?
            .to_string();
        self.sync_at(config)?;
        Ok(key)
    }

    /// Joins the vault at `place` with its recovery key (13 groups of 4).
    pub fn join_with_recovery_key(&self, place: Place, key: String) -> Result<(), MobileError> {
        let vault = self.open_vault()?;
        let config = place.config();
        let backend = worker::open(&config, &vault).map_err(MobileError::of)?;
        shellwing_vault::transact(backend.as_ref(), |b| vault.join(b, &key))
            .map_err(MobileError::of)?;
        self.sync_at(config)
    }

    /// Joins the vault at `place` with the passphrase another device set.
    pub fn join_with_passphrase(
        &self,
        place: Place,
        passphrase: String,
    ) -> Result<(), MobileError> {
        let vault = self.open_vault()?;
        let config = place.config();
        let backend = worker::open(&config, &vault).map_err(MobileError::of)?;
        shellwing_vault::transact(backend.as_ref(), |b| {
            vault.join_with_passphrase(b, &passphrase)
        })
        .map_err(MobileError::of)?;
        self.sync_at(config)
    }

    /// Asks the devices that sync at `place` to let this one in: they show a
    /// code, this one too (see [`SyncStatus::pairing`]).
    pub fn ask_to_join(&self, place: Place) {
        let config = place.config();
        {
            let mut s = lock(&self.sync.state);
            s.pairing = Some(Pairing::Waiting);
            s.asking_at = Some(config.clone());
        }
        self.sync.worker.ask_to_join(config);
    }

    pub fn cancel_join(&self) {
        {
            let mut s = lock(&self.sync.state);
            s.pairing = None;
            s.asking_at = None;
        }
        self.sync.worker.cancel_ask();
    }

    /// Lets in the device asking with `id`: it gets the vault's keys.
    pub fn approve(&self, id: String) {
        lock(&self.sync.state).requests.retain(|r| r.id != id);
        self.sync.worker.approve(id);
    }

    pub fn refuse(&self, id: String) {
        lock(&self.sync.state).requests.retain(|r| r.id != id);
        self.sync.worker.refuse(id);
    }

    pub fn sync_now(&self) {
        self.sync.worker.now();
    }

    /// The app came back to the front: a sync, unless one just ran. What
    /// other devices changed meanwhile shows at once, whether or not the
    /// place could tell (a push, where it has them).
    pub fn came_back(&self) {
        self.sync.worker.came_back();
    }

    /// The app went to the background: the place is synced every minute,
    /// no longer looked at in between.
    pub fn went_away(&self) {
        self.sync.worker.went_away();
    }

    /// Syncs now and waits for it, `seconds` at the longest (a push woke the
    /// app in the background, for a while). False when it took longer.
    pub fn sync_and_wait(&self, seconds: u32) -> bool {
        self.sync
            .worker
            .sync_and_wait(std::time::Duration::from_secs(u64::from(seconds)))
    }

    /// Where the core gets Google Drive's tokens: the phone's sign-in.
    pub fn set_google_tokens(&self, tokens: Arc<dyn GoogleTokens>) {
        shellwing_remote::gdrive::set_platform_tokens(Some(Arc::new(PlatformTokens {
            tokens,
            store: self.store.clone(),
        })));
    }

    /// The iCloud account signed in here, as the place names it
    /// ([`Place::ICloud`]); fails when there is none. Blocks on the network:
    /// off the main thread.
    pub fn icloud_account(&self) -> Result<String, MobileError> {
        let store = icloud::platform_store().ok_or_else(|| {
            MobileError::Failed(shellwing_i18n::tr!("iCloud is not available here."))
        })?;
        store.account().map_err(MobileError::of)
    }

    /// Whose Google account `access_token` is. Blocks on the network: off
    /// the main thread.
    pub fn google_account(&self, access_token: String) -> Result<GoogleAccount, MobileError> {
        let a = shellwing_remote::gdrive::account(&access_token).map_err(MobileError::of)?;
        Ok(GoogleAccount {
            email: a.email,
            id: a.id,
        })
    }

    /// The id of the Google account this vault last synced with here, if
    /// any: another one is asked about first, as the devices meet in one
    /// account's Drive.
    pub fn google_account_before(&self) -> Option<String> {
        let vault = self.vault.get()?;
        vault
            .device_secret(worker::GOOGLE_ACCOUNT)
            .ok()
            .flatten()
            .map(|s| s.to_string())
    }

    /// The id of the Microsoft account this vault last synced with here, if
    /// any: another one is asked about first, as for Google.
    pub fn microsoft_account_before(&self) -> Option<String> {
        let vault = self.vault.get()?;
        vault
            .device_secret(worker::MICROSOFT_ACCOUNT)
            .ok()
            .flatten()
            .map(|s| s.to_string())
    }

    /// The id of the Dropbox account this vault last synced with here, if
    /// any: another one is asked about first, as for Google.
    pub fn dropbox_account_before(&self) -> Option<String> {
        let vault = self.vault.get()?;
        vault
            .device_secret(worker::DROPBOX_ACCOUNT)
            .ok()
            .flatten()
            .map(|s| s.to_string())
    }

    /// Signed in to iCloud again, through the web, Apple having ended the
    /// sign-in: the place's secret replaced, then a sync, which opens it
    /// anew with it.
    pub fn signed_in_again(&self, secret: String) -> Result<(), MobileError> {
        let vault = self.open_vault()?;
        vault
            .set_device_secret(worker::PLACE_SECRET, Some(&secret))
            .map_err(MobileError::of)?;
        self.sync.worker.now();
        Ok(())
    }

    /// Stops syncing here: the place forgotten, its secret too. The vault
    /// stays, and so do the copies elsewhere.
    pub fn stop_sync(&self) -> Result<(), MobileError> {
        let place = self.sync.worker.place();
        keep_place(&self.store, None).map_err(MobileError::Failed)?;
        self.sync.worker.set_place(None);
        if let Some(v) = self.vault.get() {
            // Google is told (iOS: the refresh token kept here; Android
            // keeps none, and takes the access back itself), and so are
            // Dropbox (its refresh token is kept here on every phone) and a
            // server: what this phone signed in with stops working. Off this
            // thread, which may be the main one; unreachable, syncing stops
            // all the same.
            if let Some(
                place @ (SyncPlace::GoogleDrive(_) | SyncPlace::Dropbox(_) | SyncPlace::Server(_)),
            ) = place
                && let Ok(Some(token)) = v.device_secret(worker::PLACE_SECRET)
                && !token.is_empty()
            {
                let token = token.to_string();
                std::thread::spawn(move || {
                    let _ = match place {
                        SyncPlace::Server(server) => {
                            shellwing_remote::server::sign_out(&server.url, &token)
                        }
                        SyncPlace::Dropbox(_) => shellwing_remote::dropbox::revoke(&token),
                        _ => shellwing_remote::gdrive::revoke(&token),
                    };
                });
            }
            let _ = v.set_device_secret(worker::PLACE_SECRET, None);
        }
        let mut s = lock(&self.sync.state);
        s.error = None;
        s.last = None;
        s.pairing = None;
        Ok(())
    }
}

impl Shellwing {
    /// Syncs at `place` from now on.
    fn sync_at(&self, place: SyncPlace) -> Result<(), MobileError> {
        keep_place(&self.store, Some(&place)).map_err(MobileError::Failed)?;
        let hold = self.sync_needs_plus(&place);
        self.sync.worker.pause(hold);
        self.sync.worker.set_place(Some(place));
        self.sync.worker.now();
        Ok(())
    }
}
