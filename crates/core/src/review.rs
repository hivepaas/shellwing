//! When to ask the person to rate shellwing in the App Store: after they have
//! used it a while, as a session ends well, and once a version at most. The
//! App Store's own prompt asks (StoreKit's `requestReview`), and may still show
//! nothing: it keeps to three times a year by itself. What is counted stays on
//! this device (`state/review.json`), and nothing is sent anywhere.
//!
//! A session ends well when it connected and was closed as it stood, or its
//! shell ended (`exit`): not one that failed, or whose connection was lost.

use shellwing_config::{ReviewState, Store};

/// Sessions that ended well before shellwing asks.
pub const SESSIONS: u32 = 5;
/// The different days they ended on.
pub const DAYS: usize = 3;
/// Days since the first of them.
pub const SINCE_FIRST_DAYS: u64 = 5;
/// Days between two asks, in different versions.
pub const AGAIN_DAYS: u64 = 120;

const DAY: u64 = 24 * 60 * 60;

/// This build's version, as the App Store knows it (`1.0.1`).
pub const VERSION: &str = env!("CARGO_PKG_VERSION");

/// One more session ended well, at `now` (seconds since 1970).
pub fn count(state: &mut ReviewState, now: u64) {
    state.first.get_or_insert(now);
    state.sessions = state.sessions.saturating_add(1);
    let day = now / DAY;
    if !state.days.contains(&day) {
        state.days.push(day);
        // The latest few are all it needs.
        let extra = state.days.len().saturating_sub(DAYS);
        state.days.drain(..extra);
    }
}

/// Whether to ask now, in `version`.
pub fn due(state: &ReviewState, now: u64, version: &str) -> bool {
    let Some(first) = state.first else {
        return false;
    };
    let asked_here = state.asked_version.as_deref() == Some(version);
    let asked_lately = state
        .asked_at
        .is_some_and(|at| now.saturating_sub(at) < AGAIN_DAYS * DAY);
    state.sessions >= SESSIONS
        && state.days.len() >= DAYS
        && now.saturating_sub(first) >= SINCE_FIRST_DAYS * DAY
        && !asked_here
        && !asked_lately
}

/// Asked in `version`, at `now`.
pub fn asked(state: &mut ReviewState, now: u64, version: &str) {
    state.asked_version = Some(version.to_owned());
    state.asked_at = Some(now);
}

/// A session ended well (counted once, when `count`): true when now is the
/// moment to ask for a rating, which is then taken as asked.
pub fn ended_well(store: &Store, count_it: bool) -> bool {
    let now = std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .map_or(0, |d| d.as_secs());
    let mut state = store.review_state();
    if count_it {
        count(&mut state, now);
    }
    let ask = due(&state, now, VERSION);
    if ask {
        asked(&mut state, now, VERSION);
    }
    if count_it || ask {
        // One that cannot be written loses a count, no more.
        let _ = store.save_review_state(&state);
    }
    ask
}

#[cfg(test)]
mod tests {
    use super::*;

    const START: u64 = 1_780_000_000;

    /// `n` sessions, one on each of `n` days from START.
    fn used(n: u64) -> ReviewState {
        let mut s = ReviewState::default();
        for d in 0..n {
            count(&mut s, START + d * DAY);
        }
        s
    }

    #[test]
    fn nothing_used_is_never_due() {
        assert!(!due(&ReviewState::default(), START, "1.0.0"));
    }

    #[test]
    fn five_sessions_on_three_days_five_days_on_are_due() {
        let mut s = ReviewState::default();
        for at in [0, 1, 1, 2, 2] {
            count(&mut s, START + at * DAY);
        }
        assert_eq!(s.sessions, 5);
        assert!(!due(&s, START + 4 * DAY, "1.0.0"), "four days on");
        assert!(due(&s, START + 5 * DAY, "1.0.0"));
    }

    #[test]
    fn fewer_sessions_are_not_due() {
        let s = used(4);
        assert!(!due(&s, START + 30 * DAY, "1.0.0"));
    }

    #[test]
    fn sessions_on_fewer_days_are_not_due() {
        let mut s = ReviewState::default();
        for at in [0, 0, 0, 1, 1, 1] {
            count(&mut s, START + at * DAY);
        }
        assert!(!due(&s, START + 30 * DAY, "1.0.0"));
        count(&mut s, START + 9 * DAY);
        assert!(due(&s, START + 30 * DAY, "1.0.0"));
    }

    #[test]
    fn only_the_latest_days_are_kept() {
        let s = used(10);
        assert_eq!(s.days.len(), DAYS);
        assert_eq!(s.days.last(), Some(&((START + 9 * DAY) / DAY)));
    }

    #[test]
    fn once_a_version_and_not_again_for_a_while() {
        let mut s = used(5);
        let now = START + 10 * DAY;
        assert!(due(&s, now, "1.0.0"));
        asked(&mut s, now, "1.0.0");
        assert!(!due(&s, now + 365 * DAY, "1.0.0"), "the same version");
        assert!(!due(&s, now + 30 * DAY, "1.0.1"), "too soon");
        assert!(due(&s, now + AGAIN_DAYS * DAY, "1.0.1"));
    }

    #[test]
    fn the_store_keeps_it() {
        let dir = std::env::temp_dir().join(format!("shellwing-review-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        let store = Store::new(&dir);
        let mut s = used(5);
        s.first = Some(0);
        store.save_review_state(&s).expect("saved");
        assert!(ended_well(&store, false), "due");
        let kept = store.review_state();
        assert_eq!(kept.asked_version.as_deref(), Some(VERSION));
        assert!(!ended_well(&store, true), "asked already");
        assert_eq!(store.review_state().sessions, 6);
        let _ = std::fs::remove_dir_all(&dir);
    }
}
