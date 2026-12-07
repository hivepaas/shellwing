//! Keeping the shell on the host. A phone loses its connections in the
//! background (iOS suspends the app, Android's network moves on), and a
//! connection made again opens a new shell: what ran in the old one is
//! gone. In tmux (or screen, zellij) on the host, a connection made again
//! finds the same shell, its programs still running.
//!
//! A session's bar suggests it where its host does not keep the shell, and
//! says how to install tmux on the host's system; the suggestion is marked
//! once a connection was lost. A host of one's own takes tmux in a tap: its
//! *Run after connecting*, from the next connection on.

use std::sync::Arc;

use shellwing_i18n::tr;

use crate::session::MobileSession;
use crate::{MobileError, Shellwing};

/// What a host runs after connecting to keep its shell: tmux's session
/// `shellwing`, made or joined; nothing where tmux is not.
pub(crate) const TMUX: &str = "command -v tmux >/dev/null && tmux new -A -s shellwing";

/// The programs that keep a shell on the host, as a command runs them.
const KEEPERS: &[&str] = &["tmux", "screen", "zellij", "byobu", "abduco", "dtach"];

/// How tmux is installed: the systems (as their host icons name them) and
/// the command. The first lines are said when the host's system is not
/// known; the rest only to a host that runs one.
const INSTALLS: &[(&str, &str, &[&str])] = &[
    (
        "Debian, Ubuntu",
        "sudo apt install tmux",
        &[
            "debian",
            "ubuntu",
            "kali",
            "mint",
            "raspberry-pi",
            "proxmox",
        ],
    ),
    (
        "Fedora, RHEL, Rocky, Alma",
        "sudo dnf install tmux",
        &["fedora", "redhat", "rocky", "alma", "centos"],
    ),
    ("Alpine", "sudo apk add tmux", &["alpine"]),
    ("Arch", "sudo pacman -S tmux", &["arch"]),
    ("openSUSE", "sudo zypper install tmux", &["opensuse"]),
    ("macOS", "brew install tmux", &["macos"]),
    ("FreeBSD", "sudo pkg install tmux", &["freebsd"]),
    ("NixOS", "nix-env -iA nixos.tmux", &["nixos"]),
    ("OpenWrt", "opkg install tmux", &["openwrt"]),
];

/// How many of [`INSTALLS`] are said when the host's system is not known.
const COMMON_INSTALLS: usize = 7;

/// A way to install tmux.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct InstallLine {
    /// The systems it is for: "Debian, Ubuntu".
    pub systems: String,
    pub command: String,
}

/// Another program that keeps the shell, and what to run after connecting
/// for it.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct OtherKeeper {
    pub name: String,
    pub command: String,
}

/// Keeping the shell on a session's host, suggested.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct KeepShell {
    /// A connection was lost since the suggestion was last read: it is
    /// marked.
    pub lost: bool,
    /// The host is one of one's own, running nothing after connecting: it
    /// takes tmux in a tap (`Shellwing::keep_shell_on`).
    pub can_turn_on: bool,
    /// The host runs a command after connecting already: tmux would go in
    /// its editor, with it.
    pub runs_a_command: bool,
    /// How to install tmux: on the host's system alone, when it is known.
    pub installs: Vec<InstallLine>,
    /// The host's system is known: [`Self::installs`] is its line alone.
    pub system_known: bool,
    pub others: Vec<OtherKeeper>,
}

/// What a host runs after connecting to keep its shell in tmux.
#[uniffi::export]
pub fn keep_shell_command() -> String {
    TMUX.to_string()
}

/// Whether `run`, typed after connecting, keeps the shell on the host.
pub(crate) fn keeps_shell(run: Option<&str>) -> bool {
    run.is_some_and(|r| {
        r.split(|c: char| !(c.is_ascii_alphanumeric() || c == '-' || c == '_'))
            .any(|w| KEEPERS.contains(&w))
    })
}

/// Whether keeping the shell is suggested to a host running `system`:
/// not to Windows, where there is no tmux.
pub(crate) fn suggested_for(system: Option<&str>) -> bool {
    system != Some("windows")
}

/// How to install tmux on `system`: its line, else the common ones. True
/// when it was the system's.
pub(crate) fn installs(system: Option<&str>) -> (Vec<InstallLine>, bool) {
    let line = |&(systems, command, _): &(&str, &str, &[&str])| InstallLine {
        systems: systems.to_string(),
        command: command.to_string(),
    };
    match system.and_then(|s| INSTALLS.iter().find(|(_, _, ids)| ids.contains(&s))) {
        Some(found) => (vec![line(found)], true),
        None => (
            INSTALLS[..COMMON_INSTALLS].iter().map(line).collect(),
            false,
        ),
    }
}

pub(crate) fn others() -> Vec<OtherKeeper> {
    [
        ("screen", "screen -dRR shellwing"),
        ("zellij", "zellij attach -c shellwing"),
    ]
    .into_iter()
    .map(|(name, command)| OtherKeeper {
        name: name.to_string(),
        command: command.to_string(),
    })
    .collect()
}

#[uniffi::export]
impl Shellwing {
    /// Keeps `session`'s host's shell in tmux: its *Run after connecting*,
    /// from the next connection on. The shell there now is left as it is.
    pub fn keep_shell_on(&self, session: Arc<MobileSession>) -> Result<(), MobileError> {
        let not_yours = || MobileError::Failed(tr!("This host is not one of yours to change."));
        let name = session.entry().ok_or_else(not_yours)?;
        let hosts = self.store.hosts().map_err(MobileError::of)?;
        let mut host = hosts
            .find(&name)
            .filter(|h| h.collection.is_none())
            .cloned()
            .ok_or_else(not_yours)?;
        if host.run.as_deref().is_some_and(|r| !r.trim().is_empty()) {
            return Err(MobileError::Failed(tr!(
                "This host runs a command after connecting: add tmux to it in the host's settings."
            )));
        }
        host.run = Some(TMUX.to_string());
        self.store.save_host(&host).map_err(MobileError::of)?;
        session.set_run(Some(TMUX.to_string()));
        Ok(())
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_command_keeps_the_shell_when_it_runs_a_keeper() {
        assert!(keeps_shell(Some(TMUX)));
        assert!(keeps_shell(Some("cd ~/app && tmux attach")));
        assert!(keeps_shell(Some("screen -dRR main")));
        assert!(keeps_shell(Some("zellij attach -c x")));
        assert!(keeps_shell(Some("/usr/bin/tmux new -A")));
        assert!(!keeps_shell(None));
        assert!(!keeps_shell(Some("cd ~/apps && ls")));
        assert!(!keeps_shell(Some("tmuxinator start")), "a word of its own");
        assert!(!keeps_shell(Some("echo screenshot")));
    }

    #[test]
    fn tmux_is_installed_as_the_hosts_system_does() {
        let (lines, known) = installs(Some("ubuntu"));
        assert!(known);
        assert_eq!(lines.len(), 1);
        assert_eq!(lines[0].command, "sudo apt install tmux");
        let (lines, known) = installs(Some("rocky"));
        assert!(known && lines[0].command.starts_with("sudo dnf"));
        let (lines, known) = installs(Some("nixos"));
        assert!(known && lines[0].command.starts_with("nix-env"));

        let (lines, known) = installs(None);
        assert!(!known);
        assert_eq!(lines.len(), COMMON_INSTALLS);
        let (_, known) = installs(Some("linux"));
        assert!(!known, "a kernel says no package manager");

        assert!(suggested_for(Some("linux")) && suggested_for(None));
        assert!(!suggested_for(Some("windows")));
    }
}
