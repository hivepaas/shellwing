#!/bin/bash
#
# Packages shellwing for the Mac App Store (docs/design/app-store.md,
# docs/releasing.md > The Mac App Store): one shellwing.app for Apple silicon
# and Intel, built with the app-store feature, in the App Sandbox, in an
# installer package App Store Connect takes; and, asked to, sends it there, for
# TestFlight and review. Taken from packwing's.
#
#   scripts/package_macos_appstore.sh
#
#   dist/shellwing_0.1.0_macos_appstore.pkg
#
# Unlike scripts/package_macos.sh's, this app has no updater (the App Store
# updates it) and leaves out what the sandbox forbids (the app-store feature).
# It has the store's entitlements (packaging/macos/app-store.entitlements, with
# the team and the app's id put in), its provisioning profile, and a privacy
# manifest (packaging/macos/PrivacyInfo.xcprivacy).
#
# It builds both programs (cargo, for aarch64-apple-darwin and
# x86_64-apple-darwin) unless BIN_AARCH64 and BIN_X86_64 name them, built with
# `--features app-store`. Neither may call what Apple keeps private, nor link a
# library outside the system: the script looks, and stops.
#
# Environment: ARCHES (default "aarch64 x86_64"), BUILD_NUMBER (the bundle's
# CFBundleVersion, which must grow with every upload: default the number of
# commits on HEAD), DIST (default dist). To sign for the store
# (docs/releasing.md):
#
#   MAS_APP_IDENTITY        "Apple Distribution: Name (TEAMID)"
#   MAS_INSTALLER_IDENTITY  "3rd Party Mac Developer Installer: Name (TEAMID)"
#   MAS_PROFILE             the "Mac App Store" provisioning profile's file
#
# in a keychain this user can use: MAS_KEYCHAIN, or one in the search list.
# Without them the app is signed ad hoc with the sandbox's entitlements alone
# (an ad hoc signature may not hold the keychain group, iCloud or pushes), and
# the package is not signed: enough to check what is in it, not to send it. To
# send it, UPLOAD=1, APPLE_ID (the app's id in App Store Connect) and an App
# Store Connect API key: APPLE_API_KEY_PATH, APPLE_API_KEY_ID,
# APPLE_API_ISSUER_ID.

set -euo pipefail

ROOT="$(git rev-parse --show-toplevel)"
cd "$ROOT"

VERSION="$(sed -n '/^\[workspace.package\]/,/^\[/s/^version = "\(.*\)"/\1/p' Cargo.toml)"
BUILD_NUMBER="${BUILD_NUMBER:-$(git rev-list --count HEAD)}"
ARCHES="${ARCHES:-aarch64 x86_64}"
DIST="${DIST:-dist}"
WORK="target/package-macos-appstore"
BUNDLE_ID="$(plutil -extract CFBundleIdentifier raw packaging/macos/Info.plist)"

[[ "$BUILD_NUMBER" =~ ^[0-9]+(\.[0-9]+){0,2}$ ]] ||
	{ echo "BUILD_NUMBER must be up to three numbers with dots, not $BUILD_NUMBER" >&2; exit 1; }

APP_IDENTITY="${MAS_APP_IDENTITY:-}"
KEYCHAIN=()
[ -z "${MAS_KEYCHAIN:-}" ] || KEYCHAIN=(--keychain "$MAS_KEYCHAIN")
INSTALLER_IDENTITY="${MAS_INSTALLER_IDENTITY:-}"
PROFILE="${MAS_PROFILE:-}"
TEAM=""
if [ -n "$APP_IDENTITY" ]; then
	[ -n "$INSTALLER_IDENTITY" ] && [ -f "$PROFILE" ] ||
		{ echo "MAS_APP_IDENTITY needs MAS_INSTALLER_IDENTITY and MAS_PROFILE too" >&2; exit 1; }
	TEAM="$(sed -n 's/.*(\([A-Z0-9]\{10\}\))$/\1/p' <<<"$APP_IDENTITY")"
	[ -n "$TEAM" ] || { echo "no team id at the end of $APP_IDENTITY" >&2; exit 1; }
elif [ -n "${UPLOAD:-}" ]; then
	echo "UPLOAD needs MAS_APP_IDENTITY, MAS_INSTALLER_IDENTITY and MAS_PROFILE" >&2
	exit 1
fi
if [ -n "${UPLOAD:-}" ]; then
	[ -n "${APPLE_ID:-}" ] && [ -f "${APPLE_API_KEY_PATH:-}" ] && [ -n "${APPLE_API_KEY_ID:-}" ] &&
		[ -n "${APPLE_API_ISSUER_ID:-}" ] ||
		{ echo "UPLOAD needs APPLE_ID and APPLE_API_KEY_PATH, APPLE_API_KEY_ID, APPLE_API_ISSUER_ID" >&2; exit 1; }
fi
rm -rf "$WORK"
mkdir -p "$WORK" "$DIST"

## The programs, one for each architecture, then one for both
PROGRAMS=()
for arch in $ARCHES; do
	target="$arch-apple-darwin"
	case "$arch" in
	aarch64) bin="${BIN_AARCH64:-}" ;;
	x86_64) bin="${BIN_X86_64:-}" ;;
	*) echo "no Mac App Store build for $arch" >&2; exit 1 ;;
	esac
	if [ -z "$bin" ]; then
		cargo build --release --locked -p shellwing --features app-store --target "$target"
		bin="target/$target/release/shellwing"
	fi
	[ -x "$bin" ] || { echo "no build at $bin" >&2; exit 1; }
	PROGRAMS+=("$bin")
done
lipo -create -output "$WORK/shellwing" "${PROGRAMS[@]}"
strip -x "$WORK/shellwing"
lipo -info "$WORK/shellwing"

## What the store would refuse: Apple's private frameworks and functions (the
## store's review looks for them too), a library outside the system, and a
## build that is not the store's: it would look for updates and offer what the
## sandbox forbids.
if otool -L "$WORK/shellwing" | grep -q '/PrivateFrameworks/'; then
	otool -L "$WORK/shellwing" | grep '/PrivateFrameworks/' >&2
	echo "shellwing links a private framework" >&2
	exit 1
fi
# otool names the program before each architecture's libraries: a line of its
# own, not indented.
OUTSIDE="$(otool -L "$WORK/shellwing" | grep -E '^[[:space:]]' | awk '{print $1}' |
	grep -vE '^(/usr/lib/|/System/Library/)' | sort -u || true)"
if [ -n "$OUTSIDE" ]; then
	echo "$OUTSIDE" >&2
	echo "shellwing links a library the system does not have (Homebrew's, say)" >&2
	exit 1
fi
# CoreGraphics' and SkyLight's window server calls, and CoreFoundation's
# underscored ones, are Apple's own.
PRIVATE="$(nm -u -arch all "$WORK/shellwing" | grep -E '^_(CGS|SLS|_CFX|CGSPrivate)' | sort -u || true)"
if [ -n "$PRIVATE" ]; then
	echo "$PRIVATE" >&2
	echo "shellwing calls functions Apple keeps private" >&2
	exit 1
fi
# AppKit's private methods and classes, named in the program for the
# Objective-C runtime: the selectors GPUI's macOS platform names as published
# (vendor/gpui-pre-macos/UPSTREAM.md), and the class it would declare.
PRIVATE="$(strings -a "$WORK/shellwing" |
	grep -oE '^(_opaqueRectForWindowMoveWhenInTitlebar|_windowRestorationOptions|_zoomFill:?|_windowResize[A-Za-z]*Cursor|NSWindowRestorationOptions)$' |
	sort -u || true)"
if [ -n "$PRIVATE" ]; then
	echo "$PRIVATE" >&2
	echo "shellwing names AppKit's private methods or classes" >&2
	exit 1
fi
# Only the app-store feature links StoreKit (crates/store).
otool -L "$WORK/shellwing" | grep -q '/StoreKit.framework/' ||
	{ echo "shellwing was not built with --features app-store" >&2; exit 1; }

## The icon, from the PNGs
ICONSET="$WORK/shellwing.iconset"
mkdir -p "$ICONSET"
for size in 16 32 128 256 512; do
	cp "packaging/icons/png/shellwing-$size.png" "$ICONSET/icon_${size}x${size}.png"
	cp "packaging/icons/png/shellwing-$((size * 2)).png" "$ICONSET/icon_${size}x${size}@2x.png"
done
iconutil -c icns -o "$WORK/shellwing.icns" "$ICONSET"

## shellwing.app
APP="$WORK/shellwing.app"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp "$WORK/shellwing" "$APP/Contents/MacOS/shellwing"
cp "$WORK/shellwing.icns" "$APP/Contents/Resources/shellwing.icns"
cp packaging/macos/PrivacyInfo.xcprivacy "$APP/Contents/Resources/PrivacyInfo.xcprivacy"
cp LICENSE "$APP/Contents/Resources/LICENSE.txt"
sed "s/@VERSION@/$VERSION/g" packaging/macos/Info.plist >"$APP/Contents/Info.plist"
# The store tells uploads of one version apart by their build number.
plutil -replace CFBundleVersion -string "$BUILD_NUMBER" "$APP/Contents/Info.plist"
# Export compliance, answered here rather than for each upload: shellwing
# implements standard algorithms only (SSH's AES, ChaCha20-Poly1305 and
# Ed25519, TLS through rustls, the vault's AES-GCM), and the store does not
# offer it in France, so App Store Connect asks for no documents. Offered in
# France, it would need France's declaration, and this to say YES with its
# compliance code (docs/releasing.md > The Mac App Store).
plutil -replace ITSAppUsesNonExemptEncryption -bool NO "$APP/Contents/Info.plist"
plutil -lint "$APP/Contents/Info.plist" packaging/macos/PrivacyInfo.xcprivacy

## The entitlements: for the store, the team and the app's id put in, as its
## profile has them; signed ad hoc, the sandbox's alone.
ENTITLEMENTS="$WORK/shellwing.entitlements"
if [ -n "$TEAM" ]; then
	cp "$PROFILE" "$APP/Contents/embedded.provisionprofile"
	security cms -D -i "$PROFILE" >"$WORK/profile.plist"
	PROFILE_APP="$(plutil -extract Entitlements.com\\.apple\\.application-identifier raw "$WORK/profile.plist")"
	[ "$PROFILE_APP" = "$TEAM.$BUNDLE_ID" ] ||
		{ echo "MAS_PROFILE is for $PROFILE_APP, not $TEAM.$BUNDLE_ID" >&2; exit 1; }
	sed -e "s/@TEAM@/$TEAM/g" -e "s/@BUNDLE@/$BUNDLE_ID/g" \
		packaging/macos/app-store.entitlements >"$ENTITLEMENTS"
else
	cp packaging/macos/app-store.entitlements "$ENTITLEMENTS"
	for key in $(/usr/libexec/PlistBuddy -c Print "$ENTITLEMENTS" | sed -n 's/^    \([^ ]*\) = .*/\1/p'); do
		case "$key" in
		com.apple.security.*) ;;
		*) /usr/libexec/PlistBuddy -c "Delete :$key" "$ENTITLEMENTS" ;;
		esac
	done
fi
plutil -lint "$ENTITLEMENTS"

## Signed, then checked: sandboxed, as the store requires. Without extended
## attributes first (the quarantine or provenance a copied file carries), which
## the package would hold as `._` files beside the app's.
xattr -cr "$APP"
if [ -n "$APP_IDENTITY" ]; then
	codesign --force --sign "$APP_IDENTITY" ${KEYCHAIN[@]+"${KEYCHAIN[@]}"} --options runtime --entitlements "$ENTITLEMENTS" "$APP"
else
	echo "warning: no MAS_APP_IDENTITY: signed ad hoc, and the package unsigned; the store takes neither" >&2
	codesign --force --sign - --options runtime --timestamp=none --entitlements "$ENTITLEMENTS" "$APP"
fi
codesign --verify --deep --strict "$APP"
codesign -d --entitlements - --xml "$APP" 2>/dev/null >"$WORK/signed.entitlements"
[ "$(plutil -extract com\\.apple\\.security\\.app-sandbox raw "$WORK/signed.entitlements")" = true ] ||
	{ echo "shellwing.app is not sandboxed" >&2; exit 1; }
# With iCloud, the store wants its environment said, as Production: checked
# here rather than by the upload's validation, after a whole build.
if [ -n "$TEAM" ]; then
	[ "$(plutil -extract com\\.apple\\.developer\\.icloud-container-environment raw "$WORK/signed.entitlements" 2>/dev/null)" = Production ] ||
		{ echo "shellwing.app's com.apple.developer.icloud-container-environment is not Production" >&2; exit 1; }
fi

## The installer package, which installs shellwing.app in /Applications
PKG="$DIST/shellwing_${VERSION}_macos_appstore.pkg"
if [ -n "$INSTALLER_IDENTITY" ]; then
	productbuild --component "$APP" /Applications --sign "$INSTALLER_IDENTITY" ${KEYCHAIN[@]+"${KEYCHAIN[@]}"} "$PKG"
	pkgutil --check-signature "$PKG"
else
	productbuild --component "$APP" /Applications "$PKG"
fi

## Sent to App Store Connect, checked by it first
if [ -n "${UPLOAD:-}" ]; then
	# altool reads the key as AuthKey_<key id>.p8 in API_PRIVATE_KEYS_DIR, and
	# takes the store's id for the app (APPLE_ID) and the bundle's versions.
	KEYS="$(mktemp -d)"
	trap 'rm -rf "$KEYS"' EXIT
	cp "$APPLE_API_KEY_PATH" "$KEYS/AuthKey_$APPLE_API_KEY_ID.p8"
	export API_PRIVATE_KEYS_DIR="$KEYS"
	AUTH=(--apiKey "$APPLE_API_KEY_ID" --apiIssuer "$APPLE_API_ISSUER_ID")
	xcrun altool --validate-app -f "$PKG" -t macos "${AUTH[@]}"
	xcrun altool --upload-package "$PKG" -t macos --apple-id "$APPLE_ID" \
		--bundle-id "$BUNDLE_ID" --bundle-short-version-string "$VERSION" \
		--bundle-version "$BUILD_NUMBER" "${AUTH[@]}"
fi

ls -l "$PKG"
