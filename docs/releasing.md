# Releasing

A release is a tag, the files CI builds for it, and an entry in the signed list
of releases the app reads ([updates.md](updates.md)). Until the list names it, no
app is told of it.

## What a release ships

| Platform | Files | Made by |
| --- | --- | --- |
| Linux x86_64, aarch64 | `shellwing_<v>_linux_<arch>.AppImage`, `.tar.gz`, `shellwing_<v>_<amd64\|arm64>.deb`, `shellwing_<v>_<x86_64\|aarch64>.rpm` | `scripts/package_linux.sh` |
| macOS aarch64, x86_64 | `shellwing_<v>_macos_<arch>.dmg`, `.app.tar.gz` | `scripts/package_macos.sh` |
| Windows x86_64 | `shellwing_<v>_windows_x86_64-setup.exe`, `.zip` | `scripts/package_windows.sh` |
| Android (arm64-v8a, x86_64) | `shellwing_<v>_android.apk` | `scripts/build_android.sh`, then `./gradlew assembleRelease` in `android/` |

and `SHA256SUMS`. The updater installs the AppImage, the `.app.tar.gz` and the
installer; the others are for people.

- **Linux** builds on Ubuntu 22.04, so the packages run on glibc 2.35 and newer.
  The binary links only libc and xkbcommon; Wayland, X11 and Vulkan are loaded
  when it starts. The `.deb` and the `.rpm` put it in `/opt/shellwing` (linked
  from `/usr/bin`): under `/usr` the updater would take it for a distribution's
  own package and leave it to apt. The `.rpm` is built with `rpmbuild` on Ubuntu,
  so it names the glibc it needs, and an older system refuses it at install.
- **macOS**: `shellwing.app`, signed with the Developer ID and notarized when the
  repository holds one ([Signing for macOS](#signing-for-macos)), else signed ad
  hoc: then Gatekeeper asks the first time it opens (*Open Anyway* in *System
  Settings › Privacy & Security*; Control-click › Open on macOS 14 and older).
  The updater accepts a new `.app` whose signature verifies, by the team that
  signed the running one (any, while that one is signed by no team).
- **Windows**: an NSIS installer, for the user, into
  `%LOCALAPPDATA%\Programs\shellwing` (where the updater looks for it), with a
  Start menu entry and an uninstaller. It is not signed: SmartScreen asks the
  first time (More info › Run anyway).
- **Android**: one APK, signed with the release key
  ([Signing for Android](#signing-for-android)); its version is `Cargo.toml`'s
  (`versionCode` *major·10⁶ + minor·10⁴ + patch·100*, plus the beta's number or
  99, so a beta comes before its release). It is installed by hand (Android asks
  to allow installs from the browser or file manager it came from), and
  installed again over itself to update: the updater does not run on phones.

`make package` makes them for the computer it runs on, into `dist/`.

## Signing for macOS

With a Developer ID, the app opens without Gatekeeper's question, and Touch ID
can open the vault: its Keychain item needs an entitlement only a signed app
with a provisioning profile has. Once:

1. **Apple's side** (developer.apple.com, an Apple Developer Program account):
   - a **Developer ID Application** certificate, made from a signing request
     (Keychain Access › Certificate Assistant), installed in the login
     keychain, and exported with its private key as a `.p12`;
   - an **App ID** `com.hivepaas.shellwing` (the `CFBundleIdentifier` in
     `packaging/macos/Info.plist`) and a **Developer ID provisioning profile**
     for it, which allows `keychain-access-groups`;
   - an **App Store Connect API key** for notarizing (Users and Access ›
     Integrations › Keys): its `.p8`, key ID and issuer ID.
2. **The repository's secrets** (Settings › Secrets and variables › Actions):

   | Secret | What |
   | --- | --- |
   | `MACOS_CERTIFICATE` | the `.p12`, as `base64 -i developer-id.p12` |
   | `MACOS_CERTIFICATE_PASSWORD` | the `.p12`'s password |
   | `MACOS_PROVISIONING_PROFILE` | the profile, as `base64 -i shellwing.provisionprofile` |
   | `APPLE_API_KEY` | the `.p8`'s text |
   | `APPLE_API_KEY_ID`, `APPLE_API_ISSUER_ID` | the key's ID and the issuer ID |

The Release workflow then signs with a keychain of its own for the run (the
team is read from the certificate), notarizes the app and the disk image, and
staples their tickets. Without `MACOS_CERTIFICATE` it signs ad hoc, as before;
without the profile, Touch ID does not open the vault; without the API key,
the app is not notarized, and Gatekeeper refuses it downloaded.

**On a Mac**, with the certificate in the login keychain:

```sh
MACOS_SIGN_IDENTITY="Developer ID Application: Name (TEAMID)" \
MACOS_PROVISIONING_PROFILE=shellwing.provisionprofile \
APPLE_API_KEY_PATH=AuthKey_XXXX.p8 APPLE_API_KEY_ID=XXXX APPLE_API_ISSUER_ID=… \
scripts/package_macos.sh
```

The private key stays in the keychain and in the repository's secrets: never
in the repository, nor anywhere else.

## Signing for Android

Android installs an update over an app only when both are signed with the same
key: the release key is made once and kept for good. Lost, every user has to
uninstall shellwing (and its vault) to install the next one.

1. **The key**, once, with the JDK's `keytool`, on the signing machine:

   ```sh
   keytool -genkeypair -v -keystore shellwing-release.jks -alias shellwing \
     -keyalg RSA -keysize 4096 -validity 10000
   ```

   Keep `shellwing-release.jks` and its passwords with the other signing keys,
   and a copy somewhere else.
2. **The repository's secrets** (Settings › Secrets and variables › Actions):

   | Secret | Value |
   | --- | --- |
   | `ANDROID_KEYSTORE` | the keystore, as `base64 -w0 shellwing-release.jks` |
   | `ANDROID_KEYSTORE_PASSWORD` | the keystore's password |
   | `ANDROID_KEY_ALIAS` | `shellwing` |
   | `ANDROID_KEY_PASSWORD` | the key's password |

The key exists (made on 2026-12-04) and the secrets are set: a tag builds the
APK, signed, into the draft release, and refuses to go on without them. Its
SHA-1 is in the Google Cloud project's Android OAuth client for Google Drive
(docs/design/sync.md): a new key needs a new client there. To sign one by hand,
`scripts/build_android.sh`, then in `android/`:

```sh
SHELLWING_KEYSTORE=/path/to/shellwing-release.jks SHELLWING_KEYSTORE_PASSWORD=… \
SHELLWING_KEY_ALIAS=shellwing SHELLWING_KEY_PASSWORD=… ./gradlew assembleRelease
```

## The Mac App Store

The store's build ([design/app-store.md](design/app-store.md): the
`app-store` feature, in the App Sandbox, Plus by subscription) is packaged by
the Release workflow's `macos-app-store` job, beside the others but not in the
GitHub release. A tag sends it to App Store Connect, where it shows in TestFlight
once Apple has processed it; a run by hand sends it with **app_store_upload**.
Each upload needs a build number the store has not seen: the count of commits,
so a commit is sent once.

- **Apple's side**:
  - the app in App Store Connect, the iPhone app's record with macOS added
    (one bundle id, `com.hivepaas.shellwing`, for Universal Purchase);
  - its two subscriptions, `com.hivepaas.shellwing.plus.yearly` and
    `com.hivepaas.shellwing.plus.monthly`, in one group, *Shellwing Plus*;
  - the team's **Apple Distribution** and **Mac Installer Distribution**
    certificates;
  - a **Mac App Store** provisioning profile for `com.hivepaas.shellwing` with
    the keychain group, iCloud (`iCloud.com.hivepaas.shellwing`) and push.
  The API key above uploads.
- **The repository's secrets**: `MAS_APP_CERTIFICATE` and
  `MAS_INSTALLER_CERTIFICATE` (the two `.p12`, base64), `MAS_CERTIFICATE_PASSWORD`
  (one password for both), `MAS_PROVISIONING_PROFILE` (base64), and the
  `APPLE_API_KEY*` above; and the repository's **variable** `MAS_APPLE_ID`, the
  app's id in App Store Connect (App Information › Apple ID). Without them the
  job still builds and checks the package, signed ad hoc and not sendable.

**On a Mac**, with both certificates in a keychain:

```sh
MAS_APP_IDENTITY="Apple Distribution: Name (TEAMID)" \
MAS_INSTALLER_IDENTITY="3rd Party Mac Developer Installer: Name (TEAMID)" \
MAS_PROFILE=shellwing_app_store.provisionprofile [MAS_KEYCHAIN=…] \
scripts/package_macos_appstore.sh
```

and `UPLOAD=1`, `APPLE_ID` and the `APPLE_API_KEY_*` variables to send it.
Before it signs, the script refuses a program that links a private framework or
a library outside the system, names AppKit's private methods, or lacks StoreKit
(not built with `--features app-store`).

**The iPhone app** goes to the same record, built on a Mac with Xcode, Zig and
XcodeGen (`ios/README.md`): the team's Apple Distribution certificate in a
keychain, and the **iOS App Store** profile for `com.hivepaas.shellwing` (iCloud
and push, as the Mac's):

```sh
IOS_PROFILE=shellwing_ios_app_store.mobileprovision \
IOS_IDENTITY="Apple Distribution: Name (TEAMID)" [IOS_KEYCHAIN=…] \
scripts/package_ios_appstore.sh
```

and `UPLOAD=1` with the `APPLE_API_KEY_*` variables (`APPLE_API_KEY_PATH` the
`.p8`) to send it. Its version is the workspace's, as the Mac's, its build number
the number of commits. The script signs the app with its own entitlements
(`ios/project.yml`) as an export would (the pushes' environment production,
TestFlight's key), refuses one the profile does not allow, and checks the app has
its privacy manifest (`ios/Shellwing/PrivacyInfo.xcprivacy`).

**Export compliance** is answered in `Info.plist`
(`ITSAppUsesNonExemptEncryption` = NO): shellwing uses standard algorithms only,
and is not offered in France, so App Store Connect asks for no documents.
Offered in France, it needs France's declaration, and that key set to YES with
its compliance code.

A version is then released from App Store Connect: its page, screenshots, the
review notes (a host the reviewers can reach, with its account, and what each
entitlement is for), and the subscriptions sent for review with the first
version that sells them. The description ends with the links to the terms of
use and the privacy policy, as subscriptions require.

### Screenshots

The App Store's screenshots show demo hosts and data, never anyone's own:

1. `scripts/demo_hosts.sh` starts five OpenSSH servers in OrbStack, each under
   a name of its own (`web-01.acme.local`, `db-01`, `cache-01`, `bastion`,
   `staging`), with a key made for them, and writes `hosts.toml` and
   `demo.toml` to `target/demo`.
2. Copy both into a **debug** build's config directory: the Mac App Store's
   build in its sandbox (`scripts/run_sandboxed.sh`, under a bundle id of its
   own, so its container, vault and keychain item are new), or the iPhone app's
   in a Simulator (`xcrun simctl get_app_container <device>
   com.hivepaas.shellwing data`, then `Library/Application Support/shellwing`).
   An empty `state/access` there keeps the Mac's build from asking for `~/.ssh`.
3. On its next start the app puts `demo.toml` in its vault (the key, the
   snippets and the notes; `crates/core/src/demo.rs`) and renames it
   `demo.toml.done`. Release builds never look for it.

The Mac's are of its window (`screencapture -o -l <window>`) at 1440 × 900
points, 2880 × 1800 pixels; the iPhone's and iPad's of the Simulators (iPhone
6.9", iPad 13", `xcrun simctl io <device> screenshot`), the status bar set with
`xcrun simctl status_bar <device> override --time 9:41 …`, and the screens
opened with the debug builds' launch arguments (`-open <host>`, `-tab
library`, `-tab settings -screen license`).

A tag sends the package, so on a tag the job fails while the repository does
not have the store's secrets. The GitHub release does not wait for it: its
draft is made from the other jobs' files all the same.

## Making one

1. **The version.** `version` under `[workspace.package]` in `Cargo.toml` is
   the release's (`0.2.0`, or `0.3.0-beta1`). Write its notes in
   `docs/releases/v<version>.md`. Merge both into `main`.
2. **A rehearsal** (optional): *Actions › Release › Run workflow* on `main`
   builds and packages everything as the tag will, and keeps the files as the
   run's artifacts. A pull request that changes the packaging is rehearsed so
   too.
3. **The tag.** `git tag -a v0.2.0 -m "shellwing 0.2.0" <commit> && git push origin v0.2.0`,
   on `main`'s commit with the version and the notes. The Release
   workflow checks that the tag is `Cargo.toml`'s version, builds the five
   desktop platforms, and makes a **draft** release with the files and
   `SHA256SUMS`.
4. **Check the draft**: install it on each system ([Checking a
   release](#checking-a-release)), and publish it.
5. **The list.** Add the release to `release.json` with the SHA-256 of the
   AppImages, the `.app.tar.gz` and the installer under `archives`, and of the
   `.deb` and `.rpm` files under `packages` (never `archives`: [updates.md](updates.md#the-list-of-releases)),
   all from `SHA256SUMS`, and merge it. Sign what is on `main`: pull first, as the tool signs the `release.json` it
   finds. Commit `release.signed.json`; `cargo test -p shellwing-update` fails if it
   does not carry `release.json` byte for byte. Then move the `release` branch
   ([updates.md › Publishing a release's list](updates.md#publishing-a-releases-list)).
   From then on the apps already out there offer it, within a few minutes: GitHub
   caches the file.

A release that went wrong is not deleted once the list names it: the next one
replaces it.

## Checking a release

CI tests the code, not the packages on a real desktop. Before a release, on a
rehearsal's artifacts or the draft's files, what only a real system shows:

**Windows** (a VM will do; it has a GPU driver good enough):

- The installer: `Get-AuthenticodeSignature` says what is expected, the file's
  version is the release's, and it adds a Start menu entry and an uninstall entry.
- From the desktop session, not over SSH: connect to a host with `ProxyCommand`
  set to `ssh.exe -W %h:%p …`. The shell comes up and **no console window shows**.
  Closing the app leaves no `ssh.exe` behind.
- A `Match … exec` that holds and one that does not.
- The uninstaller leaves no program folder and no uninstall entry.
- SmartScreen shows only for a file really downloaded and opened by hand.

**macOS** (a VM without Metal cannot run the app, which exits with no message; it
can check the signature):

- `spctl -a -t exec -vv shellwing.app` says `source=Notarized Developer ID`, the
  same with `-t open --context context:primary-signature` for the `.dmg`, and
  `xcrun stapler validate` passes on both.
- `LSMinimumSystemVersion` and `CFBundleShortVersionString` are right.

On a real Mac:

- Drag the app from the disk image to Applications and open it from the Finder:
  one question, *Open*, and no trip to System Settings.
- A `ProxyCommand` whose program is only in `/opt/homebrew/bin`: an app opened
  from the Finder does not have that on `PATH`.
- Touch ID opens the vault.

**Linux:**

- The AppImage runs (`--help`), the `.deb` and the `.rpm` name the version and
  install under `/opt/shellwing`.
- X11 forwarding with `DISPLAY=:0`, on the desktop's X server. GNOME under Wayland
  has no SECURITY extension, so *Untrusted* says why it cannot, and *Trusted* works.
