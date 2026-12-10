//! What the App Sandbox lets shellwing reach, in the Mac App Store's build
//! (docs/design/app-store.md), and asking the person for the rest
//! (shellwing-sandbox): `~/.ssh`, Downloads. A folder is asked for in an open
//! panel on it ([`ensure`]), and kept as a security-scoped bookmark in
//! `state/access`, beside the settings, to be reached again as shellwing
//! starts. Taken from packwing's `access.rs`.
//!
//! Outside the sandbox nothing is asked or kept, and everything here lets
//! everything through.

use std::path::{Path, PathBuf};

use base64::Engine as _;
use base64::engine::general_purpose::STANDARD;
use gpui::{App, AsyncApp, Task};
pub use shellwing_sandbox::Need;

/// What shellwing was given, and keeps.
#[derive(Clone, Debug, Default)]
pub struct Access {
    grants: Vec<Grant>,
    /// Where they are kept; none outside the sandbox.
    file: Option<PathBuf>,
    /// Nothing was kept before: shellwing's first start in the sandbox.
    first: bool,
}

impl gpui::Global for Access {}

#[derive(Clone, Debug, PartialEq, Eq)]
struct Grant {
    path: PathBuf,
    bookmark: Vec<u8>,
}

/// Whether shellwing runs in the sandbox, which asks.
pub fn asks() -> bool {
    shellwing_sandbox::active()
}

/// Whether shellwing can do `need` with `path` now.
pub fn allows(path: &Path, need: Need) -> bool {
    shellwing_sandbox::allows(path, need)
}

/// `~/.ssh`, in the person's home (not the container's).
pub fn ssh_dir() -> Option<PathBuf> {
    shellwing_sandbox::home().map(|h| h.join(".ssh"))
}

/// The person's Downloads: in the sandbox, not the container's.
pub fn downloads() -> Option<PathBuf> {
    if asks() {
        return Some(shellwing_sandbox::home()?.join("Downloads"));
    }
    dirs::download_dir()
}

/// What the open panel says when it asks for Downloads.
pub fn downloads_message() -> String {
    shellwing_i18n::tr!("shellwing saves the files you download from your hosts in this folder.")
}

impl Access {
    /// What was kept in the config directory `dir`, reached again; nothing
    /// outside the sandbox.
    pub fn load(dir: &Path) -> Access {
        if !asks() {
            return Access::default();
        }
        let file = dir.join("state").join("access");
        let text = std::fs::read_to_string(&file).ok();
        let mut access = Access {
            grants: Vec::new(),
            first: text.is_none(),
            file: Some(file),
        };
        let mut changed = false;
        for kept in parse(text.as_deref().unwrap_or_default()) {
            match shellwing_sandbox::open_bookmark(&kept.bookmark) {
                Ok(opened) => {
                    let bookmark = if opened.stale || opened.path != kept.path {
                        changed = true;
                        shellwing_sandbox::bookmark(&opened.path).unwrap_or(kept.bookmark)
                    } else {
                        kept.bookmark
                    };
                    access.grants.push(Grant {
                        path: opened.path,
                        bookmark,
                    });
                }
                // Gone, or the person's to give again.
                Err(e) => {
                    eprintln!(
                        "shellwing: {} is no longer reached: {e}",
                        kept.path.display()
                    );
                    changed = true;
                }
            }
        }
        // Written once, so that the first start is known as past.
        if changed || access.first {
            access.save();
        }
        access
    }

    /// Whether this is shellwing's first start in the sandbox.
    pub fn first_start(&self) -> bool {
        self.first
    }

    /// Keeps `path`, which shellwing can reach now, for the next runs.
    fn keep(&mut self, path: &Path) {
        if self.file.is_none() || self.grants.iter().any(|g| g.path == path) {
            return;
        }
        let bookmark = match shellwing_sandbox::bookmark(path) {
            Ok(b) => b,
            Err(e) => {
                eprintln!("shellwing: cannot keep {}: {e}", path.display());
                return;
            }
        };
        self.grants.push(Grant {
            path: path.to_path_buf(),
            bookmark,
        });
        self.save();
    }

    /// Stops keeping `path`: from the next start, it is asked for again.
    fn forget(&mut self, path: &Path) {
        self.grants.retain(|g| !g.path.starts_with(path));
        self.save();
    }

    fn save(&self) {
        let Some(file) = &self.file else {
            return;
        };
        let written = file
            .parent()
            .map_or(Ok(()), std::fs::create_dir_all)
            .and_then(|()| std::fs::write(file, text(&self.grants)));
        if let Err(e) = written {
            eprintln!("shellwing: cannot keep what it was given: {e}");
        }
    }
}

/// A line a grant: its bookmark in base64, and its path last, as it may hold
/// anything but a line's end.
fn text(grants: &[Grant]) -> String {
    let mut text = String::new();
    for g in grants {
        let path = g.path.to_string_lossy();
        if path.contains('\n') {
            continue;
        }
        text.push_str(&format!("{}\t{path}\n", STANDARD.encode(&g.bookmark)));
    }
    text
}

fn parse(text: &str) -> Vec<Grant> {
    text.lines()
        .filter_map(|line| {
            let (bookmark, path) = line.split_once('\t')?;
            Some(Grant {
                bookmark: STANDARD.decode(bookmark).ok()?,
                path: PathBuf::from(path),
            })
        })
        .collect()
}

/// Keeps `path`, which the person just chose in a panel (a folder to sync
/// or log in, a key file), for the next runs: in the sandbox only.
pub fn remember(cx: &mut App, path: &Path) {
    if asks() {
        cx.default_global::<Access>().keep(path);
    }
}

/// Stops keeping `path`; shellwing reaches it until it quits.
pub fn forget(cx: &mut App, path: &Path) {
    cx.default_global::<Access>().forget(path);
}

/// Asks for `folder`, for `need`, in an open panel on it, `message` saying
/// why: what the person chooses is kept. True once shellwing can do `need`
/// with it; false if the panel was cancelled, or what was chosen does not
/// hold the folder. True at once outside the sandbox, or when it is given.
pub fn ensure(folder: PathBuf, need: Need, message: String, cx: &mut App) -> Task<bool> {
    cx.spawn(async move |cx: &mut AsyncApp| {
        if allows(&folder, need) {
            return true;
        }
        let prompt = shellwing_i18n::tr!("Allow");
        let answered = cx.update(|_| shellwing_sandbox::ask_folder(&folder, &message, &prompt));
        let Some(chosen) = answered.await.ok().flatten() else {
            return false;
        };
        cx.update(|cx| cx.default_global::<Access>().keep(&chosen));
        allows(&folder, need)
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn grants_are_kept_as_lines() {
        let grants = vec![
            Grant {
                path: PathBuf::from("/Users/me/.ssh"),
                bookmark: vec![1, 2, 3],
            },
            Grant {
                path: PathBuf::from("/Users/me/Down loads"),
                bookmark: vec![255],
            },
        ];
        assert_eq!(parse(&text(&grants)), grants);
        // A path that would break the lines is not kept.
        let odd = vec![Grant {
            path: PathBuf::from("/a\nb"),
            bookmark: vec![1],
        }];
        assert_eq!(text(&odd), "");
    }

    #[test]
    fn outside_the_sandbox_nothing_is_kept() {
        if asks() {
            return;
        }
        let dir = std::env::temp_dir().join(format!("shellwing-access-{}", std::process::id()));
        let access = Access::load(&dir);
        assert!(!access.first_start());
        assert!(!dir.join("state").join("access").exists());
    }
}
