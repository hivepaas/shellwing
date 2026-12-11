//! Moving from shellwing.app (the Developer ID build) into the Mac App Store's
//! (docs/design/app-store.md, Moving from the DMG). The store's build keeps
//! its files in its container and cannot read
//! `~/Library/Application Support/shellwing`; given that folder, it copies it
//! (never moves it: shellwing.app keeps working) and takes the vault's key from
//! shellwing.app's keychain item, once, as the person asks, since macOS asks
//! them for the login password.
//!
//! The copy is made beside the store's folder, and takes its place at the
//! next start, before anything reads it ([`finish`]): the open vault is never
//! written over. What was there is kept beside it, as `shellwing.before-move`.

use std::path::{Path, PathBuf};

use shellwing_vault::KeyStore;

/// shellwing.app's keychain item for its vault key: its folder's, the
/// platform's (`shellwing_config::Store::keychain_service`).
const DMG_KEYCHAIN: &str = "shellwing";

/// What is not copied: the store's own (its folder's bookmarks), sockets,
/// and session logs, which may be large and stay where they are.
const LEFT: &[&str] = &["state/access", "logs"];

/// The file that says a copy is whole.
const READY: &str = ".moved-in";

/// shellwing.app's folder, in the person's home.
pub fn dmg_dir() -> Option<PathBuf> {
    Some(
        shellwing_sandbox::home()?
            .join("Library")
            .join("Application Support")
            .join("shellwing"),
    )
}

fn beside(dir: &Path, name: &str) -> PathBuf {
    dir.with_file_name(name)
}

/// Where the copy is made, beside the store's folder `dir`.
fn staging(dir: &Path) -> PathBuf {
    beside(dir, "shellwing.moving-in")
}

/// Where what was in `dir` is kept once the copy takes its place.
fn before(dir: &Path) -> PathBuf {
    beside(dir, "shellwing.before-move")
}

/// What a copy came to.
#[derive(Debug, PartialEq, Eq)]
pub struct Copied {
    /// shellwing.app's vault key was taken: the vault opens as there.
    /// Else its passphrase or recovery key opens it.
    pub key: bool,
}

/// Copies `from` (shellwing.app's folder, given) beside the store's folder
/// `dir`, and its vault key under `service`, the store's name for it. It takes
/// `dir`'s place at the next start. Blocks: run it off the UI thread.
pub fn copy(from: &Path, dir: &Path, service: &str) -> Result<Copied, String> {
    if !from.join("vault.db").is_file() {
        return Err(format!("{} holds no vault", from.display()));
    }
    let to = staging(dir);
    let _ = std::fs::remove_dir_all(&to);
    copy_tree(from, &to, Path::new("")).map_err(|e| format!("{}: {e}", from.display()))?;
    // macOS asks for the login password before it gives another app's item.
    let key = match shellwing_vault::OsKeychain::named(DMG_KEYCHAIN).load() {
        Ok(Some(key)) => {
            shellwing_vault::OsKeychain::named(service).save(&key)?;
            true
        }
        _ => false,
    };
    std::fs::write(to.join(READY), b"").map_err(|e| e.to_string())?;
    Ok(Copied { key })
}

fn copy_tree(from: &Path, to: &Path, rel: &Path) -> std::io::Result<()> {
    std::fs::create_dir_all(to.join(rel))?;
    for entry in std::fs::read_dir(from.join(rel))? {
        let entry = entry?;
        let rel = rel.join(entry.file_name());
        if LEFT.iter().any(|l| rel == Path::new(l)) {
            continue;
        }
        let kind = entry.file_type()?;
        if kind.is_dir() {
            copy_tree(from, to, &rel)?;
        } else if kind.is_file() {
            std::fs::copy(from.join(&rel), to.join(&rel))?;
        }
        // A socket or a link is not copied.
    }
    Ok(())
}

/// At the start, before anything reads the folder `dir`: a whole copy made on
/// the last run takes its place, and what was there goes beside it, its
/// bookmarks kept. None: there was none.
pub fn finish(dir: &Path) -> Option<Result<(), String>> {
    let staged = staging(dir);
    if !staged.join(READY).is_file() {
        return None;
    }
    Some(swap(dir, &staged).map_err(|e| e.to_string()))
}

fn swap(dir: &Path, staged: &Path) -> std::io::Result<()> {
    let old = before(dir);
    let _ = std::fs::remove_dir_all(&old);
    if dir.exists() {
        std::fs::rename(dir, &old)?;
    }
    std::fs::rename(staged, dir)?;
    std::fs::remove_file(dir.join(READY))?;
    // The folders given to this build stay given.
    let access = Path::new("state").join("access");
    if old.join(&access).is_file() {
        std::fs::create_dir_all(dir.join("state"))?;
        std::fs::copy(old.join(&access), dir.join(&access))?;
    }
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_copy_takes_the_place_of_the_folder_at_the_next_start() {
        let root = std::env::temp_dir().join(format!("shellwing-move-in-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&root);
        let dmg = root.join("dmg");
        let dir = root.join("store").join("shellwing");
        for (f, text) in [
            ("vault.db", "dmg vault"),
            ("hosts.toml", "dmg hosts"),
            ("state/ai.json", "{}"),
            ("state/access", "dmg's bookmarks"),
            ("logs/a.log", "big"),
        ] {
            let p = dmg.join(f);
            std::fs::create_dir_all(p.parent().expect("a folder")).expect("folder");
            std::fs::write(p, text).expect("write");
        }
        std::fs::create_dir_all(dir.join("state")).expect("folder");
        std::fs::write(dir.join("vault.db"), "store vault").expect("write");
        std::fs::write(dir.join("state/access"), "store's bookmarks").expect("write");

        // Nothing staged: nothing done.
        assert_eq!(finish(&dir), None);
        copy_tree(&dmg, &staging(&dir), Path::new("")).expect("copy");
        assert_eq!(finish(&dir), None, "not whole until marked");
        std::fs::write(staging(&dir).join(READY), b"").expect("mark");
        assert_eq!(finish(&dir), Some(Ok(())));

        let read = |p: &Path| std::fs::read_to_string(p).expect("read");
        assert_eq!(read(&dir.join("vault.db")), "dmg vault");
        assert_eq!(read(&dir.join("hosts.toml")), "dmg hosts");
        assert_eq!(read(&dir.join("state/access")), "store's bookmarks");
        assert!(!dir.join("logs").exists(), "logs stay where they are");
        assert!(!dir.join(READY).exists());
        assert_eq!(read(&before(&dir).join("vault.db")), "store vault");
        assert!(!staging(&dir).exists());
        let _ = std::fs::remove_dir_all(&root);
    }
}
