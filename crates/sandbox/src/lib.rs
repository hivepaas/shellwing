//! The App Sandbox, which the Mac App Store's shellwing runs in
//! (docs/design/app-store.md). There, shellwing reads and writes its own
//! container, and what the person gave it: a folder chosen in an open panel
//! ([`ask_folder`]), kept as a security-scoped bookmark ([`bookmark`]) and
//! reached again on the next runs ([`open_bookmark`]). Taken from packwing's
//! `packwing-sandbox`.
//!
//! Outside the sandbox (every other build, and every other system) nothing is
//! asked: [`active`] is false, [`home`] is `$HOME`, and everything can be read
//! and written as the person can.

use std::path::{Path, PathBuf};

use futures_channel::oneshot;

#[cfg(target_os = "macos")]
mod macos;

/// shellwing runs in the App Sandbox.
pub fn active() -> bool {
    cfg!(target_os = "macos") && std::env::var_os("APP_SANDBOX_CONTAINER_ID").is_some()
}

/// The person's home, where `~/.ssh` is: in the sandbox, `$HOME` is the
/// container's, and this is the one the user database gives.
pub fn home() -> Option<PathBuf> {
    #[cfg(target_os = "macos")]
    if active()
        && let Some(home) = macos::home()
    {
        return Some(home);
    }
    std::env::home_dir()
}

/// What the sandbox lets shellwing do with a folder.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Need {
    /// List it and read what is in it.
    Read,
    /// Make, change and remove what is in it, and read it.
    Write,
}

/// Whether the sandbox lets shellwing do `need` with `path`; true outside it.
pub fn allows(path: &Path, need: Need) -> bool {
    if !active() {
        return true;
    }
    #[cfg(target_os = "macos")]
    {
        macos::allows(path, need)
    }
    #[cfg(not(target_os = "macos"))]
    {
        let _ = (path, need);
        true
    }
}

/// A security-scoped bookmark of `path`, which shellwing can reach now: what
/// gives it back on a later run.
pub fn bookmark(path: &Path) -> Result<Vec<u8>, String> {
    #[cfg(target_os = "macos")]
    {
        macos::bookmark(path)
    }
    #[cfg(not(target_os = "macos"))]
    {
        let _ = path;
        Err("no sandbox here".to_owned())
    }
}

/// What a bookmark gives back.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Opened {
    /// Where it is now: it may have moved, or been renamed.
    pub path: PathBuf,
    /// The bookmark should be made again, from `path`.
    pub stale: bool,
}

/// Reaches what `data` is a bookmark of, for as long as shellwing runs.
pub fn open_bookmark(data: &[u8]) -> Result<Opened, String> {
    #[cfg(target_os = "macos")]
    {
        macos::open_bookmark(data)
    }
    #[cfg(not(target_os = "macos"))]
    {
        let _ = data;
        Err("no sandbox here".to_owned())
    }
}

/// Asks the person, in an open panel on `at`, for a folder: `message` says
/// why, `prompt` is its button. The folder chosen, which shellwing can reach
/// while it runs; none if the panel was cancelled, or cannot be shown. Call it
/// on the window's thread.
pub fn ask_folder(at: &Path, message: &str, prompt: &str) -> oneshot::Receiver<Option<PathBuf>> {
    let (answer, answered) = oneshot::channel();
    #[cfg(target_os = "macos")]
    macos::ask_folder(at, message, prompt, answer);
    #[cfg(not(target_os = "macos"))]
    {
        let _ = (at, message, prompt);
        let _ = answer.send(None);
    }
    answered
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn outside_the_sandbox_everything_is_allowed() {
        if active() {
            return;
        }
        assert!(allows(Path::new("/"), Need::Write));
        assert_eq!(home(), std::env::home_dir());
    }
}
