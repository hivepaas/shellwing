//! The icons a host's tile can show, as the desktop's host list has them:
//! the core's set (`shellwing_core::host_icons`), for the phones to draw
//! from the same SVGs, and what each host was seen running.

use crate::Shellwing;
use shellwing_core::host_icons::{self, Face, HostIcon};

/// Which of the app's sets an icon is in: the editor lists them apart.
#[derive(Clone, Copy, Debug, PartialEq, Eq, uniffi::Enum)]
pub enum IconSet {
    System,
    Cloud,
    Theme,
}

/// An icon, as a phone draws it.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct HostIconRow {
    /// What hosts.toml names it by, and its image's name in the app.
    pub id: String,
    /// In the app's language.
    pub label: String,
    pub set: IconSet,
    /// The mark's or name's own color, where it reads on the tile's ground
    /// it was asked for; None: the tile's.
    pub color: Option<u32>,
    /// A name set in the tile instead of an image (`AWS`).
    pub text: Option<String>,
}

fn row(icon: &HostIcon, set: IconSet, ground: u32) -> HostIconRow {
    let (text, reads): (_, fn(u32, u32) -> bool) = match &icon.face {
        Face::Name(t) => (Some(t.to_string()), host_icons::name_reads_on),
        Face::Mark(_) => (None, host_icons::reads_on),
        // Drawn in strokes, in the tile's color.
        Face::Glyph(_) => (None, |_, _| false),
    };
    HostIconRow {
        id: icon.id.to_string(),
        label: host_icons::label(icon),
        set,
        color: icon.color.filter(|c| reads(*c, ground)),
        text,
    }
}

/// The app's icons, systems', providers' then themes', their colors those
/// that read on a tile of `ground` (`0xrrggbb`).
#[uniffi::export]
pub fn host_icons(ground: u32) -> Vec<HostIconRow> {
    let set = |icons: &'static [HostIcon], set| icons.iter().map(move |i| row(i, set, ground));
    set(host_icons::SYSTEMS, IconSet::System)
        .chain(set(host_icons::CLOUDS, IconSet::Cloud))
        .chain(set(host_icons::THEMES, IconSet::Theme))
        .collect()
}

/// A tile's two letters, for a host with no icon: `db-primary` is DP.
#[uniffi::export]
pub fn host_initials(name: String) -> String {
    host_icons::initials(&name)
}

/// What a host was seen running, once it was asked.
#[derive(Clone, Debug, PartialEq, uniffi::Record)]
pub struct SystemSeenRow {
    /// The system's icon; None: the host would not say.
    pub system: Option<String>,
}

#[uniffi::export]
impl Shellwing {
    /// What the host opened by `spec` was seen running; None: not asked yet.
    pub fn system_seen(&self, spec: String) -> Option<SystemSeenRow> {
        self.store.systems().get(&spec).map(|s| SystemSeenRow {
            system: s
                .system
                .as_deref()
                .and_then(host_icons::find)
                .map(|i| i.id.to_string()),
        })
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn marks_keep_their_color_where_it_reads() {
        // The phones' tile ground: dark.
        let all = host_icons(0x2f3641);
        let get = |id: &str| all.iter().find(|i| i.id == id).expect(id);
        assert_eq!(get("ubuntu").color, Some(0xe95420));
        assert_eq!(get("ubuntu").set, IconSet::System);
        // CentOS's dark blue does not read on it: the tile's color.
        assert_eq!(get("centos").color, None);
        assert_eq!(get("aws").text.as_deref(), Some("AWS"));
        assert_eq!(get("aws").set, IconSet::Cloud);
        assert_eq!(get("database").set, IconSet::Theme);
        assert_eq!(get("database").color, None);
        assert_eq!(host_initials("db-primary".into()), "DP");
    }
}
