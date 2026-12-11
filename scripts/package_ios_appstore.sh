#!/usr/bin/env bash
# The iPhone app for the App Store: built for a device, signed with the team's
# Apple Distribution certificate and the iOS App Store profile, as an .ipa;
# checked by App Store Connect and sent there with UPLOAD=1, for TestFlight and
# review. Taken from packwing's.
#
#   IOS_PROFILE=path/to.mobileprovision IOS_IDENTITY="Apple Distribution: …" \
#     [IOS_KEYCHAIN=path] [BUILD_NUMBER=n] \
#     [UPLOAD=1 APPLE_API_KEY_PATH=… APPLE_API_KEY_ID=… APPLE_API_ISSUER_ID=…] \
#     scripts/package_ios_appstore.sh
#
# The version is the workspace's (Cargo.toml), as the Mac App Store's; the build
# number, which must grow with every upload of a version, is the number of
# commits by default. The app is built unsigned and signed here, as
# scripts/package_macos_appstore.sh signs the Mac's: with the identity in a
# keychain of its own (IOS_KEYCHAIN) or one in the search list, and the app's
# own entitlements (ios/project.yml) as the store wants them, each one checked
# against what the profile allows.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

: "${IOS_PROFILE:?the iOS App Store provisioning profile}"
: "${IOS_IDENTITY:?the Apple Distribution identity}"
BUNDLE_ID=com.hivepaas.shellwing
VERSION="$(sed -n '/^\[workspace.package\]/,/^\[/s/^version = "\(.*\)"/\1/p' Cargo.toml)"
BUILD_NUMBER="${BUILD_NUMBER:-$(git rev-list --count HEAD)}"
[[ "$BUILD_NUMBER" =~ ^[0-9]+(\.[0-9]+){0,2}$ ]] ||
	{ echo "BUILD_NUMBER must be up to three numbers with dots, not $BUILD_NUMBER" >&2; exit 1; }
if [ -n "${UPLOAD:-}" ]; then
	[ -f "${APPLE_API_KEY_PATH:-}" ] && [ -n "${APPLE_API_KEY_ID:-}" ] && [ -n "${APPLE_API_ISSUER_ID:-}" ] ||
		{ echo "UPLOAD needs APPLE_API_KEY_PATH, APPLE_API_KEY_ID, APPLE_API_ISSUER_ID" >&2; exit 1; }
fi

OUT="$ROOT/target/ios-app-store"
rm -rf "$OUT"
mkdir -p "$OUT"
KEYCHAIN=()
[ -z "${IOS_KEYCHAIN:-}" ] || KEYCHAIN=(--keychain "$IOS_KEYCHAIN")

## Built: the core for a device, and the app, unsigned
scripts/build_ios.sh
(cd ios && xcodegen generate --quiet)
xcodebuild archive -project ios/Shellwing.xcodeproj -scheme Shellwing -configuration Release \
	-destination generic/platform=iOS -archivePath "$OUT/Shellwing.xcarchive" \
	-derivedDataPath "$ROOT/target/ios-release" \
	MARKETING_VERSION="$VERSION" CURRENT_PROJECT_VERSION="$BUILD_NUMBER" \
	CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY="" -quiet

APP="$OUT/Payload/Shellwing.app"
mkdir -p "$OUT/Payload"
cp -R "$OUT/Shellwing.xcarchive/Products/Applications/Shellwing.app" "$APP"
[ -f "$APP/PrivacyInfo.xcprivacy" ] || { echo "the app has no privacy manifest" >&2; exit 1; }
[ "$(/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' "$APP/Info.plist")" = "$VERSION" ] ||
	{ echo "the app's version is not $VERSION" >&2; exit 1; }

## The entitlements: the app's own, as the store wants them, each one the
## profile allows. Xcode's export would do this: the pushes' environment turns
## to production, and the app id and team go in, with TestFlight's key.
cp "$IOS_PROFILE" "$APP/embedded.mobileprovision"
security cms -D -i "$IOS_PROFILE" >"$OUT/profile.plist"
PROFILE_APP=$(/usr/libexec/PlistBuddy -c 'Print :Entitlements:application-identifier' "$OUT/profile.plist")
TEAM="${PROFILE_APP%%.*}"
[ "$PROFILE_APP" = "$TEAM.$BUNDLE_ID" ] ||
	{ echo "the profile is for $PROFILE_APP, not $TEAM.$BUNDLE_ID" >&2; exit 1; }
[ "$(/usr/libexec/PlistBuddy -c 'Print :Entitlements:aps-environment' "$OUT/profile.plist")" = production ] ||
	{ echo "the profile is not an App Store one (its pushes are not production)" >&2; exit 1; }
ENTITLEMENTS="$OUT/entitlements.plist"
cp ios/Shellwing/Shellwing.entitlements "$ENTITLEMENTS"
/usr/libexec/PlistBuddy -c 'Set :aps-environment production' "$ENTITLEMENTS"
/usr/libexec/PlistBuddy -c "Add :application-identifier string $PROFILE_APP" "$ENTITLEMENTS"
/usr/libexec/PlistBuddy -c "Add :com.apple.developer.team-identifier string $TEAM" "$ENTITLEMENTS"
/usr/libexec/PlistBuddy -c 'Add :beta-reports-active bool true' "$ENTITLEMENTS"
/usr/libexec/PlistBuddy -c 'Add :get-task-allow bool false' "$ENTITLEMENTS"
# The store refuses iCloud without its environment said as Production (as the
# Mac App Store's package learned); the profile allows Production among others.
[ "$(/usr/libexec/PlistBuddy -c 'Print :com.apple.developer.icloud-container-environment' "$ENTITLEMENTS")" = Production ] ||
	{ echo "ios/project.yml's icloud-container-environment is not Production" >&2; exit 1; }
for key in $(/usr/libexec/PlistBuddy -c Print "$ENTITLEMENTS" | sed -n 's/^    \([^ ]*\) = .*/\1/p'); do
	/usr/libexec/PlistBuddy -c "Print :Entitlements:$key" "$OUT/profile.plist" >/dev/null 2>&1 ||
		{ echo "the profile does not allow $key" >&2; exit 1; }
done
plutil -lint "$ENTITLEMENTS"

## Signed: anything nested first, then the app
find "$APP" -depth \( -name '*.framework' -o -name '*.dylib' -o -name '*.appex' \) -print0 |
	while IFS= read -r -d '' nested; do
		codesign --force --sign "$IOS_IDENTITY" ${KEYCHAIN[@]+"${KEYCHAIN[@]}"} "$nested"
	done
codesign --force --sign "$IOS_IDENTITY" ${KEYCHAIN[@]+"${KEYCHAIN[@]}"} \
	--entitlements "$ENTITLEMENTS" "$APP"
codesign --verify --strict --verbose=2 "$APP"

IPA="$ROOT/dist/shellwing_${VERSION}_ios_${BUILD_NUMBER}.ipa"
mkdir -p "$ROOT/dist"
rm -f "$IPA"
(cd "$OUT" && zip -qry "$IPA" Payload)

## Sent to App Store Connect, checked by it first
if [ -n "${UPLOAD:-}" ]; then
	# altool reads the key as AuthKey_<key id>.p8 in API_PRIVATE_KEYS_DIR.
	KEYS="$(mktemp -d)"
	trap 'rm -rf "$KEYS"' EXIT
	cp "$APPLE_API_KEY_PATH" "$KEYS/AuthKey_$APPLE_API_KEY_ID.p8"
	export API_PRIVATE_KEYS_DIR="$KEYS"
	AUTH=(--apiKey "$APPLE_API_KEY_ID" --apiIssuer "$APPLE_API_ISSUER_ID")
	xcrun altool --validate-app -f "$IPA" -t ios "${AUTH[@]}"
	xcrun altool --upload-app -f "$IPA" -t ios "${AUTH[@]}"
fi

ls -l "$IPA"
