//! A folder the system lends the app by an address rather than a path:
//! Android's document trees (`content://…/tree/…`), chosen in the system's
//! folder picker. Only the app reaches them, through its content resolver,
//! so it gives a [`DocumentTrees`] ([`set_platform`]); without one the place
//! cannot be opened.
//!
//! The files are those of a folder on disk ([`shellwing_vault::Folder`]):
//! `shellwing/format.json` and `shellwing/records/…` in the folder chosen,
//! where another app (Syncthing, Nextcloud) keeps them in step with the
//! other devices' copies.

use std::io;
use std::path::Path;
use std::sync::{Arc, Mutex};

use shellwing_vault::Backend;

/// What the address of a document tree starts with.
const SCHEME: &str = "content://";

/// Document trees as the app reaches them. `tree` is the address the picker
/// gave; `path` is a file's under it, `/`-separated (`shellwing/records/x`).
/// Each call blocks until the provider answers.
pub trait DocumentTrees: Send + Sync {
    /// The names in the folder `path`; none when it is not there.
    fn list(&self, tree: &str, path: &str) -> io::Result<Vec<String>>;
    /// The file at `path`; None when it is not there.
    fn read(&self, tree: &str, path: &str) -> io::Result<Option<Vec<u8>>>;
    /// Writes the file at `path` whole, making its folders.
    fn write(&self, tree: &str, path: &str, data: &[u8]) -> io::Result<()>;
    /// Removes the file at `path`; one already gone is fine.
    fn remove(&self, tree: &str, path: &str) -> io::Result<()>;
}

static PLATFORM: Mutex<Option<Arc<dyn DocumentTrees>>> = Mutex::new(None);

/// Where [`Tree`] reaches document trees: the app sets it at start.
pub fn set_platform(trees: Option<Arc<dyn DocumentTrees>>) {
    if let Ok(mut t) = PLATFORM.lock() {
        *t = trees;
    }
}

fn platform() -> Option<Arc<dyn DocumentTrees>> {
    PLATFORM.lock().ok()?.clone()
}

/// Whether the folder `f` is a document tree's address, not a path.
pub fn is_tree(f: &Path) -> bool {
    f.to_str().is_some_and(|s| s.starts_with(SCHEME))
}

/// How the tree at `address` is named to the user: its folder as the
/// provider names it in the address (`primary:Sync` gives `Sync`), else the
/// address.
pub fn name(address: &str) -> String {
    let Some((_, id)) = address.split_once("/tree/") else {
        return address.to_string();
    };
    // The tree's document id, then a document's under it, if any.
    let id = id.split('/').next().unwrap_or(id);
    let id = crate::server::query_decoded(id);
    // The device's own storage names its folders `<volume>:<path>`.
    match id.split_once(':') {
        Some((_, "")) => id,
        Some((_, path)) => path.to_string(),
        None => id,
    }
}

/// The vault's files in a document tree, as a folder holds them.
pub struct Tree {
    address: String,
    trees: Arc<dyn DocumentTrees>,
}

impl Tree {
    pub fn open(address: &str) -> io::Result<Self> {
        let trees = platform().ok_or_else(|| {
            io::Error::new(
                io::ErrorKind::Unsupported,
                format!("this device cannot open {address}: choose the folder again"),
            )
        })?;
        Ok(Self::with(address, trees))
    }

    pub fn with(address: &str, trees: Arc<dyn DocumentTrees>) -> Self {
        Tree {
            address: address.to_string(),
            trees,
        }
    }

    fn path(name: &str) -> String {
        format!("shellwing/{name}")
    }
}

impl Backend for Tree {
    fn list(&self, dir: &str) -> io::Result<Vec<String>> {
        let mut names = self.trees.list(&self.address, &Self::path(dir))?;
        // Half-written files, ours (the app's) or a sync tool's.
        names.retain(|n| !n.starts_with('.'));
        Ok(names)
    }

    fn read(&self, name: &str) -> io::Result<Option<Vec<u8>>> {
        self.trees.read(&self.address, &Self::path(name))
    }

    fn write(&self, name: &str, data: &[u8]) -> io::Result<()> {
        self.trees.write(&self.address, &Self::path(name), data)
    }

    fn remove(&self, name: &str) -> io::Result<()> {
        self.trees.remove(&self.address, &Self::path(name))
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::collections::BTreeMap;

    /// A document tree in memory: files by their path.
    #[derive(Default)]
    struct MemTrees(Mutex<BTreeMap<(String, String), Vec<u8>>>);

    impl DocumentTrees for MemTrees {
        fn list(&self, tree: &str, path: &str) -> io::Result<Vec<String>> {
            let files = self.0.lock().expect("files");
            let dir = format!("{path}/");
            Ok(files
                .keys()
                .filter(|(t, _)| t == tree)
                .filter_map(|(_, p)| p.strip_prefix(&dir))
                .filter(|rest| !rest.contains('/'))
                .map(str::to_string)
                .collect())
        }
        fn read(&self, tree: &str, path: &str) -> io::Result<Option<Vec<u8>>> {
            let files = self.0.lock().expect("files");
            Ok(files.get(&(tree.to_string(), path.to_string())).cloned())
        }
        fn write(&self, tree: &str, path: &str, data: &[u8]) -> io::Result<()> {
            let mut files = self.0.lock().expect("files");
            files.insert((tree.to_string(), path.to_string()), data.to_vec());
            Ok(())
        }
        fn remove(&self, tree: &str, path: &str) -> io::Result<()> {
            let mut files = self.0.lock().expect("files");
            files.remove(&(tree.to_string(), path.to_string()));
            Ok(())
        }
    }

    const SYNC: &str = "content://com.android.externalstorage.documents/tree/primary%3ASync";

    #[test]
    fn a_tree_holds_the_files_as_a_folder_does() {
        let trees = Arc::new(MemTrees::default());
        let tree = Tree::with(SYNC, trees.clone());
        assert_eq!(tree.list("records").expect("list"), Vec::<String>::new());
        assert_eq!(tree.read("format.json").expect("read"), None);
        tree.write("format.json", b"{}").expect("write");
        tree.write("records/a.sw", b"a").expect("write");
        // A sync tool's half-written copy.
        trees
            .write(SYNC, "shellwing/records/.a.sw.tmp", b"a")
            .expect("write");
        assert_eq!(tree.list("records").expect("list"), ["a.sw"]);
        assert_eq!(
            tree.read("format.json").expect("read").as_deref(),
            Some(&b"{}"[..])
        );
        assert!(
            trees
                .read(SYNC, "shellwing/records/a.sw")
                .expect("read")
                .is_some(),
            "not under shellwing/"
        );
        tree.remove("records/a.sw").expect("remove");
        tree.remove("records/a.sw").expect("gone already");
        assert_eq!(tree.list("records").expect("list"), Vec::<String>::new());
    }

    #[test]
    fn a_tree_is_named_by_its_folder() {
        assert!(is_tree(Path::new(SYNC)));
        assert!(!is_tree(Path::new("/storage/emulated/0/Sync")));
        assert_eq!(name(SYNC), "Sync");
        assert_eq!(
            name("content://com.android.externalstorage.documents/tree/primary%3ADocuments%2FSync"),
            "Documents/Sync"
        );
        // Another provider's id says nothing readable: as it is.
        assert_eq!(name("content://org.nextcloud.documents/tree/1234"), "1234");
        assert_eq!(name("content://x/elsewhere"), "content://x/elsewhere");
    }
}
