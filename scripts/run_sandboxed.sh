#!/bin/bash
#
# Runs the Mac App Store's build of shellwing in the App Sandbox, as it will run
# from the store (docs/design/app-store.md): a debug build with the app-store
# feature, in a bundle signed ad hoc with packaging/macos/app-store.entitlements'
# sandbox entitlements. Its bundle id is com.hivepaas.shellwing.sandbox-dev, so
# its container (~/Library/Containers/com.hivepaas.shellwing.sandbox-dev) is
# neither the store's nor the DMG's folder.
#
#   scripts/run_sandboxed.sh [ARG…]
#
# The arguments go to shellwing, as `shellwing ARG…` takes them. An app signed
# ad hoc may not have the keychain group, iCloud or pushes, which a profile
# allows: they are left out here, so sync through iCloud does not run. A bookmark
# kept by one build may not open in the next: each ad hoc signature is another
# app to macOS.
#
# AI clients reach it as they would the store's: its program,
# target/sandbox/shellwing.app/Contents/MacOS/shellwing mcp, starts in the same
# sandbox.

set -euo pipefail

ROOT="$(git rev-parse --show-toplevel)"
cd "$ROOT"
[ "$(uname -s)" = Darwin ] || { echo "the App Sandbox is macOS's" >&2; exit 1; }

cargo build -p shellwing --features app-store
APP="target/sandbox/shellwing.app"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS"
cp target/debug/shellwing "$APP/Contents/MacOS/shellwing"
sed -e "s/@VERSION@/0.0.0/g" \
	-e "s|<string>com.hivepaas.shellwing</string>|<string>com.hivepaas.shellwing.sandbox-dev</string>|" \
	packaging/macos/Info.plist >"$APP/Contents/Info.plist"

# The sandbox's entitlements alone: the others need a provisioning profile.
ENT="target/sandbox/sandbox-dev.entitlements"
cp packaging/macos/app-store.entitlements "$ENT"
for key in $(/usr/libexec/PlistBuddy -c Print "$ENT" | sed -n 's/^    \([^ ]*\) = .*/\1/p'); do
	case "$key" in
	com.apple.security.*) ;;
	*) /usr/libexec/PlistBuddy -c "Delete :$key" "$ENT" ;;
	esac
done
codesign --force --sign - --entitlements "$ENT" "$APP"

echo "shellwing's messages: target/sandbox/shellwing.log" >&2
open -n --stdout target/sandbox/shellwing.log --stderr target/sandbox/shellwing.log \
	-a "$PWD/$APP" --args "$@"
