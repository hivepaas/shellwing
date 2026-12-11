//! What the phone apps call: the hosts in `hosts.toml`, and sessions to them,
//! each with a terminal whose frames the app draws. The app holds one
//! [`Shellwing`] for its life; connecting and the terminals run on its own
//! threads, never the app's main one.
//!
//! The Swift side is generated from this crate by UniFFI
//! (`scripts/build_ios.sh`); names here are what Swift sees, in its case.

uniffi::setup_scaffolding!();

#[cfg(target_os = "android")]
mod android;
mod config_files;
mod files;
mod i18n;
mod icons;
mod keep_shell;
mod library;
mod license;
mod markdown;
mod md_edit;
mod session;
mod settings;
mod sync;
mod vault;

use shellwing_i18n::tr;
use std::sync::Arc;

use shellwing_config::{Auth, AuthMethod, Host, Hosts, Store};
use shellwing_core::secrets::VaultSlot;
use shellwing_core::session::{Opens, Session};

pub use config_files::{ConfigFileRow, Found, Looked, PlaceHow, PlacedRow};
pub use files::FileEntry;
pub use i18n::LanguageRow;
pub use library::{
    EnvRow, EnvShown, FileUnder, LibraryItem, LibraryPick, NoteRow, SnippetEdit, SnippetRow,
};
pub use markdown::{MdAlert, MdAlign, MdBlock, MdCell, MdKind, MdRow, MdSpan};
pub use md_edit::{MdEdit, MdImageLine, MdLines, MdRole, MdRun, MdTable, MdWrap};
pub use session::{
    FrameData, HeldBack, Key, LoadedEnvRow, MobileSession, Retrying, RowData, RunData,
    SessionListener, SessionStatus,
};
pub use settings::{HostKeyWay, KnownHostRow, OnDisconnectWay, SettingsRow, ThemeRow};
pub use sync::{Connected, JoinRequest, Pairing, Place, SyncListener, SyncStatus};
pub use vault::{KeyRow, PlatformKeys, SavedSecret, VaultLock, VaultState};

#[derive(Debug, thiserror::Error, uniffi::Error)]
pub enum MobileError {
    #[error("{0}")]
    Failed(String),
}

impl MobileError {
    fn of(e: impl std::fmt::Display) -> Self {
        MobileError::Failed(e.to_string())
    }
}

/// Runs `work` on the app's runtime and waits for it there. What Swift
/// awaits is polled by Swift's own executor, outside any Tokio runtime, and
/// SSH needs one (its channels, SFTP, their timers): every `async fn` Swift
/// calls goes through here.
pub(crate) async fn on_runtime<T: Send + 'static>(
    rt: &tokio::runtime::Handle,
    work: impl std::future::Future<Output = Result<T, MobileError>> + Send + 'static,
) -> Result<T, MobileError> {
    rt.spawn(work).await.unwrap_or_else(|e| {
        let why = match e.try_into_panic() {
            Ok(p) => p
                .downcast_ref::<&str>()
                .map(|s| s.to_string())
                .or_else(|| p.downcast_ref::<String>().cloned())
                .unwrap_or_default(),
            Err(_) => String::new(),
        };
        Err(MobileError::Failed(format!("stopped: {why}")))
    })
}

/// A host as the list shows it.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct HostRow {
    pub id: String,
    pub name: String,
    /// `user@address:port`, the parts it sets.
    pub detail: String,
    /// The host's color, else its group's, as `0xrrggbb`.
    pub color: Option<u32>,
    /// What opens it: its alias, else its name.
    pub spec: String,
    pub tags: Vec<String>,
    pub favorite: bool,
    /// Its tile's icon (`host_icons`): the one it names, else the system
    /// it was seen running; None: its initials.
    pub icon: Option<String>,
}

/// A group of hosts, in the file's order; `name` None: the hosts in no group.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct HostSection {
    pub name: Option<String>,
    pub color: Option<u32>,
    pub hosts: Vec<HostRow>,
    /// The favorites, first: they are in their groups too.
    pub favorites: bool,
}

/// A collection of an organization, as the host list shows it: its hosts
/// open by their ids, and are not edited here.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct CollectionSection {
    pub id: String,
    pub name: String,
    /// The organization it belongs to; its name once the server gave it.
    pub org_id: String,
    pub org: Option<String>,
    /// `connect`, `edit` or `manage`.
    pub permission: String,
    /// The permission as people read it: `Manage`.
    pub permission_name: String,
    /// Who sees it, and what this person may do with it: two lines.
    pub who_sees: String,
    /// Connect only: the hosts are not the person's to change.
    pub read_only: bool,
    /// Its key is not held here yet: somebody who manages it gives it.
    pub waiting: bool,
    pub hosts: Vec<HostRow>,
}

/// A collection's grant: to a person (`user_id`) or a group (`group_id`),
/// with `connect`, `edit` or `manage`.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct AccessGrant {
    /// Empty for a group's.
    pub user_id: String,
    /// Empty for a person's.
    pub group_id: String,
    /// The person's full name and username, or the group's name.
    pub name: String,
    pub permission: String,
}

/// Somebody of the organization a collection can be granted to.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct GrantablePerson {
    pub user_id: String,
    pub name: String,
    /// Owners have Manage on every collection already.
    pub owner: bool,
    /// Suspended: they have it once active again.
    pub suspended: bool,
}

/// A group of the organization a collection can be granted to.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct GrantableGroup {
    pub group_id: String,
    pub name: String,
}

/// Who has access to a collection, and whom it can be granted to.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct CollectionAccess {
    pub grants: Vec<AccessGrant>,
    pub people: Vec<GrantablePerson>,
    pub groups: Vec<GrantableGroup>,
}

/// Somebody granted a collection who waits for its key, as its managers see
/// them before giving it.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct WaitingMember {
    pub user_id: String,
    /// Their full name and username, or the username.
    pub name: String,
    /// Six groups of five digits, to compare with their Profile page; None
    /// until their app published an identity, and nobody can give it before.
    pub fingerprint: Option<String>,
    /// False while suspended in the organization: given it once back.
    pub served: bool,
}

/// What somebody who lost access to a collection could read: its secrets
/// when this device replaced its key, to change, until marked done.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct KeyChecklist {
    pub collection: String,
    pub name: String,
    pub version: u32,
    pub secrets: Vec<String>,
}

/// A group as its editor has it.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct GroupEdit {
    /// None: not in hosts.toml yet (new, or only named by its hosts).
    pub id: Option<String>,
    pub name: String,
    pub color: Option<String>,
    /// The theme of its hosts, unless a host has its own.
    pub theme: Option<String>,
}

/// A host as its editor has it, as on the desktop; what the phone does not
/// edit (the session log) stays as `hosts.toml` has it.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct HostEdit {
    /// None: a new host.
    pub id: Option<String>,
    pub name: String,
    /// A short name to open it by.
    pub alias: Option<String>,
    pub address: String,
    pub port: Option<u16>,
    pub user: Option<String>,
    pub group: Option<String>,
    pub tags: Vec<String>,
    /// Hosts to go through first, outermost first.
    pub jump: Vec<String>,
    /// Ports forwarded while connected: `-L 8080:localhost:80`, `-R …`, `-D 1080`.
    pub forward: Vec<String>,
    pub auth: AuthWay,
    /// With `auth` Key: `vault:<id>` for a key in the vault, else a key file.
    pub key: Option<String>,
    /// The terminal's theme on this host, by id; None: the app's.
    pub theme: Option<String>,
    /// A name of [`host_colors`] or `#rrggbb`.
    pub color: Option<String>,
    pub favorite: bool,
    /// Not synced to other devices.
    pub local_only: bool,
    pub forward_agent: bool,
    /// Seconds between keepalives (0: none); None: the app's setting.
    pub keepalive: Option<u64>,
    /// None: the app's setting.
    pub host_key: Option<HostKeyWay>,
    /// Typed into the shell once it is ready, after every connect.
    pub run: Option<String>,
    /// Its tile's icon, by id (`host_icons`); None: the system it is seen
    /// running.
    pub icon: Option<String>,
}

/// How a host is signed in to.
#[derive(Clone, Copy, Debug, PartialEq, Eq, uniffi::Enum)]
pub enum AuthWay {
    /// As ssh does: keys in the vault, then a password.
    Auto,
    Key,
    Password,
    /// The ssh-agent's keys (on a desktop: none on a phone).
    Agent,
}

/// A color a host can be marked with.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct HostColor {
    pub name: String,
    pub rgb: u32,
}

/// The colors a host or a group can be marked with, by name.
#[uniffi::export]
pub fn host_colors() -> Vec<HostColor> {
    shellwing_config::HOST_COLORS
        .iter()
        .map(|(n, v)| HostColor {
            name: n.to_string(),
            rgb: *v,
        })
        .collect()
}

/// Why a port forward cannot be, if it cannot: `-L 8080:localhost:80`.
#[uniffi::export]
pub fn forward_problem(spec: String) -> Option<String> {
    spec.trim()
        .parse::<shellwing_ssh::Forward>()
        .err()
        .map(|e| e.to_string())
}

#[derive(uniffi::Object)]
pub struct Shellwing {
    store: Store,
    rt: tokio::runtime::Runtime,
    /// Saved passwords and SSH keys: `vault.db` beside hosts.toml, its key
    /// in the platform's keychain.
    vault: VaultSlot,
    sync: sync::Syncing,
    /// The license key this phone holds (license.rs).
    license: license::Licensing,
}

#[uniffi::export]
impl Shellwing {
    /// Keeps the configuration in `config_dir` (the app's own folder),
    /// making it if need be; the vault's key in `keys`.
    #[uniffi::constructor]
    pub fn new(config_dir: String, keys: Arc<dyn PlatformKeys>) -> Result<Arc<Self>, MobileError> {
        std::fs::create_dir_all(&config_dir).map_err(MobileError::of)?;
        let rt = tokio::runtime::Builder::new_multi_thread()
            .enable_all()
            .thread_name("shellwing-net")
            .build()
            .map_err(MobileError::of)?;
        let vault = VaultSlot::open_with(
            std::path::Path::new(&config_dir).join("vault.db"),
            vault::Keys(keys),
        );
        let store = Store::new(config_dir);
        // The app's own choice, else the phone's language.
        let settings = store.settings().unwrap_or_default();
        shellwing_i18n::set_language(settings.general.language.as_deref());
        // Hosts written by hand have no id yet; editing one finds it by it.
        store.assign_host_ids().map_err(MobileError::of)?;
        let sync = sync::Syncing::start(vault.clone(), store.clone(), rt.handle());
        // The key, read once the vault opens: until then, sync through a
        // service is held (Syncing::start).
        let held = license::Licensing::default();
        let (v, h, w) = (vault.clone(), held.clone(), sync.worker.clone());
        rt.spawn_blocking(move || {
            if v.get().is_some() {
                license::load(&v, &h, &w);
            }
        });
        Ok(Arc::new(Shellwing {
            store,
            rt,
            vault,
            sync,
            license: held,
        }))
    }

    /// The hosts by group, as the desktop's list shows them: each group in
    /// the file's order, then the hosts in none.
    pub fn sections(&self) -> Result<Vec<HostSection>, MobileError> {
        Ok(sections(&self.hosts()?, &self.store.systems()))
    }

    /// The organizations' collections the vault holds, after hosts.toml's
    /// sections: each with its hosts once its key is here.
    pub fn collections(&self) -> Vec<CollectionSection> {
        collection_sections(
            &self.collections_held(),
            &self.store.orgs(),
            &self.store.systems(),
        )
    }

    /// Asks the server for the organizations' names, for the collections'
    /// headings; kept for next time. Whether they changed. On the network.
    pub async fn refresh_orgs(self: Arc<Self>) -> Result<bool, MobileError> {
        let rt = self.rt.handle().clone();
        on_runtime(&rt, async move {
            tokio::task::spawn_blocking(move || {
                let (server, _) = self.server()?;
                let orgs = server.orgs().map_err(MobileError::of)?;
                let orgs = orgs.into_iter().map(|o| (o.id, o.name)).collect();
                let changed = self.store.orgs() != orgs;
                self.store.keep_orgs(&orgs).map_err(MobileError::of)?;
                Ok(changed)
            })
            .await
            .map_err(MobileError::of)?
        })
        .await
    }

    /// Who waits for `collection`'s key, for somebody who manages it and
    /// holds it. On the network.
    pub async fn waiting_for_key(
        self: Arc<Self>,
        collection: String,
    ) -> Result<Vec<WaitingMember>, MobileError> {
        let rt = self.rt.handle().clone();
        on_runtime(&rt, async move {
            tokio::task::spawn_blocking(move || {
                let (server, _, info) = self.collections_server(&collection)?;
                use shellwing_vault::Collections as _;
                let members = server.collection_members(&info).map_err(MobileError::of)?;
                Ok(waiting(members))
            })
            .await
            .map_err(MobileError::of)?
        })
        .await
    }

    /// `collection`'s grants and whom it can be granted to, for somebody
    /// who manages it. On the network.
    pub async fn collection_access(
        self: Arc<Self>,
        collection: String,
    ) -> Result<CollectionAccess, MobileError> {
        let rt = self.rt.handle().clone();
        on_runtime(&rt, async move {
            tokio::task::spawn_blocking(move || {
                let (server, _, info) = self.collections_server(&collection)?;
                let grants = server.collection_grants(&info).map_err(MobileError::of)?;
                let grantable = server.grantable(&info).map_err(MobileError::of)?;
                Ok(access(grants, grantable))
            })
            .await
            .map_err(MobileError::of)?
        })
        .await
    }

    /// Makes `grants` the collection's, and no others. Somebody whose grant
    /// went may have lost access: this phone syncs at once, which replaces
    /// the key if it holds it. On the network.
    pub async fn set_access(
        self: Arc<Self>,
        collection: String,
        grants: Vec<AccessGrant>,
    ) -> Result<(), MobileError> {
        let rt = self.rt.handle().clone();
        on_runtime(&rt, async move {
            tokio::task::spawn_blocking(move || {
                let (server, _, info) = self.collections_server(&collection)?;
                let before = server.collection_grants(&info).map_err(MobileError::of)?;
                let wanted: Vec<shellwing_remote::server::Grant> = grants
                    .into_iter()
                    .map(|g| shellwing_remote::server::Grant {
                        user_id: g.user_id,
                        group_id: g.group_id,
                        permission: g.permission,
                        ..Default::default()
                    })
                    .collect();
                server.set_grants(&info, &wanted).map_err(MobileError::of)?;
                if removed_any(&before, &wanted) {
                    self.sync.worker.now();
                }
                Ok(())
            })
            .await
            .map_err(MobileError::of)?
        })
        .await
    }

    /// Gives `collection`'s key to `user_id`, whose fingerprint the person
    /// compared: their identity as the server lists it now. On the network.
    pub async fn give_key(
        self: Arc<Self>,
        collection: String,
        user_id: String,
    ) -> Result<(), MobileError> {
        let rt = self.rt.handle().clone();
        on_runtime(&rt, async move {
            tokio::task::spawn_blocking(move || {
                let (server, vault, info) = self.collections_server(&collection)?;
                use shellwing_vault::Collections as _;
                let member = server
                    .collection_members(&info)
                    .map_err(MobileError::of)?
                    .into_iter()
                    .find(|m| m.user_id == user_id && !m.has_key && m.served)
                    .ok_or_else(|| {
                        MobileError::of(tr!("They do not wait for its key any more."))
                    })?;
                vault
                    .give_collection_key(&server, &info, &[member])
                    .map_err(MobileError::of)
            })
            .await
            .map_err(MobileError::of)?
        })
        .await
    }

    /// The secrets to change in the collections whose key this device
    /// replaced.
    pub fn key_checklists(&self) -> Vec<KeyChecklist> {
        self.vault
            .ready()
            .and_then(|v| v.key_checklists().ok())
            .unwrap_or_default()
            .into_iter()
            .map(|l| KeyChecklist {
                collection: l.collection,
                name: l.name,
                version: l.version,
                secrets: l.secrets,
            })
            .collect()
    }

    /// The secrets of `collection` are changed: its checklist goes.
    pub fn finish_key_checklist(&self, collection: String) -> Result<(), MobileError> {
        let vault = self
            .vault
            .ready()
            .ok_or_else(|| MobileError::of(tr!("The vault is locked.")))?;
        vault
            .finish_key_checklist(&collection)
            .map_err(MobileError::of)
    }

    /// The host with `id`, to edit.
    pub fn host(&self, id: String) -> Option<HostEdit> {
        let hosts = self.hosts().ok()?;
        let h = hosts.hosts.iter().find(|h| h.id.as_deref() == Some(&id))?;
        Some(edit_of(h))
    }

    /// The host `id` of `collection`, to edit if the person may.
    pub fn collection_host(&self, collection: String, id: String) -> Option<HostEdit> {
        let c = self
            .collections_held()
            .into_iter()
            .find(|c| c.id == collection)?;
        c.hosts
            .iter()
            .find(|h| h.id.as_deref() == Some(&id))
            .map(edit_of)
    }

    /// Saves `edit` in `collection`, where it syncs to the others with
    /// access; gives its id. Its name is checked against the collection's
    /// hosts, as hosts.toml's are against hosts.toml's.
    pub fn save_collection_host(
        &self,
        collection: String,
        edit: HostEdit,
    ) -> Result<String, MobileError> {
        let (vault, c) = self.writable(&collection)?;
        let theirs = Hosts {
            hosts: c.hosts.clone(),
            ..Default::default()
        };
        let host = checked(edit, &theirs).map_err(MobileError::Failed)?;
        shellwing_core::collections::save_host(&vault, &c, host).map_err(MobileError::Failed)
    }

    /// Moves the host `edit` is of from `from` to `to` (each a collection's
    /// id, or none for hosts.toml), saved as `edit` has it: saved where it
    /// goes, then deleted where it was. Its saved password stays the
    /// person's own. Gives what the host list opens it by.
    pub fn move_host(
        &self,
        from: Option<String>,
        to: Option<String>,
        edit: HostEdit,
    ) -> Result<String, MobileError> {
        use shellwing_core::collections::{Place, move_host};
        let id = edit
            .id
            .clone()
            .ok_or_else(|| MobileError::of(tr!("This host cannot be found in hosts.toml.")))?;
        let vault = self.vault.ready();
        let held = |c: &Option<String>| match c {
            Some(c) => self.writable(c).map(|(_, c)| Some(c)),
            None => Ok(None),
        };
        let (here, there) = (held(&from)?, held(&to)?);
        // Checked as an edit where it is now: what the editor does not show
        // comes from there.
        let source = match &here {
            Some(c) => Hosts {
                hosts: c.hosts.clone(),
                ..Default::default()
            },
            None => self.hosts()?,
        };
        let host = checked(edit, &source).map_err(MobileError::Failed)?;
        move_host(
            &self.store,
            vault.as_deref(),
            Place::of(here.as_ref()),
            Place::of(there.as_ref()),
            &id,
            host,
        )
        .map_err(MobileError::Failed)
    }

    /// Deletes the host `id` of `collection`, for everybody with access.
    pub fn delete_collection_host(
        &self,
        collection: String,
        id: String,
    ) -> Result<(), MobileError> {
        let (vault, c) = self.writable(&collection)?;
        shellwing_core::collections::delete_host(&vault, &c, &id).map_err(MobileError::Failed)
    }
}

/// A host as its editor has it.
fn edit_of(h: &Host) -> HostEdit {
    HostEdit {
        id: h.id.clone(),
        name: h.name.clone(),
        alias: h.alias.clone(),
        address: h.address.clone(),
        port: h.port,
        user: h.user.clone(),
        group: h.group.clone(),
        tags: h.tags.clone(),
        jump: h.jump.clone(),
        forward: h.forward.clone(),
        auth: match h.auth.method {
            AuthMethod::Auto => AuthWay::Auto,
            AuthMethod::Key => AuthWay::Key,
            AuthMethod::Password => AuthWay::Password,
            AuthMethod::Agent => AuthWay::Agent,
        },
        key: h.auth.key.clone(),
        theme: h.theme.clone(),
        color: h.color.clone(),
        favorite: h.favorite,
        local_only: h.local_only,
        forward_agent: h.forward_agent,
        keepalive: h.keepalive,
        host_key: h.host_key.map(Into::into),
        run: h.run.clone(),
        icon: h.icon.clone(),
    }
}

#[uniffi::export]
impl Shellwing {
    /// The hosts another can jump through: all but `except` (its name).
    pub fn jump_choices(&self, except: Option<String>) -> Vec<String> {
        self.hosts()
            .map(|h| h.hosts)
            .unwrap_or_default()
            .into_iter()
            .map(|h| h.name)
            .filter(|n| except.as_deref() != Some(n.as_str()))
            .collect()
    }

    /// The groups hosts can go in.
    pub fn groups(&self) -> Vec<String> {
        let Ok(hosts) = self.hosts() else {
            return vec![];
        };
        let mut names: Vec<String> = hosts.groups.iter().map(|g| g.name.clone()).collect();
        for h in &hosts.hosts {
            if let Some(g) = &h.group
                && !names.contains(g)
            {
                names.push(g.clone());
            }
        }
        names
    }

    /// Writes `edit` into `hosts.toml`, over the host with its id or as a new
    /// one; returns its id.
    pub fn save_host(&self, edit: HostEdit) -> Result<String, MobileError> {
        let hosts = self.hosts()?;
        let host = checked(edit, &hosts).map_err(MobileError::Failed)?;
        self.store.save_host(&host).map_err(MobileError::of)
    }

    /// The group named `name`, to edit.
    pub fn group(&self, name: String) -> GroupEdit {
        let hosts = self.hosts().unwrap_or_default();
        match hosts.groups.into_iter().find(|g| g.name == name) {
            Some(g) => GroupEdit {
                id: g.id,
                name: g.name,
                color: g.color,
                theme: g.theme,
            },
            None => GroupEdit {
                id: None,
                name,
                color: None,
                theme: None,
            },
        }
    }

    /// Saves a group; renamed (from `old_name`), its hosts move with it.
    pub fn save_group(
        &self,
        edit: GroupEdit,
        old_name: Option<String>,
    ) -> Result<String, MobileError> {
        let name = edit.name.trim().to_string();
        if name.is_empty() {
            return Err(MobileError::Failed(tr!("A name is needed.")));
        }
        let hosts = self.hosts()?;
        let mine = |g: &shellwing_config::Group| match &edit.id {
            Some(id) => g.id.as_ref() == Some(id),
            None => old_name.as_deref() == Some(g.name.as_str()),
        };
        if hosts.groups.iter().any(|g| !mine(g) && g.name == name) {
            return Err(MobileError::Failed(tr!("Another group has this name.")));
        }
        // The desktop sets it: a phone leaves it as it was.
        let org = hosts
            .groups
            .iter()
            .find(|g| mine(g))
            .and_then(|g| g.org.clone());
        let clean = |s: Option<String>| s.map(|s| s.trim().to_string()).filter(|s| !s.is_empty());
        let group = shellwing_config::Group {
            id: edit.id,
            name,
            color: clean(edit.color),
            org,
            theme: clean(edit.theme),
        };
        self.store
            .save_group(&group, old_name.as_deref())
            .map_err(MobileError::of)
    }

    /// Deletes the group named `name`; its hosts stay, in no group.
    pub fn delete_group(&self, name: String) -> Result<(), MobileError> {
        // One only named by its hosts has no id: they leave it all the same.
        let id = self.group(name.clone()).id.unwrap_or_default();
        self.store.delete_group(&id, &name).map_err(MobileError::of)
    }

    pub fn delete_host(&self, id: String) -> Result<(), MobileError> {
        self.store.delete_host(&id).map_err(MobileError::of)
    }

    /// Opens a session to `spec` (a host's name or alias, or `user@host:port`).
    /// `listener` hears when there is a new frame to draw or the status moved.
    pub fn open(
        &self,
        spec: String,
        listener: Arc<dyn SessionListener>,
    ) -> Result<Arc<MobileSession>, MobileError> {
        let mut settings = self.store.settings().unwrap_or_default();
        let (hosts, held) = self.hosts_to_connect(&spec, &self.collections_held());
        let mut target = shellwing_core::target::resolve(&spec, &hosts, None);
        // Session logs need Plus: neither `[log] always` nor a host's own
        // say logs one on Free.
        if !self.session_logs() {
            settings.log.always = false;
            if let Ok((_, Some(h))) = &mut target {
                h.log = None;
            }
        }
        let session = Session::start(
            &spec,
            Opens::Host(Box::new(target)),
            &settings,
            self.rt.handle(),
            None,
            self.vault.clone(),
        )
        .map_err(MobileError::of)?;
        let name = shellwing_ssh::config::split(&spec)
            .map(|(_, n, _)| n)
            .unwrap_or_default();
        // The host's own theme, else its group's.
        let theme = hosts.find(&name).and_then(|h| {
            h.theme
                .clone()
                .or_else(|| hosts.group_of(h).and_then(|g| g.theme.clone()))
        });
        session.term.set_colors(self.colors(theme.as_deref()));
        let session = MobileSession::new(session, listener, self.rt.handle(), self.store.clone());
        session.hold_back(held);
        Ok(session)
    }

    /// Allows what `session`'s collection hosts asked, which it connected
    /// without (`MobileSession::held_back`), and connects it again with
    /// them. On this phone only, until a host's settings change.
    pub fn allow_held_back(&self, session: Arc<MobileSession>) -> Result<(), MobileError> {
        self.allow_held_back_in(&session, &self.collections_held())
    }
}

impl Shellwing {
    /// The hosts to connect to `spec` with: hosts.toml's and the
    /// collections' (theirs by their ids). A collection's hosts on the way
    /// go without what they ask (ProxyCommand, forwards, the agent…) until
    /// the person allows it here: others wrote it. Gives those held back.
    fn hosts_to_connect(
        &self,
        spec: &str,
        collections: &[shellwing_core::collections::CollectionHosts],
    ) -> (Hosts, Vec<shellwing_core::collections::Unallowed>) {
        let hosts =
            shellwing_core::collections::merged(&self.hosts().unwrap_or_default(), collections);
        match shellwing_core::collections::unless_allowed(&hosts, spec, &self.store.allowed()) {
            Some((held, which)) => (held, which),
            None => (hosts, vec![]),
        }
    }

    fn allow_held_back_in(
        &self,
        session: &MobileSession,
        collections: &[shellwing_core::collections::CollectionHosts],
    ) -> Result<(), MobileError> {
        for (id, fingerprint) in session.take_held() {
            self.store
                .allow(&id, &fingerprint)
                .map_err(MobileError::of)?;
        }
        // What is still held back: changed since, say.
        let spec = session.spec();
        let (hosts, held) = self.hosts_to_connect(&spec, collections);
        let (resolved, entry) =
            shellwing_core::target::resolve(&spec, &hosts, None).map_err(MobileError::of)?;
        session.retarget(resolved, entry.and_then(|h| h.run));
        session.hold_back(held);
        Ok(())
    }

    /// hosts.toml's: what the editors change.
    fn hosts(&self) -> Result<Hosts, MobileError> {
        self.store.hosts().map_err(MobileError::of)
    }

    /// The shellwing server this phone syncs with, signed in, with the vault
    /// and what the vault knows of `collection`.
    fn collections_server(
        &self,
        collection: &str,
    ) -> Result<
        (
            shellwing_remote::server::Server,
            Arc<shellwing_vault::Vault>,
            shellwing_vault::CollectionInfo,
        ),
        MobileError,
    > {
        let (server, vault) = self.server()?;
        let info = vault
            .known_collections()
            .map_err(MobileError::of)?
            .into_iter()
            .find(|c| c.id == collection)
            .ok_or_else(|| {
                MobileError::of(tr!("This host's collection is no longer synced here."))
            })?;
        Ok((server, vault, info))
    }

    /// The shellwing server this phone syncs with, signed in, with the vault.
    fn server(
        &self,
    ) -> Result<
        (
            shellwing_remote::server::Server,
            Arc<shellwing_vault::Vault>,
        ),
        MobileError,
    > {
        let vault = self
            .vault
            .ready()
            .ok_or_else(|| MobileError::of(tr!("The vault is locked.")))?;
        let Some(shellwing_config::SyncPlace::Server(place)) = self.sync.worker.place() else {
            return Err(MobileError::of(tr!(
                "Collections need syncing with a shellwing server."
            )));
        };
        let token = vault
            .device_secret(shellwing_core::sync::PLACE_SECRET)
            .map_err(MobileError::of)?
            .ok_or_else(|| {
                MobileError::of(tr!("Collections need syncing with a shellwing server."))
            })?;
        let server =
            shellwing_remote::server::Server::open(&place.url, &token).map_err(MobileError::of)?;
        Ok((server, vault))
    }

    /// The vault and `collection`, if the person may change its hosts.
    fn writable(
        &self,
        collection: &str,
    ) -> Result<
        (
            Arc<shellwing_vault::Vault>,
            shellwing_core::collections::CollectionHosts,
        ),
        MobileError,
    > {
        let vault = self
            .vault
            .ready()
            .ok_or_else(|| MobileError::of(tr!("The vault is locked.")))?;
        let c = shellwing_core::collections::read(&vault)
            .into_iter()
            .find(|c| c.id == collection)
            .ok_or_else(|| {
                MobileError::of(tr!("This host's collection is no longer synced here."))
            })?;
        Ok((vault, c))
    }

    /// The collections of the vault, once it is open.
    fn collections_held(&self) -> Vec<shellwing_core::collections::CollectionHosts> {
        self.vault
            .ready()
            .map(|v| shellwing_core::collections::read(&v))
            .unwrap_or_default()
    }
}

/// What the server gave of a collection's access, for the phone.
fn access(
    grants: Vec<shellwing_remote::server::Grant>,
    grantable: shellwing_remote::server::Grantable,
) -> CollectionAccess {
    let person = |full: &str, username: &str| match full {
        "" => username.to_string(),
        full => format!("{full} ({username})"),
    };
    CollectionAccess {
        grants: grants
            .into_iter()
            .map(|g| AccessGrant {
                name: g.name(),
                user_id: g.user_id,
                group_id: g.group_id,
                permission: g.permission,
            })
            .collect(),
        people: grantable
            .people
            .into_iter()
            .map(|p| GrantablePerson {
                name: person(&p.full_name, &p.username),
                owner: p.role == "owner",
                suspended: p.suspended,
                user_id: p.user_id,
            })
            .collect(),
        groups: grantable
            .groups
            .into_iter()
            .map(|g| GrantableGroup {
                group_id: g.group_id,
                name: g.name,
            })
            .collect(),
    }
}

/// Whether a person or group of `before` is not in `after`: they may have
/// lost access, and the key needs replacing.
fn removed_any(
    before: &[shellwing_remote::server::Grant],
    after: &[shellwing_remote::server::Grant],
) -> bool {
    before
        .iter()
        .any(|b| !after.iter().any(|a| a.same_grantee(b)))
}

/// The people of a collection who wait for its key.
fn waiting(members: Vec<shellwing_vault::CollectionMember>) -> Vec<WaitingMember> {
    members
        .into_iter()
        .filter(|m| !m.has_key)
        .map(|m| WaitingMember {
            name: if m.full_name.is_empty() {
                m.username.clone()
            } else {
                format!("{} ({})", m.full_name, m.username)
            },
            fingerprint: m.identity.as_ref().map(|i| i.fingerprint()),
            served: m.served,
            user_id: m.user_id,
        })
        .collect()
}

/// A host's `user@address:port`, the parts it sets.
fn host_detail(h: &Host) -> String {
    let mut detail = h.address.clone();
    if let Some(u) = &h.user {
        detail = format!("{u}@{detail}");
    }
    if let Some(p) = h.port.filter(|p| *p != 22) {
        detail = format!("{detail}:{p}");
    }
    detail
}

/// A permission on a collection as people read it, and what it lets them do.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct PermissionWords {
    /// `Manage`.
    pub name: String,
    /// `Edits, grants access and gives the key`.
    pub detail: String,
}

/// `connect`, `edit` or `manage`, as people read it: the desktop's words.
#[uniffi::export]
pub fn permission_words(permission: String) -> PermissionWords {
    let (name, detail) = shellwing_core::collections::permission_words(&permission);
    PermissionWords { name, detail }
}

fn collection_sections(
    collections: &[shellwing_core::collections::CollectionHosts],
    orgs: &std::collections::BTreeMap<String, String>,
    systems: &Systems,
) -> Vec<CollectionSection> {
    collections
        .iter()
        .map(|c| CollectionSection {
            id: c.id.clone(),
            name: c.name.clone(),
            org_id: c.org_id.clone(),
            org: orgs.get(&c.org_id).cloned(),
            permission: c.permission.clone(),
            permission_name: shellwing_core::collections::permission_words(&c.permission).0,
            who_sees: shellwing_core::collections::who_sees(
                c,
                orgs.get(&c.org_id).map(String::as_str),
            ),
            read_only: !c.edits(),
            waiting: c.waiting,
            hosts: c
                .hosts
                .iter()
                .map(|h| {
                    let id = h.id.clone().unwrap_or_else(|| h.name.clone());
                    HostRow {
                        icon: icon_of(h, &id, systems),
                        spec: id.clone(),
                        id,
                        name: h.name.clone(),
                        detail: host_detail(h),
                        color: h.color_rgb(),
                        tags: h.tags.clone(),
                        favorite: false,
                    }
                })
                .collect(),
        })
        .collect()
}

/// `edit` as the host to write over the one with its id (or a new one), or
/// what is wrong with it, as the desktop's editor says.
fn checked(edit: HostEdit, hosts: &Hosts) -> Result<Host, String> {
    let clean = |s: Option<String>| s.map(|s| s.trim().to_string()).filter(|s| !s.is_empty());
    let spaced = |s: &str| s.chars().any(char::is_whitespace);
    let address = edit.address.trim().to_string();
    let name = match edit.name.trim() {
        "" => address.clone(),
        n => n.to_string(),
    };
    let old = edit
        .id
        .as_ref()
        .and_then(|id| hosts.hosts.iter().find(|h| h.id.as_ref() == Some(id)));
    let me = |h: &Host| edit.id.is_some() && h.id == edit.id;
    let taken = |n: &str| {
        hosts
            .hosts
            .iter()
            .any(|h| !me(h) && (h.name == n || h.alias.as_deref() == Some(n)))
    };
    if address.is_empty() {
        return Err(tr!("Address: an address is needed."));
    }
    if spaced(&address) {
        return Err(tr!("Address: no spaces."));
    }
    if taken(&name) {
        return Err(tr!("Name: another host has this name."));
    }
    let alias = clean(edit.alias);
    if let Some(a) = &alias {
        if spaced(a) {
            return Err(tr!("Alias: no spaces."));
        }
        if taken(a) {
            return Err(tr!("Alias: another host uses this."));
        }
    }
    if edit.port == Some(0) {
        return Err(tr!("Port: 1 to 65535."));
    }
    let user = clean(edit.user);
    if user.as_deref().is_some_and(spaced) {
        return Err(tr!("User: no spaces."));
    }
    let key = clean(edit.key);
    if edit.auth == AuthWay::Key && key.is_none() {
        return Err(tr!("Key: choose a key."));
    }
    if edit.keepalive.is_some_and(|k| k > 3600) {
        return Err(tr!("Keepalive: seconds, 0 to 3600 (0: none)."));
    }
    if edit.jump.contains(&name) {
        return Err(tr!("Jump: a host cannot jump through itself."));
    }
    for f in &edit.forward {
        if let Some(e) = forward_problem(f.clone()) {
            return Err(tr!("Forward {forward}: {e}", forward = f.as_str(), e = e));
        }
    }
    let mut host = old.cloned().unwrap_or_else(|| new_host(&address));
    host.id = edit.id;
    host.name = name;
    host.alias = alias;
    host.address = address;
    host.port = edit.port;
    host.user = user;
    host.group = clean(edit.group);
    host.tags = edit
        .tags
        .into_iter()
        .map(|t| t.trim().to_string())
        .filter(|t| !t.is_empty())
        .collect();
    host.jump = edit.jump;
    host.forward = edit
        .forward
        .into_iter()
        .map(|f| f.trim().to_string())
        .collect();
    host.auth = Auth {
        method: match edit.auth {
            AuthWay::Auto => AuthMethod::Auto,
            AuthWay::Key => AuthMethod::Key,
            AuthWay::Password => AuthMethod::Password,
            AuthWay::Agent => AuthMethod::Agent,
        },
        key: if edit.auth == AuthWay::Key { key } else { None },
    };
    host.theme = clean(edit.theme);
    host.color = clean(edit.color);
    host.favorite = edit.favorite;
    host.local_only = edit.local_only;
    host.forward_agent = edit.forward_agent;
    host.keepalive = edit.keepalive;
    host.host_key = edit.host_key.map(Into::into);
    host.run = clean(edit.run);
    host.icon = clean(edit.icon);
    Ok(host)
}

/// A host with nothing set but its address.
fn new_host(address: &str) -> Host {
    Host {
        id: None,
        name: address.to_string(),
        alias: None,
        address: address.to_string(),
        port: None,
        user: None,
        group: None,
        tags: vec![],
        jump: vec![],
        proxy_command: None,
        forward: vec![],
        auth: Auth::default(),
        org: None,
        theme: None,
        local_only: false,
        forward_agent: false,
        x11: None,
        keepalive: None,
        host_key: None,
        color: None,
        icon: None,
        favorite: false,
        run: None,
        log: None,
        collection: None,
    }
}

/// What each host was last seen running, by what opens it.
type Systems = std::collections::BTreeMap<String, shellwing_config::SystemSeen>;

/// A host's tile icon, as the desktop's host list has it: the one it
/// names, else the system it was seen running, opened by `spec`.
fn icon_of(h: &Host, spec: &str, systems: &Systems) -> Option<String> {
    let id = match &h.icon {
        Some(id) => Some(id.as_str()),
        None => systems.get(spec).and_then(|s| s.system.as_deref()),
    }?;
    shellwing_core::host_icons::find(id).map(|i| i.id.to_string())
}

fn sections(hosts: &Hosts, systems: &Systems) -> Vec<HostSection> {
    let row = |h: &Host| {
        let group_color = hosts.group_of(h).and_then(|g| g.color_rgb());
        let spec = h.alias.clone().unwrap_or_else(|| h.name.clone());
        HostRow {
            id: h.id.clone().unwrap_or_default(),
            name: h.name.clone(),
            detail: host_detail(h),
            color: h.color_rgb().or(group_color),
            icon: icon_of(h, &spec, systems),
            spec,
            tags: h.tags.clone(),
            favorite: h.favorite,
        }
    };
    let mut names: Vec<String> = hosts.groups.iter().map(|g| g.name.clone()).collect();
    for h in &hosts.hosts {
        if let Some(g) = &h.group
            && !names.contains(g)
        {
            names.push(g.clone());
        }
    }
    let mut out: Vec<HostSection> = names
        .into_iter()
        .map(|name| HostSection {
            color: hosts
                .groups
                .iter()
                .find(|g| g.name == name)
                .and_then(|g| g.color_rgb()),
            hosts: hosts
                .hosts
                .iter()
                .filter(|h| h.group.as_deref() == Some(name.as_str()))
                .map(row)
                .collect(),
            name: Some(name),
            favorites: false,
        })
        .collect();
    let favorites: Vec<HostRow> = hosts.hosts.iter().filter(|h| h.favorite).map(row).collect();
    if !favorites.is_empty() {
        out.insert(
            0,
            HostSection {
                name: Some("Favorites".into()),
                color: None,
                hosts: favorites,
                favorites: true,
            },
        );
    }
    let loose: Vec<HostRow> = hosts
        .hosts
        .iter()
        .filter(|h| h.group.is_none())
        .map(row)
        .collect();
    if !loose.is_empty() {
        out.push(HostSection {
            name: None,
            color: None,
            hosts: loose,
            favorites: false,
        });
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    /// A collection's hosts open by their ids, beside hosts.toml's of the
    /// same name; one with Connect only is read only, one without its key
    /// waits.
    #[test]
    fn collections_list_their_hosts_by_id() {
        use shellwing_core::collections::{CollectionHosts, merged};
        let (dir, app) = store_with(
            "[[host]]\nname = \"db\"\naddress = \"192.168.1.5\"\n\n\
             [[host]]\nname = \"theirs\"\naddress = \"10.0.0.9\"\nuser = \"deploy\"\n",
        );
        let own = app.hosts().expect("hosts");
        // Theirs, as the vault gives it: named db too, in a collection.
        let mut theirs = own.hosts[1].clone();
        theirs.id = Some("c01".into());
        theirs.name = "db".into();
        theirs.collection = Some("col1".into());
        let mut mine = own.clone();
        mine.hosts.truncate(1);
        let collections = vec![
            CollectionHosts {
                id: "col1".into(),
                name: "Production".into(),
                org_id: "org1".into(),
                permission: "connect".into(),
                waiting: false,
                hosts: vec![theirs],
            },
            CollectionHosts {
                id: "col2".into(),
                name: "Staging".into(),
                org_id: "org1".into(),
                permission: "edit".into(),
                waiting: true,
                hosts: vec![],
            },
        ];
        let orgs = [("org1".to_string(), "Acme".to_string())].into();
        let sections = collection_sections(&collections, &orgs, &Systems::new());
        assert_eq!(sections[0].org.as_deref(), Some("Acme"));
        assert_eq!(sections[0].permission_name, "Connect");
        assert!(
            sections[0].who_sees.starts_with("Shared in Acme"),
            "{}",
            sections[0].who_sees
        );
        assert_eq!(sections.len(), 2);
        assert!(sections[0].read_only);
        assert!(!sections[0].waiting);
        assert_eq!(sections[0].hosts[0].spec, "c01");
        assert_eq!(sections[0].hosts[0].detail, "deploy@10.0.0.9");
        assert!(!sections[1].read_only);
        assert!(sections[1].waiting);

        let all = merged(&mine, &collections);
        assert_eq!(
            all.find("db").map(|h| h.address.as_str()),
            Some("192.168.1.5")
        );
        assert_eq!(
            all.find("c01").map(|h| h.address.as_str()),
            Some("10.0.0.9")
        );
        let _ = std::fs::remove_dir_all(&dir);
    }

    /// A grant taken away means a new key; a permission changed does not.
    #[test]
    fn a_grant_taken_away_is_noticed() {
        use shellwing_remote::server::Grant;
        let grant = |user: &str, group: &str, permission: &str| Grant {
            user_id: user.into(),
            group_id: group.into(),
            permission: permission.into(),
            ..Default::default()
        };
        let before = [grant("ed", "", "edit"), grant("", "ops", "connect")];
        assert!(!removed_any(
            &before,
            &[grant("ed", "", "connect"), grant("", "ops", "edit")]
        ));
        assert!(!removed_any(
            &before,
            &[
                grant("ed", "", "edit"),
                grant("", "ops", "connect"),
                grant("vic", "", "connect")
            ]
        ));
        assert!(removed_any(&before, &[grant("", "ops", "connect")]));
        assert!(removed_any(
            &before,
            &[grant("ed", "", "edit"), grant("ops", "", "connect")]
        ));
    }

    /// Only who lacks the key waits; somebody without an identity has no
    /// fingerprint yet, and a suspended person is not served.
    #[test]
    fn who_waits_for_a_key() {
        let member = |id: &str, full: &str, has_key: bool, served: bool, identity: bool| {
            shellwing_vault::CollectionMember {
                user_id: id.into(),
                username: id.into(),
                full_name: full.into(),
                role: "member".into(),
                permission: "edit".into(),
                served,
                has_key,
                identity: identity.then(|| {
                    shellwing_vault::Vault::open(
                        &std::env::temp_dir().join(format!(
                            "shellwing-mobile-waits-{}-{id}.db",
                            std::process::id()
                        )),
                        &shellwing_vault::MemoryKeys::default(),
                    )
                    .expect("vault")
                    .ensure_identity()
                    .expect("identity")
                    .public()
                }),
            }
        };
        let got = waiting(vec![
            member("olga", "Olga", true, true, true),
            member("ed", "Ed Edwards", false, true, true),
            member("new", "", false, true, false),
            member("pat", "", false, false, true),
        ]);
        let ids: Vec<&str> = got.iter().map(|m| m.user_id.as_str()).collect();
        assert_eq!(ids, ["ed", "new", "pat"]);
        assert_eq!(got[0].name, "Ed Edwards (ed)");
        assert_eq!(got[0].fingerprint.as_ref().map(|f| f.len()), Some(35));
        assert_eq!(got[1].fingerprint, None);
        assert!(!got[2].served);
        for id in ["olga", "ed", "pat"] {
            let _ = std::fs::remove_file(std::env::temp_dir().join(format!(
                "shellwing-mobile-waits-{}-{id}.db",
                std::process::id()
            )));
        }
    }

    const PLUS: &str = include_str!("../../core/testdata/license/plus-2099.key");
    const OTHER_PRODUCT: &str = include_str!("../../core/testdata/license/other-product.key");

    /// Takes Plus: [`PLUS`], signed with the portal's development keys, in
    /// a debug build. A release trusts no development key (CI tests one):
    /// there the key is refused, and one like it is kept as if it were taken.
    fn take_plus(app: &Shellwing) {
        assert!(app.vault.get().is_some(), "the vault opens");
        if cfg!(debug_assertions) {
            let said = app.activate_license(PLUS.into()).expect("taken");
            assert!(said.contains("Plus"), "{said}");
            return;
        }
        assert!(
            app.activate_license(PLUS.into()).is_err(),
            "a release took a development key"
        );
        let at = |t: &str| t.parse::<chrono::DateTime<chrono::Utc>>().expect("time");
        let plus = shellwing_core::license::License {
            id: "lic-plus-2099".into(),
            issued: at("2026-01-01T00:00:00Z"),
            bought: shellwing_core::license::Plan::Plus,
            holder: "Example Co.".into(),
            seats: None,
            trial: false,
            expires: at("2099-06-01T00:00:00Z"),
            grace_days: 7,
        };
        let whole: String = PLUS.split_whitespace().collect();
        app.keep_license(Some((plus, whole))).expect("kept");
    }

    /// The app, its vault open and its key read: the plan is the key's.
    fn opened(config: &str) -> (std::path::PathBuf, Arc<Shellwing>) {
        let (dir, app) = store_with("");
        drop(app);
        std::fs::write(
            dir.join("config.toml"),
            format!("[general]\nlanguage = \"en\"\n{config}"),
        )
        .expect("config");
        let app = Shellwing::new(
            dir.to_string_lossy().into_owned(),
            Arc::new(MemKeys::default()),
        )
        .expect("app");
        assert!(app.vault.get().is_some(), "the vault opens");
        app.license_status();
        (dir, app)
    }

    /// Free without a key; a key of another product is refused; a
    /// shellwing key is taken, kept in the vault as this phone's, and said;
    /// Remove forgets it.
    #[test]
    fn a_license_key_is_taken_kept_and_removed() {
        let (dir, app) = opened("");
        let s = app.license_status();
        assert_eq!(s.plan, license::PlanKind::Free);
        assert!(s.key.is_none() && !s.vault_closed && s.refresh);
        assert!(app.activate_license(OTHER_PRODUCT.into()).is_err());
        assert_eq!(app.license_status().plan, license::PlanKind::Free);

        take_plus(&app);
        let s = app.license_status();
        assert_eq!(s.plan, license::PlanKind::Plus);
        let key = s.key.expect("the key said");
        assert!(key.standing.starts_with("Until 2099"), "{}", key.standing);
        let kept = app
            .vault
            .get()
            .expect("vault")
            .device_secret(shellwing_core::license::VAULT_KEY);
        let whole: String = PLUS.split_whitespace().collect();
        assert_eq!(kept.expect("read").map(|k| k.to_string()), Some(whole));

        app.remove_license().expect("removed");
        assert_eq!(app.license_status().plan, license::PlanKind::Free);
        let _ = std::fs::remove_dir_all(dir);
    }

    /// The App Store's subscription is Plus while it is held, with no key;
    /// it ending, the phone is Free again. A key held stays the key's.
    #[test]
    fn the_app_stores_subscription_is_plus() {
        let (dir, app) = opened("");
        app.set_app_store_plus(true);
        let s = app.license_status();
        assert_eq!(s.plan, license::PlanKind::Plus);
        assert!(s.app_store && s.key.is_none() && s.limits);
        assert!(app.session_logs());

        app.set_app_store_plus(false);
        assert_eq!(app.license_status().plan, license::PlanKind::Free);
        assert!(!app.session_logs());

        take_plus(&app);
        app.set_app_store_plus(true);
        app.set_app_store_plus(false);
        assert_eq!(
            app.license_status().plan,
            license::PlanKind::Plus,
            "the key's"
        );
        let _ = std::fs::remove_dir_all(dir);
    }

    /// Syncing through Dropbox without a key is held and says why; signing
    /// in to a service is refused; a key lets the sync go on. Nothing
    /// reaches Dropbox: there is no token to reach it with.
    #[test]
    fn a_service_needs_plus_to_sync_through() {
        let (dir, app) =
            opened("[sync.dropbox]\naccount = \"me@example.com\"\naccount_id = \"dbid:me\"\n");
        assert!(app.sync.worker.is_paused(), "held on Free");
        assert_eq!(app.sync_status().needs_plus.as_deref(), Some("Dropbox"));
        let refused = app.connect_sync(
            sync::Place::OneDrive {
                account: "me@example.com".into(),
                account_id: "acct".into(),
            },
            Some("token".into()),
        );
        let Err(MobileError::Failed(why)) = refused else {
            panic!("signed in to OneDrive on Free");
        };
        assert!(why.contains("needs Plus"), "{why}");

        take_plus(&app);
        assert!(!app.sync.worker.is_paused(), "syncs on Plus");
        assert_eq!(app.sync_status().needs_plus, None);
        let _ = std::fs::remove_dir_all(dir);
    }

    /// A place of one's own is never held, and a session is logged only on
    /// Plus, once the key is read.
    #[test]
    fn a_folder_syncs_and_sessions_log_only_on_plus() {
        let (dir, app) = opened("");
        assert!(!app.sync_needs_plus(&shellwing_config::SyncPlace::Folder(dir.join("f"))));
        assert!(!app.session_logs(), "logged on Free");
        take_plus(&app);
        assert!(app.session_logs(), "not logged on Plus");
        let _ = std::fs::remove_dir_all(dir);
    }

    /// The platform's keychain, in memory.
    #[derive(Default)]
    struct MemKeys(std::sync::Mutex<Option<Vec<u8>>>);

    impl PlatformKeys for MemKeys {
        fn load(&self) -> Result<Option<Vec<u8>>, MobileError> {
            Ok(self.0.lock().map_err(MobileError::of)?.clone())
        }
        fn save(&self, key: Vec<u8>) -> Result<(), MobileError> {
            *self.0.lock().map_err(MobileError::of)? = Some(key);
            Ok(())
        }
        fn forget(&self) -> Result<(), MobileError> {
            *self.0.lock().map_err(MobileError::of)? = None;
            Ok(())
        }
    }

    /// An environment's values show in its text when asked for, quoted
    /// where a line would change them, and hide again unless changed; one
    /// of several lines stays kept.
    #[test]
    fn values_show_in_the_text_and_hide_again() {
        let (dir, app) = store_with("");
        let id = app
            .save_environment(
                String::new(),
                "Prod".into(),
                String::new(),
                "API=k-1\nPAD=\" a \"\nQUOTED='\"q\"'\n".into(),
            )
            .expect("env");
        let kept = |name: &str| (name.to_string(), None);
        app.open_vault()
            .expect("vault")
            .save_environment(
                &id,
                "Prod",
                "",
                &[
                    kept("API"),
                    kept("PAD"),
                    kept("QUOTED"),
                    ("PEM".into(), Some("a\nb".into())),
                ],
            )
            .expect("several lines");

        let text = "API=\nPAD=\nQUOTED=\n  export PEM=\nNEW=typed\n";
        let shown = app.env_text_shown(id.clone(), text.into()).expect("shown");
        assert_eq!(
            shown.text,
            "API=k-1\nPAD=\" a \"\nQUOTED=\"\"q\"\"\n  export PEM=\nNEW=typed\n"
        );
        assert_eq!(shown.not_shown, ["PEM"]);

        // Hidden again: only what was not changed.
        let edited = shown.text.replace("API=k-1", "API=k-2");
        let hidden = app.env_text_hidden(id.clone(), edited);
        assert_eq!(hidden, "API=k-2\nPAD=\nQUOTED=\n  export PEM=\nNEW=typed\n");

        app.save_environment(id.clone(), "Prod".into(), String::new(), hidden)
            .expect("saved");
        let mut values: Vec<(String, String)> = app
            .open_vault()
            .expect("vault")
            .environment_values(&id)
            .expect("values")
            .expect("there")
            .into_iter()
            .map(|(n, v)| (n, v.to_string()))
            .collect();
        values.sort();
        let want = [
            ("API", "k-2"),
            ("NEW", "typed"),
            ("PAD", " a "),
            ("PEM", "a\nb"),
            ("QUOTED", "\"q\""),
        ]
        .map(|(n, v)| (n.to_string(), v.to_string()));
        assert_eq!(values, want);

        // A new one keeps nothing to show.
        let new = app
            .env_text_shown(String::new(), "A=\n".into())
            .expect("new");
        assert_eq!(new.text, "A=\n");
        let _ = std::fs::remove_dir_all(dir);
    }

    struct Quiet;

    impl SessionListener for Quiet {
        fn changed(&self) {}
    }

    /// A collection's host that asks for a command run once connected and
    /// the agent connects without them, and says so; allowed, it connects
    /// again with them, and is not held back again until they change.
    #[test]
    fn a_collections_host_is_held_back_until_allowed() {
        use shellwing_core::collections::CollectionHosts;
        let (dir, app) = store_with(
            "[[host]]\nname = \"theirs\"\naddress = \"127.0.0.1\"\nport = 1\n\
             run = \"uptime\"\nforward_agent = true\n",
        );
        let mut theirs = app.hosts().expect("hosts").hosts.remove(0);
        theirs.id = Some("h1".into());
        theirs.collection = Some("col1".into());
        let mut collections = vec![CollectionHosts {
            id: "col1".into(),
            name: "Production".into(),
            org_id: "org1".into(),
            permission: "edit".into(),
            waiting: false,
            hosts: vec![theirs],
        }];

        let (hosts, held) = app.hosts_to_connect("h1", &collections);
        assert_eq!(held.len(), 1);
        assert_eq!(held[0].asks.items.len(), 2, "{:?}", held[0].asks.items);
        let h = hosts.find("h1").expect("h1");
        assert!(h.run.is_none() && !h.forward_agent, "connects without them");

        let s = app.open("h1".into(), Arc::new(Quiet)).expect("open");
        s.hold_back(held);
        assert_eq!(s.held_back()[0].name, "theirs");
        app.allow_held_back_in(&s, &collections).expect("allow");
        assert!(s.held_back().is_empty());
        assert!(app.store.allowed().contains_key("h1"));
        assert!(
            app.hosts_to_connect("h1", &collections).1.is_empty(),
            "allowed"
        );

        // Changed by whoever edits the collection: asked again.
        collections[0].hosts[0].run = Some("rm -rf ~".into());
        assert_eq!(app.hosts_to_connect("h1", &collections).1.len(), 1);
        drop(s);
        let _ = std::fs::remove_dir_all(dir);
    }

    /// A host moved to a collection this phone does not hold stays where it
    /// is: nothing is deleted that was not saved elsewhere.
    #[test]
    fn a_host_moved_nowhere_stays() {
        let (dir, app) =
            store_with("[[host]]\nid = \"h1\"\nname = \"db\"\naddress = \"10.0.0.9\"\n");
        let edit = app.host("h1".into()).expect("db");
        assert!(
            app.move_host(None, Some("col9".into()), edit.clone())
                .is_err()
        );
        assert!(app.host("h1".into()).is_some(), "still in hosts.toml");
        let mut noid = edit;
        noid.id = None;
        assert!(
            app.move_host(None, None, noid).is_err(),
            "a new host has nowhere to move from"
        );
        let _ = std::fs::remove_dir_all(dir);
    }

    /// The phone's terminal size reaches the shell on the host, as the
    /// desktop pane's does: the core asks for the PTY at it.
    #[test]
    fn the_terminals_size_is_the_shells() {
        let (dir, app) = store_with("");
        let s = app
            .open("me@127.0.0.1:1".into(), Arc::new(Quiet))
            .expect("open");
        assert_eq!(s.shell_size(), None, "none until the screen is laid out");
        s.resize(46, 20, 9, 18);
        assert_eq!(s.shell_size(), Some((46, 20)));
        drop(s);
        let _ = std::fs::remove_dir_all(dir);
    }

    /// Keeping the shell is suggested where a host does not: installing
    /// tmux as the host's system does, turned on in a tap for one of one's
    /// own running nothing else, and put aside for a host on this device.
    #[test]
    fn keeping_the_shell_is_suggested_where_the_host_does_not() {
        let (dir, app) = store_with(concat!(
            "[[host]]\nname = \"db\"\naddress = \"127.0.0.1\"\nport = 1\n",
            "[[host]]\nname = \"web\"\naddress = \"127.0.0.1\"\nport = 1\nicon = \"ubuntu\"\nrun = \"cd ~/app\"\n",
            "[[host]]\nname = \"kept\"\naddress = \"127.0.0.1\"\nport = 1\nrun = \"tmux new -A -s main\"\n",
            "[[host]]\nname = \"win\"\naddress = \"127.0.0.1\"\nport = 1\nicon = \"windows\"\n",
        ));
        let open = |spec: &str| app.open(spec.into(), Arc::new(Quiet)).expect("open");

        let db = open("db");
        let hint = db.keep_shell().expect("suggested");
        assert!(hint.can_turn_on && !hint.runs_a_command && !hint.lost);
        assert!(!hint.system_known && hint.installs.len() > 1);
        app.keep_shell_on(db.clone()).expect("turned on");
        let host = app.hosts().expect("hosts").find("db").cloned().expect("db");
        assert_eq!(host.run.as_deref(), Some(keep_shell::TMUX));
        assert!(db.keep_shell().is_none(), "kept from the next connection");

        let web = open("web");
        let hint = web.keep_shell().expect("suggested");
        assert!(hint.runs_a_command && !hint.can_turn_on);
        assert!(hint.system_known);
        assert_eq!(hint.installs[0].command, "sudo apt install tmux");
        assert!(app.keep_shell_on(web.clone()).is_err(), "its command kept");
        web.hide_keep_shell().expect("hidden");
        assert!(web.keep_shell().is_none(), "put aside");
        assert!(
            open("web").keep_shell().is_none(),
            "for the host, not the tab"
        );

        assert!(open("kept").keep_shell().is_none(), "kept by tmux already");
        assert!(open("win").keep_shell().is_none(), "no tmux on Windows");
        let _ = std::fs::remove_dir_all(dir);
    }

    fn store_with(text: &str) -> (std::path::PathBuf, Arc<Shellwing>) {
        // One folder per test: they run at once.
        static N: std::sync::atomic::AtomicU32 = std::sync::atomic::AtomicU32::new(0);
        let n = N.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
        let dir = std::env::temp_dir().join(format!("shellwing-mobile-{}-{n}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).expect("dir");
        std::fs::write(dir.join("hosts.toml"), text).expect("hosts");
        // What the tests read is the English, whatever the system speaks.
        std::fs::write(dir.join("config.toml"), "[general]\nlanguage = \"en\"\n").expect("config");
        let app = Shellwing::new(
            dir.to_string_lossy().into_owned(),
            Arc::new(MemKeys::default()),
        )
        .expect("app");
        (dir, app)
    }

    #[test]
    fn hosts_come_by_group_then_the_rest() {
        let (dir, app) = store_with(
            "[[group]]\nname = \"Production\"\ncolor = \"red\"\n\n\
             [[host]]\nname = \"web-1\"\naddress = \"10.0.1.11\"\nuser = \"deploy\"\ngroup = \"Production\"\n\n\
             [[host]]\nname = \"pi\"\naddress = \"pi.local\"\nport = 2222\n",
        );
        let s = app.sections().expect("sections");
        assert_eq!(s.len(), 2);
        assert_eq!(s[0].name.as_deref(), Some("Production"));
        assert!(s[0].color.is_some());
        assert_eq!(s[0].hosts[0].detail, "deploy@10.0.1.11");
        assert_eq!(s[0].hosts[0].color, s[0].color);
        assert_eq!(s[1].name, None);
        assert_eq!(s[1].hosts[0].detail, "pi.local:2222");
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    fn a_host_saved_keeps_what_the_phone_does_not_edit() {
        let (dir, app) = store_with(
            "[[host]]\nname = \"db\"\naddress = \"10.0.2.5\"\njump = [\"bastion\"]\nlog = true\n",
        );
        let id = app.sections().expect("sections")[0].hosts[0].id.clone();
        let mut edit = app.host(id.clone()).expect("host");
        edit.user = Some("postgres".into());
        edit.port = Some(2201);
        app.save_host(edit).expect("saved");
        let text = std::fs::read_to_string(dir.join("hosts.toml")).expect("read");
        assert!(text.contains("bastion"), "{text}");
        assert!(text.contains("postgres") && text.contains("2201"), "{text}");
        assert!(text.contains("log = true"), "{text}");

        let blank = HostEdit {
            id: None,
            name: String::new(),
            alias: None,
            address: "new.example".into(),
            port: None,
            user: None,
            group: Some("Staging".into()),
            tags: vec![],
            jump: vec![],
            forward: vec![],
            auth: AuthWay::Auto,
            key: None,
            theme: None,
            color: None,
            favorite: false,
            local_only: false,
            forward_agent: false,
            keepalive: None,
            host_key: None,
            run: None,
            icon: None,
        };
        let refused = |e: HostEdit| app.save_host(e).expect_err("saved").to_string();
        assert!(
            refused(HostEdit {
                name: "db".into(),
                ..blank.clone()
            })
            .starts_with("Name")
        );
        assert!(
            refused(HostEdit {
                auth: AuthWay::Key,
                ..blank.clone()
            })
            .starts_with("Key")
        );
        assert!(
            refused(HostEdit {
                forward: vec!["-L x".into()],
                ..blank.clone()
            })
            .starts_with("Forward")
        );
        assert!(forward_problem("-L 8080:localhost:80".into()).is_none());
        let new = app
            .save_host(HostEdit {
                auth: AuthWay::Key,
                key: Some("vault:k1".into()),
                theme: Some("nord".into()),
                tags: vec![" web ".into(), String::new()],
                host_key: Some(HostKeyWay::Strict),
                ..blank
            })
            .expect("new");
        assert!(!new.is_empty());
        let back = app.host(new.clone()).expect("new host");
        assert_eq!(back.name, "new.example");
        assert_eq!(
            (back.key.as_deref(), back.tags.as_slice()),
            (Some("vault:k1"), &["web".to_string()][..])
        );
        assert_eq!(
            (back.theme.as_deref(), back.host_key),
            (Some("nord"), Some(HostKeyWay::Strict))
        );
        assert_eq!(app.groups(), ["Staging"]);

        // Its tile: the system it was seen running, until an icon is chosen.
        let tile = |app: &Shellwing| {
            app.sections()
                .expect("sections")
                .into_iter()
                .flat_map(|s| s.hosts)
                .find(|h| h.name == "new.example")
                .and_then(|h| h.icon)
        };
        assert_eq!(tile(&app), None);
        assert_eq!(app.system_seen("new.example".into()), None);
        let mut seen = std::collections::BTreeMap::new();
        seen.insert(
            "new.example".to_string(),
            shellwing_config::SystemSeen {
                system: Some("ubuntu".into()),
                checked_at: 1,
            },
        );
        app.store.save_systems(&seen).expect("seen");
        assert_eq!(tile(&app).as_deref(), Some("ubuntu"));
        assert_eq!(
            app.system_seen("new.example".into())
                .and_then(|s| s.system)
                .as_deref(),
            Some("ubuntu")
        );
        let mut edit = app.host(new.clone()).expect("new host");
        assert_eq!(edit.icon, None);
        edit.icon = Some("database".into());
        app.save_host(edit).expect("saved");
        assert_eq!(
            app.host(new.clone()).and_then(|h| h.icon).as_deref(),
            Some("database")
        );
        assert_eq!(tile(&app).as_deref(), Some("database"));

        app.delete_host(new.clone()).expect("deleted");
        assert!(app.host(new).is_none(), "still there");
        let _ = std::fs::remove_dir_all(&dir);
    }

    /// Polls `f` on this thread, as Swift's executor polls what it awaits:
    /// no Tokio runtime here.
    fn block_on<F: std::future::Future>(f: F) -> F::Output {
        use std::task::{Context, Poll, Wake, Waker};
        struct Unpark(std::thread::Thread);
        impl Wake for Unpark {
            fn wake(self: Arc<Self>) {
                self.0.unpark();
            }
        }
        let waker = Waker::from(Arc::new(Unpark(std::thread::current())));
        let mut cx = Context::from_waker(&waker);
        let mut f = std::pin::pin!(f);
        loop {
            if let Poll::Ready(v) = f.as_mut().poll(&mut cx) {
                return v;
            }
            std::thread::park();
        }
    }

    #[test]
    fn what_swift_awaits_runs_on_the_apps_runtime() {
        let rt = tokio::runtime::Builder::new_multi_thread()
            .enable_all()
            .build()
            .expect("runtime");
        assert!(
            tokio::runtime::Handle::try_current().is_err(),
            "none here, as in Swift"
        );
        // A timer and a task: what SFTP's calls need, and what failed.
        let done = block_on(on_runtime(rt.handle(), async {
            tokio::time::sleep(std::time::Duration::from_millis(5)).await;
            Ok(tokio::spawn(async { 7 }).await.expect("task"))
        }));
        assert_eq!(done.expect("ran"), 7);
        // A panic there is an error here, not a crash.
        let failed: Result<(), MobileError> = block_on(on_runtime(rt.handle(), async {
            panic!("boom");
        }));
        assert!(matches!(failed, Err(MobileError::Failed(m)) if m.contains("boom")));
    }

    /// Every async call Swift makes runs on the app's runtime: one that did
    /// not failed on a phone with "there is no reactor running".
    #[test]
    fn every_async_export_goes_through_on_runtime() {
        let src = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("src");
        let mut seen = 0;
        for entry in std::fs::read_dir(&src).expect("src") {
            let path = entry.expect("entry").path();
            // Only the code: not the note templates.
            if path.extension().is_none_or(|e| e != "rs") {
                continue;
            }
            let text = std::fs::read_to_string(&path).expect("source");
            // The code above the file's tests.
            let code = text.split("\n#[cfg(test)]\nmod ").next().unwrap_or("");
            let lines: Vec<&str> = code.lines().collect();
            for (i, l) in lines.iter().enumerate() {
                if l.trim_start().starts_with("pub async fn") {
                    seen += 1;
                    let body = lines[i..(i + 14).min(lines.len())].join("\n");
                    assert!(
                        body.contains("on_runtime("),
                        "{}: {} does not run on the app's runtime",
                        path.display(),
                        l.trim()
                    );
                }
            }
        }
        assert!(seen >= 14, "the async calls: {seen}");
    }

    #[test]
    fn library_items_become_snippets() {
        let (dir, app) = store_with("");
        let items = app.library_items();
        assert!(items.len() >= 90);
        assert!(crate::library::library_tasks().contains(&"Backup".to_string()));
        let dump = items
            .iter()
            .find(|i| i.id == "backup/pg_dump")
            .expect("pg_dump");
        assert_eq!(dump.password.as_deref(), Some("PGPASSWORD"));
        let pick = |env: Option<String>| LibraryPick {
            index: dump.index,
            options: vec![],
            container: true,
            sudo: None,
            env,
        };
        assert!(
            crate::library::library_command(pick(None))
                .starts_with("docker exec -it -e PGPASSWORD {{container}} pg_dump")
        );
        // The only environment with its variable is found for it.
        let env = app
            .save_environment(
                String::new(),
                "db".into(),
                String::new(),
                "PGPASSWORD=x\n".into(),
            )
            .expect("env");
        assert_eq!(app.library_env(dump.index), Some(env.clone()));
        assert_eq!(
            app.add_from_library(vec![pick(None)], FileUnder::Both)
                .expect("added"),
            1
        );
        assert_eq!(
            app.add_from_library(vec![pick(Some(String::new()))], FileUnder::Task)
                .expect("added"),
            1
        );
        let mine = app.snippets(None);
        let both = mine
            .iter()
            .find(|s| s.category == "PostgreSQL · Backup")
            .expect("both");
        assert_eq!(both.needs, [env]);
        let task = mine.iter().find(|s| s.category == "Backup").expect("task");
        assert!(task.name.starts_with("PostgreSQL: ") && task.needs.is_empty());
        let again = app.library_items();
        assert_eq!(again[dump.index as usize].added, 2);
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    fn favorites_come_first_and_groups_are_edited() {
        let (dir, app) = store_with(
            "[[host]]\nname = \"a\"\naddress = \"a.example\"\ngroup = \"Lab\"\nfavorite = true\ntags = [\"pi\"]\n",
        );
        let s = app.sections().expect("sections");
        assert!(s[0].favorites && s[0].hosts[0].tags == ["pi"]);
        assert_eq!(s[1].name.as_deref(), Some("Lab"));
        let mut g = app.group("Lab".into());
        assert!(g.id.is_none(), "only named by its host");
        g.name = "Home lab".into();
        g.theme = Some("nord".into());
        app.save_group(g, Some("Lab".into())).expect("saved");
        assert_eq!(app.groups(), ["Home lab"]);
        assert_eq!(app.group("Home lab".into()).theme.as_deref(), Some("nord"));
        // A new one, with no hosts yet: listed all the same.
        let empty = GroupEdit {
            id: None,
            name: "Staging".into(),
            color: Some("sky".into()),
            theme: None,
        };
        app.save_group(empty.clone(), None).expect("new group");
        assert!(app.save_group(empty, None).is_err(), "a second Staging");
        let s = app.sections().expect("sections");
        assert!(
            s.iter()
                .any(|x| x.name.as_deref() == Some("Staging") && x.hosts.is_empty())
        );
        app.delete_group("Staging".into()).expect("deleted");
        app.delete_group("Home lab".into()).expect("deleted");
        assert!(app.groups().is_empty());
        assert_eq!(
            app.sections().expect("sections").len(),
            2,
            "favorites, then no group"
        );
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    fn settings_are_read_and_written_as_the_desktop_does() {
        let (dir, app) = store_with("");
        let s = app.settings();
        assert_eq!(
            (s.scrollback, s.keepalive, s.host_key),
            (10_000, 30, HostKeyWay::Ask)
        );
        let themes = app.themes();
        assert!(themes.iter().any(|t| t.id == s.theme), "{}", s.theme);
        let other = themes
            .iter()
            .find(|t| t.id != s.theme)
            .expect("another")
            .id
            .clone();
        app.set_theme(other.clone()).expect("theme");
        app.set_scrollback(5).expect("scrollback");
        app.set_host_key(HostKeyWay::AcceptNew).expect("host key");
        app.set_keepalive(15).expect("keepalive");
        assert_eq!(
            s.on_disconnect,
            OnDisconnectWay::Reconnect,
            "the desktop's default"
        );
        app.set_on_disconnect(OnDisconnectWay::Ask)
            .expect("on disconnect");
        let s = app.settings();
        assert_eq!((s.theme, s.scrollback, s.keepalive), (other, 100, 15));
        assert_eq!(s.host_key, HostKeyWay::AcceptNew);
        assert_eq!(s.on_disconnect, OnDisconnectWay::Ask);
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    fn the_vault_keeps_its_key_in_the_platform_keychain_and_keys_in_it() {
        let (dir, app) = store_with("");
        assert!(app.vault_state().ready, "{:?}", app.vault_state());
        assert!(
            app.recovery_key()
                .is_some_and(|k| k.split('-').count() == 13)
        );
        assert!(app.generate_key("  ".into()).is_err());
        let key = app.generate_key("phone".into()).expect("key");
        assert_eq!(key.kind, "ED25519");
        assert!(key.public.starts_with("ssh-ed25519 "), "{}", key.public);
        assert_eq!(app.keys(), std::slice::from_ref(&key));
        app.forget(key.id).expect("deleted");
        assert!(app.keys().is_empty());
        assert!(app.saved_secrets().is_empty());
        let _ = std::fs::remove_dir_all(&dir);
    }

    /// A Keychain that lost the vault's key (a phone restored, a Simulator
    /// reset): the vault is locked until its recovery key, which puts the
    /// key back; what needs it says where it opens.
    #[test]
    fn a_vault_whose_key_was_lost_opens_with_its_recovery_key() {
        let (dir, app) = store_with("");
        let recovery = app.recovery_key().expect("recovery key");
        let kept = app.generate_key("laptop".into()).expect("key");
        drop(app);
        let keys = Arc::new(MemKeys::default());
        let app = Shellwing::new(dir.to_string_lossy().into_owned(), keys.clone()).expect("app");
        let state = app.vault_state();
        assert!(!state.ready, "{state:?}");
        assert_eq!(state.lock, Some(VaultLock::Recovery));
        assert_eq!(state.problem, None);
        let Err(MobileError::Failed(said)) = app.generate_key("phone".into()) else {
            panic!("a key made in a locked vault");
        };
        assert!(said.contains("Settings"), "{said}");
        let Err(MobileError::Failed(said)) = app.unlock_vault("not it".into()) else {
            panic!("opened by anything");
        };
        assert!(said.starts_with("That does not open it"), "{said}");
        app.unlock_vault(recovery).expect("opened");
        assert!(app.vault_state().ready);
        assert_eq!(app.vault_state().lock, None);
        assert_eq!(app.keys(), vec![kept]);
        assert!(keys.load().expect("keychain").is_some(), "the key is back");
        let _ = std::fs::remove_dir_all(&dir);
    }

    /// Waits up to 20 s for `done`.
    fn within(what: &str, mut done: impl FnMut() -> bool) {
        let start = std::time::Instant::now();
        while !done() {
            assert!(start.elapsed().as_secs() < 20, "waited for {what}");
            std::thread::sleep(std::time::Duration::from_millis(50));
        }
    }

    #[test]
    fn a_phone_joins_with_the_recovery_key_and_gets_the_hosts() {
        let base =
            std::env::temp_dir().join(format!("shellwing-mobile-sync-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&base);
        let (shared, a_dir, b_dir) = (base.join("drive"), base.join("a"), base.join("b"));
        for d in [&shared, &a_dir, &b_dir] {
            std::fs::create_dir_all(d).expect("dir");
        }
        std::fs::write(
            a_dir.join("hosts.toml"),
            "[[host]]\nname = \"web-1\"\naddress = \"10.0.1.11\"\n",
        )
        .expect("hosts");
        let open = |d: &std::path::Path| {
            Shellwing::new(
                d.to_string_lossy().into_owned(),
                Arc::new(MemKeys::default()),
            )
            .expect("app")
        };
        let (a, b) = (open(&a_dir), open(&b_dir));
        let place = Place::Folder {
            path: shared.to_string_lossy().into_owned(),
        };

        let Connected::Started { recovery_key } =
            a.connect_sync(place.clone(), None).expect("started")
        else {
            panic!("the empty folder was not started");
        };
        within("the first sync", || a.sync_status().last.is_some());
        assert!(a.sync_status().said.is_some());

        assert_eq!(
            b.connect_sync(place.clone(), None).expect("found"),
            Connected::Other { passphrase: false }
        );
        b.join_with_recovery_key(place, recovery_key)
            .expect("joined");
        within("web-1 on the phone", || {
            b.sections()
                .is_ok_and(|s| s.iter().flat_map(|s| &s.hosts).any(|h| h.name == "web-1"))
        });
        assert!(b.sync_status().place.is_some());
        let _ = std::fs::remove_dir_all(&base);
    }

    /// CloudKit's private database as the phone's ICloudStore gives it: a
    /// record per name with a change tag, conditional saves, a feed.
    #[derive(Default)]
    struct MemCloud(std::sync::Mutex<MemCloudState>);

    #[derive(Default)]
    struct MemCloudState {
        records: std::collections::HashMap<String, (u64, Vec<u8>)>,
        log: Vec<(u64, String)>,
        sequence: u64,
    }

    fn cloud_version(tag: u64) -> sync::CloudVersion {
        sync::CloudVersion {
            tag: tag.to_string(),
            fields: tag.to_be_bytes().to_vec(),
        }
    }

    impl sync::ICloudStore for MemCloud {
        fn account(&self) -> Result<String, MobileError> {
            Ok("_me".into())
        }
        fn changes(
            &self,
            token: Option<Vec<u8>>,
        ) -> Result<Option<sync::CloudChanges>, MobileError> {
            let s = self.0.lock().map_err(MobileError::of)?;
            let since = token.map_or(0, |t| u64::from_be_bytes(t.try_into().expect("token")));
            let mut changed = vec![];
            let mut deleted = vec![];
            for (_, name) in s.log.iter().filter(|(n, _)| *n > since) {
                match s.records.get(name) {
                    Some((tag, data)) => changed.push(sync::CloudFile {
                        name: name.clone(),
                        version: cloud_version(*tag),
                        data: data.clone(),
                    }),
                    None => deleted.push(name.clone()),
                }
            }
            Ok(Some(sync::CloudChanges {
                changed,
                deleted,
                token: s.sequence.to_be_bytes().to_vec(),
                more: false,
            }))
        }
        fn save(
            &self,
            name: String,
            data: Vec<u8>,
            expect: sync::CloudExpect,
        ) -> Result<sync::CloudSaved, MobileError> {
            let mut s = self.0.lock().map_err(MobileError::of)?;
            let now = s.records.get(&name).map(|(t, _)| *t);
            let ok = match expect {
                sync::CloudExpect::Any => true,
                sync::CloudExpect::Absent => now.is_none(),
                sync::CloudExpect::Version { version } => now.map(cloud_version) == Some(version),
            };
            if !ok {
                return Ok(sync::CloudSaved::Changed);
            }
            s.sequence += 1;
            let tag = s.sequence;
            s.records.insert(name.clone(), (tag, data));
            s.log.push((tag, name));
            Ok(sync::CloudSaved::Done {
                version: cloud_version(tag),
            })
        }
        fn delete(&self, name: String) -> Result<(), MobileError> {
            let mut s = self.0.lock().map_err(MobileError::of)?;
            if s.records.remove(&name).is_some() {
                s.sequence += 1;
                let n = s.sequence;
                s.log.push((n, name));
            }
            Ok(())
        }

        fn save_all(
            &self,
            files: Vec<sync::CloudSave>,
        ) -> Result<Vec<sync::CloudSaved>, MobileError> {
            files
                .into_iter()
                .map(|f| self.save(f.name, f.data, f.expect))
                .collect()
        }

        fn watch(&self) -> Result<(), MobileError> {
            Ok(())
        }
    }

    /// The phone's CloudKit given to the core: the place is the account
    /// signed in, connecting starts the vault there, and it syncs.
    #[test]
    fn a_phone_syncs_through_its_icloud() {
        // Before the core, as the app does: its worker opens the place at once.
        let cloud = Arc::new(MemCloud::default());
        sync::set_icloud_store(cloud.clone());
        let (dir, app) = store_with("[[host]]\nname = \"web-1\"\naddress = \"10.0.1.11\"\n");
        let account_id = app.icloud_account().expect("account");
        assert_eq!(account_id, "_me");
        // iCloud is a service: Plus syncs through it (not limited on iOS).
        take_plus(&app);
        let place = Place::ICloud { account_id };
        let Connected::Started { .. } = app.connect_sync(place.clone(), None).expect("connected")
        else {
            panic!("the empty zone was not started");
        };
        within("the first sync", || app.sync_status().last.is_some());
        let status = app.sync_status();
        assert_eq!(status.place, Some(place));
        assert_eq!(status.said.as_deref(), Some("iCloud"));
        assert_eq!(status.error, None);
        let names: Vec<String> = cloud
            .0
            .lock()
            .expect("cloud")
            .records
            .keys()
            .cloned()
            .collect();
        assert!(names.iter().any(|n| n == "format.json"), "{names:?}");
        assert!(names.iter().any(|n| n.starts_with("records/")), "{names:?}");
        let _ = std::fs::remove_dir_all(&dir);
    }

    /// Android's document trees as the app's content resolver gives them:
    /// files by their path under a tree's address.
    #[derive(Default)]
    struct MemTrees(std::sync::Mutex<std::collections::BTreeMap<String, Vec<u8>>>);

    impl MemTrees {
        fn key(tree: &str, path: &str) -> String {
            format!("{tree}|{path}")
        }
    }

    impl sync::DocumentTrees for MemTrees {
        fn list(&self, tree: String, path: String) -> Result<Vec<String>, MobileError> {
            let files = self.0.lock().map_err(MobileError::of)?;
            let dir = Self::key(&tree, &format!("{path}/"));
            Ok(files
                .keys()
                .filter_map(|k| k.strip_prefix(&dir))
                .filter(|rest| !rest.contains('/'))
                .map(str::to_string)
                .collect())
        }
        fn read(&self, tree: String, path: String) -> Result<Option<Vec<u8>>, MobileError> {
            let files = self.0.lock().map_err(MobileError::of)?;
            Ok(files.get(&Self::key(&tree, &path)).cloned())
        }
        fn write(&self, tree: String, path: String, data: Vec<u8>) -> Result<(), MobileError> {
            let mut files = self.0.lock().map_err(MobileError::of)?;
            files.insert(Self::key(&tree, &path), data);
            Ok(())
        }
        fn remove(&self, tree: String, path: String) -> Result<(), MobileError> {
            let mut files = self.0.lock().map_err(MobileError::of)?;
            files.remove(&Self::key(&tree, &path));
            Ok(())
        }
    }

    /// A folder Android lent the app by its address: connecting starts the
    /// vault in it, as in a folder on disk, named by its folder.
    #[test]
    fn a_phone_syncs_through_a_folder_it_was_lent() {
        let trees = Arc::new(MemTrees::default());
        sync::set_document_trees(trees.clone());
        let (dir, app) = store_with("[[host]]\nname = \"web-1\"\naddress = \"10.0.1.11\"\n");
        let tree = "content://com.android.externalstorage.documents/tree/primary%3ASync";
        let place = Place::Folder { path: tree.into() };
        let Connected::Started { .. } = app.connect_sync(place.clone(), None).expect("connected")
        else {
            panic!("the empty folder was not started");
        };
        within("the first sync", || app.sync_status().last.is_some());
        let status = app.sync_status();
        assert_eq!(status.place, Some(place));
        assert_eq!(status.said.as_deref(), Some("Sync"));
        assert_eq!(status.error, None);
        let names: Vec<String> = trees.0.lock().expect("trees").keys().cloned().collect();
        assert!(
            names.contains(&format!("{tree}|shellwing/format.json")),
            "{names:?}"
        );
        assert!(
            names
                .iter()
                .any(|n| n.starts_with(&format!("{tree}|shellwing/records/"))),
            "{names:?}"
        );
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    fn a_phone_signs_in_to_a_server_through_the_apps_scheme() {
        let sign_in =
            sync::ServerSignIn::new("https://sync.example.com/".into(), " ".into()).expect("begin");
        assert_eq!(sign_in.scheme(), "com.hivepaas.shellwing");
        let url = sign_in.url();
        assert!(
            url.starts_with("https://sync.example.com/connect-device/?"),
            "{url}"
        );
        assert!(
            url.contains("redirect_uri=com.hivepaas.shellwing%3A%2F%2Fserver"),
            "{url}"
        );
        assert!(
            url.contains(&format!("platform={}", std::env::consts::OS)),
            "{url}"
        );
        // No name given: the system's.
        assert!(!url.contains("device_name=&"), "{url}");
        assert!(sync::ServerSignIn::new("http://sync.example.com".into(), "p".into()).is_err());
    }

    #[test]
    fn snippets_environments_and_notes_from_the_vault() {
        let (dir, app) = store_with(
            "[[group]]\nname = \"Production\"\n\n\
             [[host]]\nname = \"web-1\"\naddress = \"10.0.1.11\"\ngroup = \"Production\"\n\n\
             [[host]]\nname = \"pi\"\naddress = \"pi.local\"\n",
        );
        let id = app
            .save_snippet(SnippetEdit {
                id: String::new(),
                name: "Restart".into(),
                category: "Kubernetes".into(),
                command: "kubectl rollout restart deploy/{{name}} -n {{ns}} # on {{host}}".into(),
                enter: true,
                scope: "group:Production".into(),
                needs: vec![],
            })
            .expect("snippet");
        let all = app.snippets(None);
        assert_eq!(all.len(), 1);
        assert_eq!(all[0].id, id);
        assert_eq!(all[0].asked, ["name", "ns"]);
        assert_eq!(app.snippets(Some("web-1".into())).len(), 1);
        assert!(
            app.snippets(Some("pi".into())).is_empty(),
            "offered outside its group"
        );

        let env = app
            .save_environment(
                String::new(),
                "Staging".into(),
                String::new(),
                "export API=x\nTOKEN='t'\n".into(),
            )
            .expect("env");
        assert_eq!(app.environments()[0].names, ["API", "TOKEN"]);
        let mut edit = SnippetEdit {
            id: id.clone(),
            name: all[0].name.clone(),
            category: all[0].category.clone(),
            command: all[0].command.clone(),
            enter: true,
            scope: all[0].scope.clone(),
            needs: vec![env.clone()],
        };
        app.save_snippet(edit.clone()).expect("needs");
        assert_eq!(app.snippets(None)[0].needs, [env]);
        edit.needs.clear();
        app.save_snippet(edit).expect("needs none");
        assert!(app.snippets(None)[0].needs.is_empty());
        assert!(
            app.save_environment(
                String::new(),
                "Bad".into(),
                String::new(),
                "not a line".into()
            )
            .is_err()
        );

        let note = app
            .save_note(
                String::new(),
                "Disk".into(),
                "Ops".into(),
                true,
                vec![],
                false,
                true,
                Some("# df -h".into()),
            )
            .expect("note");
        assert_eq!(app.notes(None)[0].title, "Disk");
        assert!(app.notes(None)[0].markdown);
        assert!(app.notes(None)[0].shown_to_ai, "about no host, shown to AI");
        assert_eq!(app.note_text(note.clone()).expect("text"), "# df -h");
        let pi = app
            .save_note(
                String::new(),
                "The Pi".into(),
                "Ops".into(),
                false,
                vec!["pi".into()],
                true,
                false,
                Some("secret".into()),
            )
            .expect("note");
        let here = app.notes(Some("pi".into()));
        assert!(here[0].here && here[0].sensitive && here[0].hosts == ["pi"]);
        assert_eq!(app.notes(Some("web-1".into()))[0].title, "Disk");
        // Saved again unshown: its text stays.
        app.save_note(
            pi.clone(),
            "Pi".into(),
            "Ops".into(),
            false,
            vec![],
            true,
            false,
            None,
        )
        .expect("saved");
        assert_eq!(app.note_text(pi).expect("text"), "secret");

        const PNG: &[u8] = &[
            0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a, 0x00, 0x00, 0x00, 0x0d, 0x49, 0x48,
            0x44, 0x52, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01, 0x08, 0x06, 0x00, 0x00,
            0x00, 0x1f, 0x15, 0xc4, 0x89, 0x00, 0x00, 0x00, 0x0d, 0x49, 0x44, 0x41, 0x54, 0x78,
            0x9c, 0x63, 0xf8, 0xcf, 0xc0, 0xf0, 0x1f, 0x00, 0x05, 0x00, 0x01, 0xff, 0x89, 0x99,
            0x3d, 0x1d, 0x00, 0x00, 0x00, 0x00, 0x49, 0x45, 0x4e, 0x44, 0xae, 0x42, 0x60, 0x82,
        ];
        assert!(app.add_note_image(b"not an image".to_vec()).is_err());
        let line = app.add_note_image(PNG.to_vec()).expect("image");
        let id = line
            .strip_prefix("![](attachment:")
            .and_then(|l| l.strip_suffix(')'))
            .expect("a line");
        assert!(
            app.note_image(id.into())
                .is_some_and(|b| b.starts_with(b"\x89PNG"))
        );

        let row = |path: &str| ConfigFileRow {
            id: String::new(),
            name: "kube prod".into(),
            category: "Kubernetes".into(),
            path: path.into(),
            mode: 0o600,
            size: 0,
            binary: false,
            stays: true,
            scope: "host:web-1".into(),
        };
        assert!(
            app.save_config_file(row("kube/config"), Some("x".into()))
                .is_err(),
            "a relative path"
        );
        let file = app
            .save_config_file(row("~/.kube/config"), Some("apiVersion: v1\n".into()))
            .expect("file");
        assert!(app.config_files(Some("web-1".into()))[0].stays);
        assert!(
            app.config_files(Some("pi".into())).is_empty(),
            "offered on another host"
        );
        assert_eq!(
            app.config_file_text(file).expect("text").as_deref(),
            Some("apiVersion: v1\n")
        );
        let _ = std::fs::remove_dir_all(&dir);
    }
}
