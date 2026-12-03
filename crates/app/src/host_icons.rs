//! The icons a host's tile can show: the core's set
//! ([`shellwing_core::host_icons`]), shared with the phones; drawn from the
//! app's assets.

pub use shellwing_core::host_icons::*;

#[cfg(test)]
mod tests {
    use super::*;

    /// Every icon a host can name, or be seen running, is drawn into the app.
    #[test]
    fn every_icon_is_in_the_binary() {
        for icon in SYSTEMS.iter().chain(CLOUDS).chain(THEMES) {
            if let Some(path) = icon.path() {
                assert!(
                    crate::ICONS.iter().any(|(p, _)| *p == path),
                    "{path} is not among the app's icons"
                );
            }
        }
    }
}
