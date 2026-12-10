# gpui-pre-macos, taken in

GPUI's macOS platform, as published on crates.io, with an `app-store` feature
for the Mac App Store's build (docs/design/app-store.md).

- **Upstream:** `gpui-pre-macos` 0.3.9 on crates.io, Zed's `gpui_macos` crate
  (gpui-pre snapshot of zed@93d7456), <https://github.com/zed-industries/zed>
  (`crates/gpui_macos`). License: Apache-2.0 (`LICENSE-APACHE`).
- **As published:** `scripts/upstream_diff.sh gpui-pre-macos 0.3.9 vendor/gpui-pre-macos`
  shows everything shellwing changed in `src/`. packwing takes in the same
  crate with the same changes (its `vendor/gpui-pre-macos`).
- **How it is used:** the workspace's `Cargo.toml` puts it in place of the
  crates.io one (`[patch.crates-io]`) and keeps it out of the workspace
  (`exclude = ["vendor"]`). Its `Cargo.toml` allows its warnings, which are
  upstream's.
- **Finding the changes:** each is marked `// shellwing:`;
  `grep -rn "shellwing:" vendor/gpui-pre-macos/src`.

## Changes

All of them are behind the `app-store` feature, which shellwing's own
`app-store` feature turns on; every other build is as published. They leave out
what AppKit keeps private, as the Mac App Store refuses apps that use it (App
Review Guideline 2.5.1):

| Private, as published | In the store's build |
| --- | --- |
| `_opaqueRectForWindowMoveWhenInTitlebar`, overridden on GPUI's view: a window whose app owns the titlebar's drag (`app_owns_titlebar_drag`) | not overridden: AppKit drags the window, as it does for every window shellwing opens, none of which asks to own it |
| `_windowRestorationOptions`, overridden on GPUI's unarchiver (and the class `NSWindowRestorationOptions`): a restored window goes back to its Space on macOS 15+ | not overridden: shellwing restores no window through AppKit |
| `-[NSWindow _zoomFill:]`, the titlebar's double-click set to Fill | `zoom:` |
| `+[NSCursor _windowResizeNorthWestSouthEastCursor]` and `…NorthEastSouthWest…` | `+[NSCursor frameResizeCursorFromPosition:inDirections:]` (macOS 15), the arrow before |

## Taking in a newer upstream

1. Replace the folder with the new crate as published (from
   `~/.cargo/registry/src/*/gpui-pre-macos-<version>`, or
   `https://static.crates.io/crates/gpui-pre-macos/gpui-pre-macos-<version>.crate`;
   without `.cargo-ok` and `Cargo.lock`), and commit that alone.
2. Make each change again where its `shellwing:` comment was, look for any
   private selector the new version adds (`nm` on the store's program, as
   `scripts/package_macos_appstore.sh` will), and update this file.
3. Keep its version the one `gpui-pre` (the workspace's `gpui`) wants:
   `[patch.crates-io]` only replaces the same version.
