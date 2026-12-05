//! iCloud on macOS: the app's zone in the person's CloudKit private database
//! (docs/design/sync.md, iCloud), as the iPhone's `CloudKitStore.swift`
//! reaches it, for [`shellwing_remote::icloud`].
//!
//! Only a build signed with the container's entitlement may ask CloudKit
//! anything (a Developer ID build with its profile): CloudKit stops a process
//! that asks for a container it is not entitled to, so [`store`] gives none
//! without it.

#[cfg(target_os = "macos")]
mod mac;

#[cfg(target_os = "macos")]
pub use mac::{CONTAINER, MacCloudKit, entitled};

/// The store to give [`shellwing_remote::icloud::set_platform_store`]: on a
/// Mac build entitled to the container, else none. Called before the app
/// runs: it readies the app for iCloud's pushes.
#[cfg(target_os = "macos")]
pub fn store() -> Option<std::sync::Arc<dyn shellwing_remote::icloud::CloudStore>> {
    entitled().then(|| {
        mac::hear_pushes();
        std::sync::Arc::new(MacCloudKit) as _
    })
}
