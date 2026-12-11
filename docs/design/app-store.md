# The Mac App Store build

Proposed 2026-12-09. shellwing is sold on the Mac App Store as a second macOS
build, in the App Sandbox, with Plus as an in-app subscription, monthly and
yearly. The build from shellwing.app (Developer ID, the DMG, its updater) stays
as it is, with everything in it: the store's build is that app with what the
sandbox forbids left out, and a few folders asked for.

It follows packwing's store build, which has been through review: its
`crates/store` (StoreKit 2 through Swift), its folder access kept as
security-scoped bookmarks, `scripts/package_macos_appstore.sh` and
`scripts/run_sandboxed.sh`, and what App Review taught it (below).

## The build

- **A Cargo feature, `app-store`**, on `shellwing` (the app crate), turned on
  by the store's package only. Everything below that differs is behind it; the
  default build does not change.
- **One app for Apple silicon and Intel**, in an installer package for App
  Store Connect, signed with *Apple Distribution* and *3rd Party Mac Developer
  Installer*, and the *Mac App Store* provisioning profile.
- **The bundle id stays `com.hivepaas.shellwing`**, the one the DMG and the
  iPhone app have, so that the store's build keeps the keychain access group
  (`<team>.com.hivepaas.shellwing`), the iCloud container
  (`iCloud.com.hivepaas.shellwing`) and the pushes, and can share a record with
  the iPhone app (see *Universal Purchase*).
- **No updater.** `crates/update` is left out; Settings › About says *The App
  Store keeps shellwing up to date.*, as on the iPhone.
- **libgit2 is already in the desktop app** (#401), so the store's build is no
  bigger for it.

## Entitlements

| Entitlement | Why (as said to App Review) |
| --- | --- |
| `app-sandbox` | Required |
| `network.client` | SSH, SFTP, sync, the portal |
| `network.server` | Local port forwarding (`-L`, `-D`) listens on this Mac; signing in to Google Drive, OneDrive and Dropbox comes back to a loopback address; AI clients reach shellwing's MCP server on `127.0.0.1` |
| `files.user-selected.read-write` | `~/.ssh`, a sync folder, a log folder, Downloads, files dropped on SFTP: each one the person picks |
| `files.bookmarks.app-scope` | So that a folder picked once stays given |
| `keychain-access-groups` | The vault's key, which Touch ID opens |
| iCloud (CloudKit, `icloud-container-environment` Production), `aps-environment` | Sync through iCloud and its pushes; the store refuses iCloud without the environment said as Production |

**No Downloads entitlement.** packwing's 0.3.0 was rejected under guideline
2.4.5(i) for `files.downloads.read-write`; it now asks for Downloads as for any
folder (packwing #284). shellwing does the same: the first SFTP download asks
for Downloads once, then keeps it.

**No temporary exceptions** (a path in the home folder, a Mach service):
reviewers turn them down for a new app.

## What changes in the sandbox

Inside the sandbox, `$HOME` is the app's container
(`~/Library/Containers/com.hivepaas.shellwing/Data`), and a program shellwing
starts is in the same sandbox: it sees the container, the system's own folders
(read only) and what was given, nothing else of the person's.

| Feature | The DMG | The store's build |
| --- | --- | --- |
| SSH, SFTP, ProxyJump, port forwarding, snippets, running on many hosts | ✓ | ✓, unchanged |
| `~/.ssh/config`, `known_hosts`, key files | Read where they are | **Asked for once**: an open panel at `~/.ssh` (*shellwing reads your SSH config and keys from here*), kept as a bookmark. Not given: `hosts.toml` and the vault's keys only (no config, no key files), a `known_hosts` of its own in the container, and Settings shows *Give access to ~/.ssh* |
| A key file outside `~/.ssh` (`IdentityFile`, `Include`) | Read | Kept once chosen with *Browse…* in the host's editor. One out of reach fails the sign-in with what to do: give `~/.ssh` in Settings, or choose the key |
| `ssh-agent` (`SSH_AUTH_SOCK`, 1Password's), `ForwardAgent` | ✓ | **Left out**: their sockets are outside the container. Keys come from the vault or `~/.ssh`. Hosts that ask for an agent say *Not in the App Store's shellwing* |
| `ProxyCommand`, `Match exec`, X11 forwarding (`xauth`) | ✓ | **Left out**: each runs a program of the person's, which cannot see their files. The lines are read and said to be unsupported, never run |
| The local terminal (*This computer* in the host list, local tabs, *Open in a local terminal*, Settings › *Local shell*) | ✓ | **Left out**: a shell in the container has no `~/.zshrc`, no `~/Documents`, no `~/.ssh`, cannot `brew install` or `sudo`: a terminal that looks like the Mac's and is not |
| AI on *Local terminal* | ✓ | **Left out**, with the local terminal. Hosts given to AI work as on the DMG |
| MCP for AI clients, over stdio and HTTP | ✓ | ✓, the socket at the container's root (see *MCP*) |
| Sync through Git | The system's git or the built-in one | **The built-in one only** (libgit2, HTTPS with a token): Settings › Sync › Git shows no engine choice, and a Git place without `engine = "builtin"` (the system's, the default) is taken as built-in |
| Sync through a folder | Any folder | The folder picked, kept as a bookmark; its file events still come. One set before and not given is asked for at the start |
| iCloud, Dropbox, Google Drive, OneDrive, WebDAV, S3, a shellwing server | ✓ | ✓, unchanged |
| SFTP downloads | To Downloads | To Downloads once it is given (above); dragging to Finder works without it |
| Opening a file in an editor (`[files] editor`) | The editor chosen | **The file's default app**, through NSWorkspace; the editor list is not shown |
| Reading a key only an administrator can (`as_admin`) | ✓ | **Left out**: it runs `osascript` |
| Session logs, the AI activity log | Their folders | In the container; another folder is picked and kept, or asked for at the start when not given |
| Importing from other SSH clients | Read where they keep it | The file is picked; the importer says where to find it |
| The device's name (`host_name`) | `hostname` | From the system's API, run by no program |

**Where it is left out, it says so.** Nothing is just missing: opening a
local terminal says *The local terminal is not in the App Store's shellwing.*,
and the settings of what the sandbox forbids are hidden, keeping their values
for the other devices. **Settings › Terminal › Local shell** stays, locked, and
says where a local terminal is: *The shellwing downloaded from shellwing.app
has one.* As text, never a link: a link to another edition, which also sells
Plus, is a risk at review (guidelines 3.1.1, 3.1.3); if review objects, that
sentence goes.

## MCP

Both ways in are built ([ai-http.md](ai-http.md)): **stdio**, the default,
where a client starts `shellwing mcp` and it hands the messages to the app
over a Unix socket (`crates/core/src/ai/socket.rs`); and **Streamable HTTP**
on `127.0.0.1:27193`, off until turned on (`crates/core/src/ai/http.rs`). The
store's build keeps both, and Settings › AI and its configs stay as they are.
What the sandbox changes:

- **stdio: the program is the app's own.** The config runs
  `/Applications/shellwing.app/Contents/MacOS/shellwing mcp`. That program is
  signed with the app's entitlements and id, so it starts in the app's sandbox
  and container even when a client starts it. But it **inherits the client's
  environment**: its `$HOME` and `$TMPDIR` are the person's, not the
  container's, and the socket's path is made from them today
  (`Endpoint::for_config`, the config directory from `$HOME`, the temporary
  folder when the path is long). In the store's build:
  - `main` first makes `$HOME` and `$TMPDIR` the container's
    (`NSHomeDirectory()`, `NSTemporaryDirectory()`), in the app and in
    `shellwing mcp` alike (`crates/app/src/app_store.rs`), so the config
    directory is the container's for both;
  - the socket is at the container's root,
    `~/Library/Containers/com.hivepaas.shellwing/Data/mcp-<tag>.sock`: the
    container's `state/mcp.sock` and its `tmp` are too deep for a socket's
    104 bytes with a long user name. No App Group is needed: both programs
    are in the one container.

  stdio keeps what it has over HTTP: up while the app is closed, and the only
  way for Claude Desktop, whose config takes no URL. **Checked** with
  `scripts/run_sandboxed.sh`: `shellwing mcp`, started from a terminal with the
  person's environment, ran in the app's sandbox and reached the app's socket
  (a call with an unknown token was refused by the app, and in its AI
  activity).
- **HTTP: `network.server`.** Nothing else changes: loopback only, the port
  fixed, refused tokens, `Origin` and `Host` checked. When the port is taken,
  the store's build can say whether by another shellwing (`whoami`), but
  never which program: finding it (`lsof`, the *Later* of
  [ai-http.md](ai-http.md)) runs a program, and the sandbox hides other
  programs' sockets.
- **Docker Desktop** reaches it at `host.docker.internal:27193`, as from the
  DMG's build: the sandbox does not limit who connects to a port it listens
  on.

## Plus on the App Store

### The products

- **One subscription group**, *Shellwing Plus*, with two products:
  `com.hivepaas.shellwing.plus.monthly` and
  `com.hivepaas.shellwing.plus.yearly`, of one level, so that moving from one
  to the other takes effect at the next renewal.
- **Prices**: $1.99 a month and $19.99 a year, as the portal's
  ([license.md](license.md)), the year shown first. With the Small Business
  Program Apple keeps 15%, against Paddle's 5% and $0.50, about 30% of a month.
- **The trial**: an introductory offer of 14 days free on both, as the
  portal's; Apple gives it once per Apple Account and group.
- **Billing grace period** on (16 days): a renewal whose payment fails keeps
  Plus while Apple retries.

### In the app

`crates/store` comes from packwing (StoreKit 2: `holds`, `price`, `buy`,
`restore`, `watch`), with shellwing's product ids. Plus is **an App Store
subscription that is active, or a key** from the portal that is: a key
bought on shellwing.app still counts in the store's build (guideline 3.1.3(b)),
and the plan's limits ([license.md](license.md)) do not change.

Settings › License, in the store's build:

- **Without Plus:** the two plans with the store's prices (from StoreKit, in
  the person's currency), *Subscribe*, *Restore Purchases*, and a field to
  paste a key. **No *Buy Plus***: it leads to Paddle, which guideline 3.1.1
  forbids.
- **With a subscription:** *Plus, monthly (App Store), renews …* or *ends …*,
  *Manage Subscription* (`https://apps.apple.com/account/subscriptions`), and
  *Use Plus on your other devices* (below).
- **With a key:** as on the DMG, without its *Manage subscription* link to the
  portal; *Refresh* and *Remove* stay.
- Where a limit is met (Settings › Sync, *Give hosts…*, *Start Logging*), the
  button says *Subscribe* and opens this page.

StoreKit checks the subscription on this Mac; it asks no server of ours, and
nothing is sent to the portal unless the person asks.

### Universal Purchase

The iPhone app and the store's Mac app are **one record in App Store Connect**,
with one bundle id: a subscription bought on either is Plus on both, through
StoreKit, with nothing to type. The iPhone app gets the same Settings › License
when it ships.

### On the person's other devices

StoreKit works only in an app the App Store installed: the DMG, Windows, Linux
and Android cannot see the subscription. The portal can, and gives them a key.
The portal's side is its `docs/superpowers/specs/2026-12-11-app-store-design.md`
and `docs/licensing.md` (The App Store).

1. **The person asks**: *Use Plus on your other devices*, in Settings ›
   License while a subscription is held (`store::link_other_devices`).
2. **The app sends the portal one thing**: the subscription's signed transaction
   from StoreKit 2 (its JWS: the product, its dates and its
   `originalTransactionId`; no name, email or Apple Account), to
   `POST /api/app-store/links` (`license::link_app_store_blocking`).
3. **The portal checks it**: the JWS's signature up to Apple's root
   certificate, the bundle id and product, not refunded nor ended. It answers a
   code, used once within 10 minutes, and its page, which the app opens in the
   browser (a page of the portal only).
4. **The person signs in to the portal** (or signs up: email, Google, Sign in
   with Apple) and accepts. The portal makes an ordinary `shellwing-plus`
   license of their account, kept under the `originalTransactionId`: its key
   ends when the subscription's period does, is shown to copy, emailed, and is
   on the account's page. Linked again, it is the same license. When the account
   also pays for Plus through Paddle, the page warns that it pays twice.
5. **The other devices** paste the key and refresh it daily, as every key is
   refreshed (`POST /api/licenses/refresh`).

**The portal asks Apple, Apple does not call it.** No App Store Server
Notifications: when a key from the App Store is refreshed, the portal asks Apple
(`GET /inApps/v1/subscriptions/{originalTransactionId}`), at most once a day per
subscription before its known end, and at each refresh after it:

| Apple's status | The key the portal gives |
| --- | --- |
| 1, active | Until the new `expiresDate` |
| 4, billing grace period | Until the grace period's end |
| 3, billing retry | Not renewed: it ends when it did |
| 2, expired | Not renewed |
| 5, revoked (refunded) | Revoked: no newer key |

The `originalTransactionId` stays the same through renewals, a move between
monthly and yearly, and a subscription taken again in the same group, so the
person asks once. A refund revokes the license at the next refresh, as a refund
through Paddle does: no newer key is given, and the key a device holds keeps
working until its end and the grace after it, as keys are checked offline.

**The portal needs** an **In-App Purchase key** (App Store Connect › Users and
Access › Integrations › In-App Purchase): its `.p8`, Key ID and Issuer ID, in
the portal's secrets. It is the team's, one for every app (each request names
its bundle id), and only reads purchases. It is not the App Store Connect API
key the releases use (`AuthKey_….p8`), which can change the apps, and which the
portal never holds.

## Ratings

shellwing asks the person to rate it with the App Store's own prompt (StoreKit's
`requestReview`, as guideline 5.6.1 requires: no prompt of our own before it).
The rule is `shellwing_core::review`, the same on the Mac and the iPhone:

- a session **ends well** when it connected and is closed while connected, or
  its shell ended (`exit`); one that failed or whose connection was lost does
  not count. On the Mac, as its tab or pane closes; on the iPhone, as the person
  leaves its screen or closes it, counted once a session;
- it asks once **5** sessions have ended well, on **3** different days, and the
  first was **5** days ago or more;
- **once a version**, and not again within **120** days.

The App Store may still show nothing (it keeps to three times in 365 days), and
never says whether the person rated. What is counted is `state/review.json`, on
this device alone; nothing is sent. Only the App Store's builds ask: the Mac
build's `app-store` feature, and the iPhone app. TestFlight never shows the
prompt; a debug build shows it each time.

*Settings › About* also has **Rate shellwing**, which opens the App Store's page
to write a review (`?action=write-review`), whenever the person wants.

## Moving from the DMG

The store's build cannot read `~/Library/Application Support/shellwing`, and
keeps its vault key under a name of its own (`shellwing <its directory>`,
`Store::keychain_service`), never the DMG's item, `shellwing`: an item another
app made makes macOS ask for the login password, and a start must not ask it
(seen with `scripts/run_sandboxed.sh` before the name was its own). A new
vault in the container starts empty, and offers:

- **Use the vault from shellwing.app** (Settings › Vault, `move_in.rs`): an
  open panel at that folder; its files are copied beside the container's
  folder, never moved (session logs stay), and the DMG's build keeps working.
  Its key is read from the DMG's item in the same step, which the person just
  asked for: macOS asks for their login password, and the key is kept under
  the store's name. Else its passphrase or recovery key opens it. The copy
  takes the folder's place when shellwing starts again, before anything reads
  it; what was there is kept beside it, as `shellwing.before-move`, and the
  folders given to the store's build stay given;
- or **sync**: signed in to the same place, the vault comes down as on a new
  device.

**To check**: a Mac with both builds. With one bundle id, the App Store may take
the DMG's app for the installed one, or refuse to install over it.

## Submitting

- **App Store Connect**: the macOS platform added to the iPhone app's record
  (Universal Purchase); the two products and their group; the Small Business
  Program; the privacy page: *Purchases*, for the app's functionality, not
  linked to tracking, sent only when the person asks (*Use Plus on your other
  devices*); the privacy policy says so.
- **The privacy manifest** (`PrivacyInfo.xcprivacy`): the reasons for the
  required-reason APIs used (file timestamps, disk space, `UserDefaults`).
- **Encryption**: SSH's standard algorithms; App Store Connect's export
  questions answered for it, and `ITSAppUsesNonExemptEncryption` set to match.
- **For the reviewers**: a demo host they can reach, with an account and its
  password in the review notes; the notes say what each entitlement is for
  (the table above) and that the sandbox leaves the local terminal out.
- **The license**: shellwing is GPL-3.0, whose terms the App Store's usage
  rules contradict. The copyright holder may publish it there, and every
  commit is theirs today; a contribution from someone else needs their
  agreement first (a CLA, or an added permission, as packwing's
  `GPL-ADDITIONAL-PERMISSION`).
- **CI**: a workflow as packwing's, with the `MAS_*` secrets (the
  certificates are the team's, the profile is shellwing's), that builds,
  checks for private API and dylibs outside `/usr/lib` and `/System`, and
  uploads to TestFlight when asked.

## Order

1. **The `app-store` feature and `scripts/run_sandboxed.sh`** (a dev bundle id,
   `com.hivepaas.shellwing.sandbox-dev`, its own container): left-out features
   hidden and said so, git built-in only, the device's name from the system;
   the container as `$HOME`, and the MCP socket at its root, checked with a
   client starting `shellwing mcp`; the vault's key under a name of its own.
2. **Folders given**: `~/.ssh`, a key file elsewhere, Downloads, the sync and
   log folders, kept as bookmarks (packwing's code).
3. **StoreKit**: `crates/store`, Settings › License for the store, the
   subscribe buttons where limits are met.
4. **The package**: entitlements, privacy manifest,
   `scripts/package_macos_appstore.sh`, the CI workflow; TestFlight.
5. **The portal** (`hivepaas-portal` #49–#55): `POST /api/app-store/links`,
   the page that links, the refresh asking Apple; then *Use Plus on your other
   devices* in the app.
6. **Moving from the DMG**, and the checks above on a Mac with both builds.
7. **Review.**

## Open

- **Prices and the trial** on the store: as the portal's ($1.99, $19.99, 14
  days), or other.
- **The grace after a key's end** (30 days today): a monthly key, from Paddle
  or the App Store, could take less, such as 7 days.
- **An email for an App Store key**, so that the portal can send it and show it
  again on an account page; without one, it is shown in the app only.
