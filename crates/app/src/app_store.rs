//! The Mac App Store's build (the `app-store` feature,
//! docs/design/app-store.md): shellwing in the App Sandbox. What differs from
//! the other builds asks [`BUILD`].

/// Whether this is the Mac App Store's build.
pub const BUILD: bool = cfg!(feature = "app-store");

/// What a feature the App Store's build leaves out says, with its name.
pub fn not_here(what: &str) -> String {
    shellwing_i18n::tr!("{what} is not in the App Store's shellwing.", what = what)
}

/// What opening a local terminal says in the App Store's build: a shell in
/// the sandbox would not see this computer's files.
pub fn no_local_terminal() -> String {
    not_here(&shellwing_i18n::tr!("The local terminal"))
}

/// Makes `$HOME` and `$TMPDIR` the sandbox's container, as the rest of
/// shellwing reads them (the config directory, the MCP socket). The app has
/// them so when macOS starts it, but `shellwing mcp`, started by an AI client,
/// is in the same sandbox with the client's own: it would look for the socket
/// where the app cannot listen. First thing in `main`, before any thread.
#[cfg(all(feature = "app-store", target_os = "macos"))]
#[allow(unsafe_code)]
pub fn use_the_container() {
    let home = objc2_foundation::NSHomeDirectory().to_string();
    let temp = objc2_foundation::NSTemporaryDirectory().to_string();
    // SAFETY: called first in `main`, while no other thread reads the
    // environment.
    unsafe {
        std::env::set_var("HOME", home);
        std::env::set_var("TMPDIR", temp);
    }
}

#[cfg(not(all(feature = "app-store", target_os = "macos")))]
pub fn use_the_container() {}
