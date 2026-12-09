# Accounts and sync

## Accounts

The desktop app works fully without an account. An account is only for a
shellwing server: shellwing cloud, or one somebody hosts.

**The app talks only to its server.** The portal, `portal.hivepaas.com`, is
shared by the owner's products: people sign in to it with a Wing account and buy
plans there. It holds no shellwing data, and only shellwing cloud uses it. A
self-hosted server has its own users and SSO. See [teams.md](teams.md), and the
multi-product design in the `hivepaas-portal` repository.

**Sign-in.** It follows RFC 8252, whichever server it is:

1. The app opens the browser at the server's `/connect-device/`.
2. The server does the sign-in: its own users, or SSO. For shellwing cloud, that
   is the Wing account. The app never sees those tokens.
3. The person approves this device: a link alone signs nothing in.
4. The server sends the browser to `http://127.0.0.1:<port>/callback` with a code,
   or, from a phone, to the app's own scheme, `com.hivepaas.shellwing://server`
   (RFC 8252, 7.1). It sends a code nowhere but a literal loopback address or
   exactly that redirect. Another app that claimed the scheme could catch a code,
   but not use it: the verifier stays on the phone.
5. The app exchanges the code, with its PKCE verifier, for the server's tokens. A
   code works once and lasts two minutes.

Built on the desktop, and on the phones: iOS's browser sheet
(`ASWebAuthenticationSession`) and Android's Custom Tab, as for OneDrive
(`server::AppSignIn`; Settings › Sync › Server). The device-code flow, for when
no browser can open, is not built yet.

The refresh token is the place's device secret, in the vault, as other places'
secrets are, and is known to the server only by its hash. It is not rotated: a
device that lost the answer to a rotation would be signed out for good. It lasts
90 days from its last use. Stopping sync here tells the server; a person can also
revoke a device (`DELETE /api/devices/{id}`, with no page for it yet).

**What a device's token reaches.** Sync, and nothing else. It is refused everywhere
else by default, so an admin's device cannot manage the server, and a handler added
later is closed to it unless it asks otherwise.

**Plans.** shellwing cloud reads an account's plan and limits from the portal,
and keeps them for a while, so a portal outage does not stop anybody already
signed in. The server enforces the limit on every write, so editing the app
cannot raise it.

**Signing in never unlocks data.** Encryption keys come from the user's devices
or recovery key ([vault.md](vault.md)). A compromised portal or server exposes
no hosts or secrets.

## Host limits

Dropped (2026-12-05): no plan limits hosts or devices. What each plan gives,
shellwing cloud included, is in [license.md](license.md).

## Engine

One engine does encryption, merging and conflict handling. A backend only
stores files:

```rust
trait Backend {
    async fn list(&self, prefix: &str) -> Result<Vec<Entry>>;   // name, etag/version
    async fn get(&self, name: &str) -> Result<Option<(Bytes, Etag)>>;
    async fn put(&self, name: &str, data: Bytes, cond: Cond) -> Result<PutResult>; // Cond: Any | IfMatch(etag) | IfAbsent
    async fn delete(&self, name: &str, cond: Cond) -> Result<()>;
    fn capabilities(&self) -> Caps;                                 // conditional writes? push notifications?
}
```

Layout on a backend:

```
shellwing/
  format.json            format version, key ids (never keys)
  records/<ulid>.sw      one encrypted record per host, group, snippet, secret
  devices/<id>.json      last sync per device, to know when tombstones can go
```

One file per record means two devices editing different hosts never touch the
same file.

**Several files at once.** A request to a store over the network takes long
(about 2 s on OneDrive), so a sync reads and writes up to
`Backend::parallel()` files together: 8 for S3, WebDAV, Google Drive,
OneDrive, iCloud and a shellwing server; 1 for a folder and Git, whose files
are local. Each record's write is one piece of work (write, take
in another device's version if refused, write again, remove its other copies),
so records go together but a record's own steps keep their order. Images are sent before any record, as
before. The texts a write lost to another device's become notes in a later
wave, once the wave is written. Once a piece of work fails no other is
started, and the round ends with that error, as one at a time.

**Many records in a request.** A store that saves many records in one
request (iCloud: CloudKit's `modifyRecords`, and `records/modify` through
the web) says how many in `Backend::batch()` (100). The records of a wave
are then kept here first, and written `Backend::replace_all`, a batch at a
time, each answered apart, conditional as a `replace` is. Those another
device wrote meanwhile go on as one at a time: theirs taken in, written
again, on their own. A store that does not batch (the default, 1) gets the
records one by one, `parallel()` at a time, as before. Images are not
batched: they are big, and few at a time.

### Merging

Each field carries a hybrid logical clock (HLC): physical milliseconds, a
counter and the device id.

- **Different fields.** Edits by two devices to different fields both survive.
  Example: A changes `port` while B, offline, changes `tags`.
- **The same field.** The later HLC wins, and the losing value goes to the sync
  log shown in Settings. A note's text is the exception: when two devices
  changed it without seeing each other's change, the losing text is kept as a
  note of its own ([note-conflicts.md](note-conflicts.md)).
- **Deletes.** A delete is a tombstone with its own HLC. An edit made after the
  delete brings the record back. Tombstones are dropped once every device in
  `devices/` has synced past them.
- **Convergence.** The merge is commutative and idempotent, so every device ends
  with the same result whatever order changes arrive in. That holds even on
  stores without locking. If a device's write is overwritten, it still holds its
  own fields; at its next sync it merges them back and writes again.
- **Conditional writes.** Where a backend has them, the engine uses them to avoid
  that extra round:
  - S3 `If-Match` / `If-None-Match`
  - WebDAV ETags
  - A rejected `git push`, which leads to fetch, merge and push

### When it runs

Every place, on every device (`crates/core/src/sync.rs`):

- Every minute while the app runs.
- Right after a change here (a host saved, a secret kept) and on *Sync now*.
- When the app comes back to the front: a phone's app from the background, the
  desktop's window focused again. Not within 15 s of the last sync (by the wall
  clock, which goes on while a phone sleeps), so clicking between windows does
  not sync each time.

A place that can tell of a change only wakes this sooner; without its word, the
minute's sync still takes every change, so a push that is lost, blocked or gone
costs a minute at most:

- **iCloud** on Apple's devices: CloudKit's silent pushes (below).
- **shellwing cloud and the self-hosted server** push changes over a WebSocket
  (`GET /api/sync/spaces/{id}/events`, `Backend::watch`). The app listens to its
  own space while it syncs there, on a thread and a connection of their own,
  and syncs at each message (measured: told 66 ms after another device's write,
  against a local server). The connection is made again when it drops (the
  server ends it hourly), after 5 s, twice as long after each failure, up to
  5 min; once connected again a sync catches up on what went untold. Each
  collection's space is listened to as well, on a connection of its own, as
  the last sync listed them: one listed since is listened to within a second,
  one no longer listed is let go, and one that fails does not cut the others
  off (measured: a member told before another's 37 ms sync there returned,
  against a local server). The device's own writes come back as messages
  too, each a sync that finds nothing new: one small request.
- **Dropbox**: its longpoll, on a thread of its own (below).
- **Git**, with the system's git or libgit2, is asked as Drive and OneDrive
  are (below): `ls-remote` gives the branch's commit there, one small request,
  against the one last fetched or pushed from here (a push of this device's
  moves it too, so its own is no change). The same, and nothing written: the
  clone is what the repository has, and the sync right after fetches nothing,
  so a quiet minute costs an `ls-remote` where it cost a fetch.
- **iCloud on Windows, Linux and Android** (CloudKit Web Services, which has
  no push) is asked as Drive and OneDrive are (below): the zone's feed from
  its token, one request, the round right after taking its answer. A
  `THROTTLED` or `TRY_AGAIN_LATER` lets it be a while, as Drive's quota does.
  Apple's devices are not asked: iCloud's pushes tell them.
- **A folder** (iCloud Drive, Syncthing, Dropbox's or OneDrive's app) on the
  desktop: the system's own events (FSEvents, inotify, ReadDirectoryChangesW,
  through `notify`; `Folder::watch`). What the sync tool brings wakes a sync
  at once, at no cost; events within 300 ms are one (2 s at most, so a tool
  that keeps writing does not hold it off), and hidden files (half-written
  ones, iCloud's placeholders) and reads are none. The folder keeps each
  file's length and modification time as it knows them: as this device wrote
  or removed it, or as it was told of it since. Only what differs is news, and
  is noted then, so a file is told once however the system tells of it: this
  device's own writes come back, Windows tells of a folder for any change in
  it (a hidden file's too), and inotify watches a new folder only once told of
  it, so the files a tool put in it at once come only as the folder. The
  watch takes most of a second to start (FSEvents, measured): the folder is
  looked through before and after, and what came meanwhile is told. Until
  `shellwing/` is there, only its parent is watched, not what is under it (the
  place may be all of iCloud Drive); made by another device's tool, it is
  news. Not on the phones, where the app is in front only while used.
- **Google Drive and OneDrive** can push only to a public HTTPS address (Drive's
  `changes.watch`, Graph's webhooks), which an app has not; Graph's Socket.IO
  push is documented for the drive's root with `Files.Read`, more than the app
  folder's scope, and subscriptions under the app folder were reported refused
  (tried by `against_the_real_onedrive`, which prints what Graph answers). They
  are asked instead (`Backend::has_changes`): the feed the sync reads (Drive's
  changes, OneDrive's delta), from where it was left, says whether another
  device changed a file there. What this device wrote is known here already,
  so it is no change.
  - **While the app is in use** (the desktop's window focused, the phone's app
    in front), every 30 s between the minute's syncs; a sync only when
    something changed. A change comes within about 30 s, plus the feed's own
    delay. In the background, only the minute's sync.
  - **One request a round.** The worker asks before each sync of its own too,
    and the round takes that answer; within a round the feed is asked once,
    where each listing asked it before (four a quiet round, counted on the
    fake). A quiet minute costs one `changes.list` in the background, three
    in use.
  - **Drive's quota is the project's**, shared by every device of every
    person: 1,000,000 units a minute, `changes.list` 100 of them, so 10,000
    rounds a minute in all; more is refused (403, 429) to every device until
    the minute is over. The Standard Tier takes no request for more; the
    Scaled Tier bills. A device whose look is refused as busy lets the place
    be (no look, no sync of the timer's; a change here or *Sync now* still
    goes) for 2 min, twice as long each time it is refused again, up to
    30 min.


**Said in Settings › Sync.** Under the place, after *With …*, the status says
how other devices' changes reach this one (`Hearing`, from the worker, a
`SyncEvent` each time it changes): *changes arrive at once* (a WebSocket or
the longpoll connected, the folder's events watched, iCloud's pushes taken),
*connecting; checked every minute meanwhile*, *checked every 30 seconds while
open* (asked: Drive, OneDrive, Git, iCloud on the web), *busy; checked again in
n minutes*, or *checked every minute*. So a person, and support, can tell a
quick sync from a slow one, and see a push that does not get through. The
watchers set a flag while connected (`Watching::live`); the worker looks at it
at each wake, every 2 s while connecting, so a drop shows within a minute.
## Backends

| Backend | For | Setup | Conflict guard | Build cost |
| --- | --- | --- | --- | --- |
| Local folder (iCloud Drive, Syncthing, Dropbox/OneDrive desktop apps, NAS) | Everyone | Pick a folder | None. The merge also reads "conflicted copy" files the sync tool leaves. | Very low; on Android, through the Storage Access Framework (below) |
| Git (GitHub, GitLab, Gitea, any host) | Developers | Private repo URL; git signs in (token optional) | Rejected push | Medium (the system's `git`) |
| S3-compatible (AWS, R2, B2, MinIO, Wasabi) | Self-hosters | Endpoint, bucket, keys | `If-Match` | Low ([OpenDAL](https://opendal.apache.org)) |
| WebDAV (Nextcloud, Synology, Koofr) | Self-hosters | URL, user, password | ETag | Low (OpenDAL) |
| iCloud (CloudKit private database) | Apple devices | None: the system's Apple ID | Change tag (`ifServerRecordUnchanged`) | Low: designed below; iOS and macOS built |
| Google Drive | Everyone | Sign in with Google | `If-Match` (Drive API v2); a new name is not guarded | Medium: OAuth app registered (Testing), backend designed below |
| OneDrive | Everyone | Sign in with Microsoft | `If-Match` on the file's id; a new name is guarded too (`conflictBehavior=fail`) | Medium: built on the desktop, iOS and Android (personal accounts), below |
| Dropbox | Everyone | Sign in with Dropbox | `update` by rev; a new name is guarded too (`mode: add`); a deleted file comes back | Medium: built on the desktop, iOS and Android (app in Development), below |
| shellwing cloud | Paying users | Wing account sign-in | Full | High (server + portal) |
| shellwing-server, self-hosted | Teams, self-hosters | URL + sign-in | Full | Shared with the cloud ([teams.md](teams.md)) |

Notes:

- **Drive scope.** Use the `drive.appdata` scope: a hidden per-app folder. Google
  classes it as non-sensitive, so only basic verification is needed, not the
  security assessment the full `drive` scope requires.
- **Backend credentials** (Git token, S3 secret) stay on each device: as built
  for S3 and WebDAV, a device secret in the local vault, never synced.
- **iCloud Drive keeps files elsewhere.** On iOS (and macOS before 14) a file
  iCloud Drive keeps only in iCloud is a placeholder here, `.name.icloud`. The
  folder backend lists it as `name`, and reading it asks iCloud Drive for it
  (`startDownloadingUbiquitousItemAtURL`) and waits up to a minute; longer is a
  failed sync, read at the next. Taken as absent, a missing `format.json` would
  start a new vault over the old one. Removing a file removes its placeholder.
- **Git history.** Encrypted records do not delta-compress, so history grows by
  roughly a record per change. Records are small (under 2 KB), so this is fine
  for years.
- **A folder on Android.** Android gives an app no folder of the user's by its
  path. The person picks one in the system's folder picker (Syncthing's, say),
  and the app keeps its `content://…/tree/…` address as the folder
  (`[sync] folder`) with the access the picker gave. The core reaches it
  through a foreign trait the Kotlin side implements over the content
  resolver (`documents::DocumentTrees`, `Folders.kt`), with the files of a
  folder on disk: written aside, then renamed into place. A provider finds
  a file only among its folder's children, so the app keeps what each folder
  held when last listed. Measured on the emulator with the device's own
  storage: start, sync, overwrite, join with the recovery key. Cloud
  providers' folders (Drive, Dropbox) are as their apps offer them in the
  picker, not measured.

**The server's storage.** To a client, shellwing cloud and a self-hosted server
are one more backend: it does not know where the server keeps files.

- **Content** is in a local folder or S3-compatible storage, chosen by whoever
  runs the server, never in the database. A local folder means one instance; more
  need S3.
- **Metadata** is in PostgreSQL: a line per file (`sync_objects`: name, ETag, size,
  clear kind, tombstone, revision) and a space's totals (`sync_spaces`). It holds
  no content, and can be rebuilt from the store, as a record's envelope has its
  id, kind and stamp in clear. It lets the server:
  - check limits on each write without reading the store;
  - answer "what changed since revision N?" without paying for listings;
  - decide conditional writes itself, so they work the same on every store, even
    S3 look-alikes and a folder;
  - record changes for the audit log.
- **A write:** check the limits, read the clear envelope, store the content under
  a new key made of space, name and ETag (nothing there is ever changed), then
  update the line only if its ETag is still what the writer saw. If it is not,
  answer 412 and drop the new content. Then tell the devices over the WebSocket.
  Old content is removed after a delay, and a job removes what no line names.
- A lost change notice is harmless: a client also asks what changed when it
  reconnects, and every so often.

**A server as a backend** (`crates/remote/src/server.rs`). A listing asks only for
what changed since the last revision, so a round with nothing new costs that one
small request and `format.json`, which answers 304. What was read is kept under its
ETag, but for images, as with S3. A refused write forgets what was kept, so that
reading it gives the other device's. Addresses are `https://`, or `http://` on this
machine: tokens go to them.

Build order:

1. The engine plus the local folder backend (built). This exercises the
   engine, and gives iCloud (which has no API on Windows or Linux) and
   Syncthing for free.
2. S3 and WebDAV, through OpenDAL (built: `crates/remote`). Moved ahead of
   the cloud: no server of ours is needed.
3. Git, through the system's `git` (built: `crates/remote/src/git.rs`).
4. A shellwing server (built, on the desktop). Then shellwing cloud and the portal.
5. Google Drive (built, below), then OneDrive (built on the desktop, iOS and Android, below),
   then Dropbox (built on the desktop, iOS and Android, below).

**S3 and WebDAV as built.**

- `Place` names where the vault syncs (a folder, a WebDAV folder, a bucket
  and prefix); `Remote` implements the engine's `Backend` over OpenDAL's
  blocking operator, on a one-thread Tokio runtime of its own. TLS is rustls
  with ring, as russh's, so no C crypto library is built.
- **Fewer requests.** The engine reads every record each round. `Remote`
  keeps each file it read with the ETag its listing gave, and reads again
  only when a listing shows another. A round with nothing new costs a few
  small requests: the listings (`records/`, `pairing/`) and `format.json`.
- **Conditional writes.** A record is written only if it is still as this
  device last saw it: `If-Match` with the ETag of the listing (or of its own
  last write), `If-None-Match: *` for a new one. Refused (412), the device
  reads the record again, merges it in and writes once more, up to three
  times in a sync. S3 does it through OpenDAL; WebDAV through a `PUT` of
  our own, since OpenDAL writes WebDAV without conditions. Where it cannot
  work, the write goes as before and the next round merges:
  - a listing without ETags (some S3 look-alikes), or weak ones (`W/`);
  - a server that says it cannot (405, 501), or refuses six in a row
    though the file was looked at again;
  - a new file refused though it is still not there (a folder not made
    yet, on some WebDAV servers).
  A tag made of size and time (Apache's, dav-server's) misses another
  write of the same size within its time's precision.
- **Credentials** are a device secret in the vault (`keys` table, wrapped by
  the account key, never synced) rather than the keychain, so they work
  where there is no keychain too. The vault opens before syncing anyway.
- Calls that the app makes against the place (starting, joining) run off
  the UI thread: a server may take seconds to answer.

**Git as built.**

- **The system's git** by default: it signs in as the user's git does
  (credential managers, SSH keys and agent). A computer may choose
  libgit2 instead (`engine = "builtin"`, the phones' only git): HTTPS with a
  token, no git to install; then the system's git is never run, even for
  the check of a repository anyone can read. Each has its own clone. Found on
  `PATH` and where installers put it (an app started from the desktop has no
  shell `PATH`); `/usr/bin/git` on macOS only with the Command Line Tools, as
  without them it is a stub that opens Apple's install dialog. 2.31 or newer,
  for `GIT_CONFIG_COUNT`: a token goes as an `http.extraHeader` from the
  environment, never on a command line.
- **Installing it** is offered, never done unasked: `xcode-select --install`
  on macOS, winget on Windows (with its UAC prompt), the distribution's
  command on Linux, to run by hand (it needs sudo).
- **Commands** run with no terminal to prompt on (`GIT_TERMINAL_PROMPT=0`,
  SSH `BatchMode` unless the user set `GIT_SSH_COMMAND` or
  `core.sshCommand`), `LC_ALL=C` to tell errors apart, no console window on
  Windows, and a time limit.
- **The clone** (in the cache folder, per repository and branch) is a cache:
  `git init` with the remote, then each round `fetch --depth 1`, `reset
  --hard` to the remote branch, the engine over its `shellwing/` folder,
  `add`, `commit --no-verify` (no signing, as `shellwing`), `push`. Never a
  Git merge: a refused push starts the round again over the new commits
  (`Backend::refresh` / `publish`, run by `transact`).
- **Commits say nothing of the device:** `Sync from <id>` by
  `shellwing@<id>`, the vault's random device id (its clock stamps' own),
  never the host name, which pairing still shows; and `TZ=UTC`, as a local
  offset says where the device is. A repository may be public, or made so
  later.
- **A public repository** is asked about before the first sync
  (`Git::readable_by_anyone`): `git ls-remote --heads` of the anonymous address
  (an SSH address as `https://host/path`, a user and password left out), with
  an empty `HOME`, `GIT_CONFIG_NOSYSTEM`, no credential helper and no askpass,
  so nothing of the user's signs in (a `url.insteadOf` to SSH would). Only a
  yes counts: a repository that cannot be told (an SSH alias, a local path,
  no answer) is not asked about.
- An empty repository, or one without the branch, starts at the first push.
  A refresh within 2 s of the last with nothing written fetches nothing, as
  pairing and the sync look several times a minute; pairing looks every 5 s
  over Git instead of 2.

## Google Drive

Designed, not built. A person picks *Google Drive*, signs in with Google
once on each device, and the vault syncs with nothing else to set up: no
folder to choose, no desktop Drive app, no keys to type.

### Where the files go

- **The app's hidden folder** (`appDataFolder`), through the `drive.appdata`
  scope only. The person does not see it in Drive and cannot delete a file of
  it by mistake; shellwing cannot see anything else in their Drive. Google
  lists the folder (and its size) under Drive's settings, *Manage apps*, where
  it can be deleted whole.
- **One folder per Cloud project, per Google account.** Every client of the
  project (desktop, iOS, Android) sees the same folder, so the devices of one
  person meet there. The clients must therefore stay in the one project
  (`shellwing`): a client made in another would see an empty folder.
- **Flat.** Each file's Drive name is the engine's path (`format.json`,
  `records/<id>.sw`, `pairing/<file>`); `/` is allowed in a Drive name, and no
  folders are made or looked up.

### The backend

Our own client of the Drive REST API over `reqwest` (already in
`crates/remote`), not OpenDAL's `gdrive` service: that one maps paths to
folders with a lookup per path, picks one file at random where two share a
name, has no listing of changes, and refreshes tokens itself, which Android
cannot use (below).

- **v2 where it has ETags, v3 for the rest.** Only Drive API v2 honours
  `If-Match` (below), and only v2 gives a file's ETag: in a listing, in the
  changes feed, and in the answer to a write. So listing, the changes feed
  and every write (creating a file too, whose answer carries its ETag) go
  through v2; reading, deleting and `about.get` through v3. Should Google retire v2, `replace` writes as a
  folder does and the engine's merge keeps it right, as for a folder.
- **Names to ids.** Drive addresses files by id, and two files may share a
  name. The backend keeps a map of name to id and ETag, built by one full
  listing (v2 `files.list`, `'appDataFolder' in parents`, 1000 a page, fields
  `id, title, etag`), then kept up to date with the changes feed from the
  token taken just before the listing.
- **A round with nothing new** costs one changes call (0.7 s measured), as
  the server's "what changed since" does. A file is read again only when its
  ETag changed since it was read.
- **The changes feed lags 2 to 4 s** (measured: creates, updates and deletes
  all came, each after 2.2 to 3.9 s). A round just after another device wrote
  may miss it; the next one sees it, and `If-Match` keeps the write in between
  from overwriting it.
- **Two files with one name** happen when two devices create the same new
  file at once (Drive does not refuse it). The backend shows the oldest as
  `records/<id>.sw` and each other as `records/<id> (drive <fileId>).sw`: the
  engine already reads such names as copies of the record, merges them, and
  removes the extra ones once it has written ([`file_id`], as for a sync
  tool's conflicted copies). `format.json` and `pairing/` files have one
  writer each, so a second copy of one is a leftover: the newest is read.
- **Writes.** A new file is a multipart `files.create` with
  `parents=[appDataFolder]`; a known one, a media `files.update` of its id; a
  removal, `files.delete`.
- **Conditional writes.** `replace` over a known file is a v2 media update
  with `If-Match: <etag>`. Measured: the current ETag passes; a stale one is
  refused with 412 `conditionNotMet` and the content stays as it was; the
  answer to a write carries the new ETag, so a device need not read its own
  write back. v3 takes `If-Match` and ignores it (a stale one gave 200), so
  it is never used for this. A metadata change moves the ETag too, which
  only costs a needless read. The ETag a write is conditional on is that of
  what this device last read or wrote, never the newest the feed listed: the
  feed may bring another device's write this one has not read, and a write
  on its ETag would overwrite it unmerged (found against the real Drive).
  A **new** file cannot be guarded: Drive has no
  unique names, so two devices creating one name make two files, shown as
  copies (above). A 412 on a file another device deleted (Drive answers 412,
  not 404, to an `If-Match` on a missing id) makes the backend list again.
- **Errors.** 401 refreshes the token once and tries again; a refresh
  refused (`invalid_grant`: signed out, access taken back, or a week gone by
  in Testing) asks to connect again. 429 and 5xx are asked again after 1, 2
  and 4 s, then end the round, which the next sync tries again;
  `storageQuotaExceeded` says the account's storage is full.
- **Which account.** Signing in asks Drive whose account it is (`about.get`:
  its address to show, and its `permissionId`, which an address change
  leaves as it is). The place keeps both (`[sync] google_drive`), and the
  backend refuses a token of another account. A device keeps the id of the
  account its vault last synced with (a device secret, which *Stop syncing*
  leaves): signing in to another asks first, since that account's folder is
  not where the other devices are.
- **A scope unticked.** Google lets a person untick a scope on the consent
  screen; without `drive.appdata` granted, signing in says so and keeps
  nothing.

### Signing in

The OAuth clients are the app's, not the person's: they come with the build
(the project and its clients are set up, in Testing).

- **Desktop** (macOS, Windows, Linux): the installed-app flow, as signing in
  to a shellwing server goes ([`SignIn`], RFC 8252): the browser, a loopback
  redirect to `http://127.0.0.1:<port>`, PKCE, then the code exchanged at
  `oauth2.googleapis.com/token` for a refresh token. The Desktop client has a
  secret, which Google does not treat as one for installed apps; it still
  comes from the build's environment (`option_env!`), not the source, and a
  build without it does not offer Google Drive.
- **iOS:** `ASWebAuthenticationSession` with the iOS client, its reversed
  client id as the redirect scheme, PKCE, no secret. The refresh token goes
  to the core, which refreshes as on the desktop.
- **Android:** Google Identity Services' `AuthorizationClient`
  (`play-services-auth` 22), with the Android client (matched by package and
  signing key). Google no longer gives Android clients a custom-scheme
  redirect, and this flow gives an access token, not a refresh token. The
  spike found:
  - the first time, an account chooser and the consent screen, through the
    activity; then a token whose scopes are `drive.appdata` alone, which
    Drive takes;
  - asked again, on screen, a token at once (in 43 ms), with nothing shown;
  - asked with the application's context only, the app in the background
    (the launcher in front), a token too, which Drive takes. So the core
    asks the Kotlin side for a token whenever it needs one, sync in the
    background included.
  The request names the account (`setAccount`) once one was chosen, so that
  a phone with several Google accounts never asks which again. It needs
  Google Play services; a device without them is offered the other places.
- **In the core**, a token source: a refresh token (desktop, iOS), or a
  foreign trait the Kotlin side implements (Android), as the mobile crate
  already does for other callbacks (`uniffi::export(with_foreign)`).
- **What is kept:** the refresh token is the place's device secret, in the
  vault's `keys` table, never synced, as other places' credentials. Stopping
  sync revokes it (`oauth2.googleapis.com/revoke`). The place shows the
  account's address, from Drive's `about.get` (`user.emailAddress`), which
  `drive.appdata` alone reaches (measured): no other scope is asked for.
- **Joining** from another device is as with any place: sign in to the same
  Google account there, then pair or give the recovery key.

### When it runs

As every place (above), and the changes feed is asked every 30 s between
syncs while the app is in use. Drive's push (`changes.watch`) needs a public HTTPS address to call,
which an app does not have, so it is not used.

### Before people can use it

- **Testing mode** (now): only the test users can sign in, and Google ends a
  refresh token after 7 days, so a device signs in again weekly. Enough to
  build and try it.
- **Production** needs, on the project: an Android client for the release
  signing key (and Play's app-signing key, if it ships through Play); the app
  domain and a privacy policy page on shellwing.app, saying that shellwing
  reads and writes only its own hidden folder and that what it puts there is
  encrypted on the device; then *Publish* and Google's brand verification.
  `drive.appdata` being non-sensitive, no security assessment is needed.

### Tests

- The backend against a fake Drive: a small HTTP server in the tests with the
  calls used (v2 `files.list`, `changes` and media update with `If-Match`;
  v3 `files.create`, `files.get` `alt=media`, `files.delete`, `about`),
  including two files of one name, a stale ETag (412), a deleted file (412),
  a lagging changes feed, 401, 403 and 429.
- Against the real Drive, gated by an environment variable holding a test
  account's refresh token, as the device tests are: a round trip, two
  "devices" writing one record, and the hidden folder emptied after.

### Building it

1. A spike against the real API (done, 2026-12-04): its findings are
   above, marked measured. Names with `/` are kept as they are, and Drive
   keeps two files of one name.
2. The backend and desktop sign-in, with the fake Drive (built:
   `crates/remote/src/gdrive.rs`; Settings › Sync › Google Drive, offered by
   builds made with `SHELLWING_GOOGLE_SECRET`).
3. iOS sign-in (built: `gdrive::AppSignIn`, the iOS client with no secret,
   `GoogleSignIn` for Swift; `ASWebAuthenticationSession` through SwiftUI's
   `webAuthenticationSession`, coming back to the reversed client id).
4. Android sign-in (built: `GoogleDrive.kt`, the core's tokens through the
   foreign trait `GoogleTokens`, `gdrive::set_platform_tokens`). Done before
   iOS, as it could be tried on this machine.
5. Production: the release client, the privacy page, publishing.

## OneDrive

Built on the desktop, Android, iPhone and iPad, for personal accounts
(`crates/remote/src/onedrive.rs`); organizations' accounts are still to
come. A person picks *OneDrive*, signs in with Microsoft once
on each device, and the vault syncs with nothing else to set up, as with
Google Drive. It is the place for people on Windows, and the first one that
reaches an Android phone for them without another app: there, a folder needs
one (Syncthing, Nextcloud) to keep it in step, and before that only Google
Drive did.

The spike (2026-12-04, a personal Microsoft account) measured what is marked
measured below; its script calls Microsoft Graph v1.0 directly.

### Where the files go

- **The app folder**, through `Files.ReadWrite.AppFolder` only (with
  `offline_access` and `User.Read`). Measured: the app reaches nothing else
  in the drive. `/me/drive/root` answers as an empty folder, a folder of the
  person's own is 404, and `/me/drive` itself is 403.
- **Not hidden**, unlike Drive's: it is `Apps/shellwing/` in the person's
  OneDrive (named after the app's display name in Entra), where they see it
  and can delete or move its files. Everything in it is encrypted; a file
  removed there comes back from the devices, as with a folder.
- **One folder per app registration, per account.** Every client of the one
  registration (desktop, iOS, Android) sees the same folder.
- **Real folders.** The engine's names are paths in it (`format.json`,
  `records/<id>.sw`, `pairing/<file>`). Measured: a write to a path makes its
  folders. Names are not case-sensitive in OneDrive; the engine's are lower
  case (ids are hex).

### The backend

Our own client of Graph over `reqwest`, as for Drive.

- **Listing: the delta feed of the app folder**
  (`/me/drive/special/approot/delta`). The first call pages through every
  item; then its `deltaLink` gives what changed since. Measured:
  - each item comes with its `eTag`, its name, and its folder's path
    (`parentReference.path`, `/drive/root:/Apps/shellwing/records`);
  - a deleted item comes with its id only, so the backend keeps a map of id
    to name;
  - a round with nothing new is that one call (2.4 s);
  - an update, a new file and a removal each came in 1.5 to 2.3 s.
- **Every call is slow.** Measured: 0.9 to 4.3 s a request, most about 2 s
  (Drive's took 0.7 s). Four writes one after another took 10.2 s; twelve,
  eight at a time, took 4.0 s. `$batch` (twenty uploads in one request, the
  content in base64) works but took 11.9 s, so it is not used. The backend
  takes eight requests at once (`parallel`, under Engine), as the other
  stores over the network do. A first sync of a real vault still gets timed.
- **Reading** a file's content is a 302 to a download address that takes no
  token. Measured: sending the Graph token there is refused (401); without
  it, the content comes with the item's `eTag` as its `ETag`. `reqwest`
  drops `Authorization` on a redirect to another host; a test keeps it so.
- **A new file** is a `PUT` to its path with
  `@microsoft.graph.conflictBehavior=fail`. Measured: 201 with its `id` and
  `eTag`; a name that exists, 409 `nameAlreadyExists`. Two devices creating
  one name at once: one 201, the other 409. So unlike Drive a new name is
  guarded, and no copies need merging: a 409 reads the other device's file
  and the engine merges as after a refused `replace`.
  `If-None-Match: *` is ignored (it overwrote the file, 200): never used.
- **`replace` over a known file** is a `PUT` to `/me/drive/items/{id}/content`
  with `If-Match` on the ETag of what this device last read or wrote, never
  the newest the feed listed (as found for Drive). Measured: the current one,
  200 and the new ETag; a stale one, 412 `notAllowed`, the content as it was;
  a file another device deleted, 404. **Never
  by path**: an `If-Match` `PUT` to the path of a deleted file made a new
  file (201) instead of refusing. A 412 or a 404 makes the backend look
  again and answer `Ok(false)`.
- **A metadata change moves the ETag** (measured), which only costs a
  needless read.
- **A removal** is a `DELETE` of the id. Measured: `If-Match` stale, 412
  `resourceModified`; a name already gone, 204.
- **Errors.** 401 refreshes the token once and tries again; `invalid_grant`
  asks to connect again. 429 and 503 wait for `Retry-After` (or 1, 2 and
  4 s), then end the round. 507 `insufficientStorage` / `quotaLimitReached`
  say the account's storage is full.
- **Which account.** `/me` (`User.Read`) gives the account's `id`, which
  the place keeps, and its address to show (`mail`, else
  `userPrincipalName`). The backend refuses a token of another account, and
  signing in to another than this vault's last asks first, as for Drive.

### Signing in

The app registration `shellwing` in Entra (2026-12-04): any Microsoft
account, personal or of an organization (`signInAudience`
`AzureADandPersonalMicrosoftAccount`), a public client with no secret, so
its client id is in the source and every build can offer OneDrive.

- **Desktop:** the authorization code flow with PKCE, at
  `login.microsoftonline.com/common/oauth2/v2.0`, through the browser and a
  loopback port, sharing `server::Loopback` with the other sign-ins. The
  redirect registered is `http://localhost`, which Entra matches on any
  port (measured: `http://localhost:43125`).
- **Tokens.** Measured: an access token for 3599 s, and a refresh token
  though the granted scopes listed leave `offline_access` out. **The refresh
  token changes at each refresh**: the backend keeps the new one (the
  place's device secret is rewritten). The one before still worked after
  it changed, so a save lost in between does not sign the device out.
- **iOS** (built: `SyncView.swift`, `MicrosoftSignIn` as on Android):
  `ASWebAuthenticationSession` through SwiftUI's `webAuthenticationSession`,
  coming back to Android's redirect, `com.hivepaas.shellwing://auth` (the
  sheet waits for its scheme, so nothing is registered in Info.plist), PKCE;
  the core keeps and refreshes the token as on the desktop. Not an iOS
  platform on the registration (`msauth.<bundle id>://auth`): that is for
  MSAL, which is not used.
- **Android** (built: `onedrive::AppSignIn`, `SignInTab.kt`): a Custom Tab,
  coming back to `com.hivepaas.shellwing://auth`, a redirect added to the
  registration's *Mobile and desktop applications* platform (2026-12-04).
  `MainActivity` takes it (singleTask, so the tab closes) and the core
  exchanges the code, PKCE as on the desktop: another app claiming the
  scheme could catch a code but not use it. A custom scheme rather than
  Entra's Android platform (`msauth://<package>/<key hash>`), which would
  need each signing key registered: every developer's debug key, the release
  key, Play App Signing's. The core keeps the refresh token as on the
  desktop: no foreign token source, no Google Play services.
- **Stopping sync** forgets the token: Microsoft has no endpoint for an app
  to revoke its own refresh token. The person can take the app's access
  back in their Microsoft account's settings, among the apps given access.

### Accounts of an organization

Not measured: the spike had a personal account only. Before offering them:

- Entra says on the registration that people *cannot grant consent to newly
  registered multitenant apps without verified publishers*: an account of an
  organization needs publisher verification (an MPN id), or an admin there
  to allow the app.
- Graph documents the delta feed of OneDrive for Business as working on the
  drive's root only. If the app folder's is refused, each round lists
  `records/` and `pairing/` instead (`children`, 1000 a page).
- Until measured, signing in with such an account says it is not supported
  yet. As built, sign-in and the backend read the app folder's
  `parentReference.driveType`: any but `personal` is refused.

### Building it

1. A spike against the real API (done, 2026-12-04, a personal account):
   the findings above.
2. The backend and desktop sign-in, with a fake Graph in the tests, as for
   Drive (built: `crates/remote/src/onedrive.rs`; Settings › Sync ›
   OneDrive). The fake has two devices with their own rotating tokens, a
   409 race, a stale ETag, a deleted file, 401, 429 with `Retry-After`, and
   a download host that refuses a token. A test against the real OneDrive
   runs when `SHELLWING_ONEDRIVE_REFRESH` holds a refresh token. Still to
   do: a first sync of a real vault, timed.
3. Android sign-in (built: the Custom Tab above, Settings › Sync ›
   OneDrive on the phone); then iOS (built: the browser sheet, the same
   redirect).
4. An account of an organization: measure, then publisher verification.

## Dropbox

Built on the desktop, Android, iPhone and iPad
(`crates/remote/src/dropbox.rs`). A person picks *Dropbox*, signs in once on each device,
and the vault syncs with nothing else to set up, as with Google Drive and
OneDrive. It reaches people who keep their files in Dropbox on every system,
the Android phone included, without its app or a folder picker.

The spike (2026-12-05, a personal Basic account) measured what is marked
measured below; its script calls the Dropbox API v2 directly.

### Where the files go

- **The app folder**: the app is registered with *App folder* access, so
  its token reaches `Apps/shellwing/` and nothing else, and paths are given
  from there (`/records/<id>.sw`). Measured: a new app's folder lists empty.
- **Not hidden**, as OneDrive's: the person sees `Apps/shellwing/` in their
  Dropbox and can delete or move its files. Everything in it is encrypted; a
  file removed there comes back from the devices, as with a folder.
- **One folder per app, per account.** Every client of the one app key
  (desktop, iOS, Android) sees the same folder.
- **Real folders.** The engine's names are paths in it. Measured: a write to
  a path makes its folders. Names are not case-sensitive (the API gives
  `path_lower` too); the engine's are lower case.

### The backend

Our own client of the API over `reqwest`, as for Drive and OneDrive. Every
call is a `POST`: on `api.dropboxapi.com` with a JSON body, or on
`content.dropboxapi.com` with the arguments in the `Dropbox-API-Arg` header
and the file as the body.

- **Every call takes 0.5 to 1.7 s** (measured), about Drive's, quicker than
  OneDrive's.
- **Listing: `files/list_folder`, recursive, on the app folder.** It gives
  each file's `rev` and `content_hash`, and a `cursor`; `list_folder/continue`
  with it gives what changed since. Measured: 200 files in one page (1.0 s);
  a removal comes as a `deleted` entry with its path. The backend keeps the
  cursor and each name's rev, as OneDrive's keeps its ids.
- **Waiting for a change: `files/list_folder/longpoll`**, which takes the
  cursor and no token, and answers when something changed (or after its
  timeout, up to 480 s). Measured: it answered 1.75 s after a write. Built
  (`Backend::watch`): while the app syncs there, a thread of its own, with a
  Dropbox of its own, takes the latest cursor (`get_latest_cursor`, the
  sync's listing's arguments) and waits there, 30 s at a time (Dropbox adds
  up to 90 s), so a connection a network dropped is found out soon. A change
  wakes a sync, and the cursor moves past it (`list_folder/continue`, its
  entries the sync's to take), so nothing between two waits goes untold. A
  `backoff` in the answer is waited out. A failure or a `reset` cursor
  starts it again from the latest cursor after 5 s, twice as long each time
  up to 5 min, with a sync to catch up. The minute's sync goes on regardless.
- **Reading** is `files/download`: the content as the body, its metadata
  (with its `rev`) in the `Dropbox-API-Result` header. A missing file is 409
  `path/not_found` (measured), which is `Ok(None)`.
- **A new file** is `files/upload` with `mode: add` and `autorename: false`.
  Measured: 200 and its `rev`; a name that exists, 409 `path/conflict/file`,
  so a new name is guarded as on OneDrive, and the engine merges as after a
  refused `replace`. The same bytes as the file there are a 200 that changes
  nothing (the file's rev stays).
- **`replace` over a known file** is `files/upload` with `mode: update` and
  the rev this device last read or wrote, never the newest the feed listed.
  Measured: the current rev, 200 and the new rev; a stale one, 409
  `path/conflict/file`, the file as it was, and no "conflicted copy" made
  (with `autorename: false`; `strict_conflict` changes nothing here). A 409
  makes the backend answer `Ok(false)`.
- **A deleted file comes back.** Measured: `update` with the last rev of a
  file another device deleted makes it again (200), where OneDrive's id
  answers 404. The engine deletes a record only when a vault starts over in
  the place (`start_over_at`), and a record another device writes there
  afterwards is already left alone as not this vault's; so this is allowed
  for. Still, the backend forgets the rev of a name the feed lists as
  deleted, so that its next write is an `add`, which is guarded.
- **`write`** (`format.json`, which is not guarded) is `mode: overwrite`.
- **A removal** is `files/delete_v2`, without a condition, as
  `Backend::remove` has none (with `parent_rev`, measured: a stale rev, 409
  `path_write/conflict/file`). A name already gone, 409
  `path_lookup/not_found`, is success. `delete_batch` answers with a job to
  poll: not used, as removals are rare.
- **One write at a time.** Uploads, commits and removals of one backend wait
  for each other, as Dropbox would make them; reads do not.

### Writing many files

The one place Dropbox differs from the stores before it.

- **Writes at once are refused.** Measured: 24 new files one after another
  took 41.3 s; 4 or 8 at a time took 14 s, but Dropbox answered 429
  `too_many_write_operations` 3 and 12 times on the way (each waited out by
  its `Retry-After`). Dropbox documents writes to one account's space as
  taken one at a time.
- **Upload sessions, committed together.** Each file goes up on its own as
  `upload_session/start` with `close: true` (content only, no path), several
  at once; then one `upload_session/finish_batch_v2` commits them all, each
  entry with its own path and mode. Measured, with no 429 at all:

  | Files | Sessions at once | Sent | Commit |
  | --- | --- | --- | --- |
  | 24 | 8 | 3.6 s | 1.5 s |
  | 200 | 8 | 27.8 s | 5.8 s |
  | 200 | 16 | 15.0 s | 7.4 s |

- **Each entry keeps its guard.** Measured in one batch: a stale `update`
  and an `add` over an existing name failed (`path`), the other entries
  were written. So it is the engine's existing batching hook:
  `Backend::batch` gives how many records a sync hands
  `Backend::replace_all` (as CloudKit's), whose answers are one each, in
  order. Dropbox's `batch` is 1000 (`finish_batch_v2`'s limit), its sessions
  go up 16 at a time, and a lone write is a plain `files/upload`.
- **`parallel` is 16 for reads.** Measured: 189 files read 8 at a time took
  29.3 s, 16 at a time 15.9 s, 32 at a time 8.8 s, with no 429. Writes keep
  out of it: they go through `replace_all`.
- **A first sync of a joined vault** could read the whole folder as one zip
  (`files/download_zip`: measured, 189 files in 3.5 s), then check each
  file's `content_hash` against the listing. Kept for later, if reading
  many at once is too slow on a real vault.

### Signing in

The app `shellwing` on the Dropbox App Console (2026-12-05): *Scoped
access*, *App folder*, with `files.content.read`, `files.content.write`,
`files.metadata.read` and `account_info.read` (measured: the scopes the
token came with). Its app key is in the source, so every build can offer
Dropbox; there is no secret (PKCE).

- **Desktop:** the authorization code flow with PKCE and
  `token_access_type=offline`, through the browser and a loopback port,
  sharing `server::Loopback` with the other sign-ins. **Dropbox matches the
  redirect exactly, port and path**: a random port is refused
  (`invalid_redirect_uri`, measured). So the app registers
  `http://localhost:52819/`, `…:52820/` and `…:52821/` (2026-12-05), and the
  loopback listens on the first free one (`PORTS`). `localhost` is `[::1]`
  too on macOS and Windows, and a browser may try it first: so the port is
  taken on `[::1]` as well, and one another program holds on either is
  passed over, its code never sent there. When all three are taken,
  signing in says so beside the button. The
  listener ignores a request whose `state` is not the one it sent (a
  browser reloading an old page sent one in the spike) and keeps waiting.
- **Every sign-in asks the person to allow the app** (measured: twice in a
  row), unlike Google and Microsoft once they have. While the app is in
  development, Dropbox shows a warning that it is used by few people.
- **Tokens.** Measured: an access token for 14400 s (4 hours); **the refresh
  token does not change** at a refresh (0.8 to 1.5 s), unlike OneDrive's.
- **iOS and Android:** the browser sheet and the Custom Tab, coming back to
  `com.hivepaas.shellwing://auth`, as for OneDrive (`onedrive::AppSignIn`'s
  redirect): registered on the app, and accepted by the authorize page
  (measured: no redirect error). PKCE as on the desktop, and the `state`
  checked when the address comes back. Built: `dropbox::AppSignIn`, the
  mobile crate's `DropboxSignIn`; on Android the Custom Tab of `SignInTab.kt`,
  shared with OneDrive and a server (one sign-in waits at a time); on iOS
  `SyncView.swift`, through SwiftUI's `webAuthenticationSession`. Joining a
  vault there offers *Start over here* on every device, as at every place.
- **Which account.** `users/get_current_account` (`account_info.read`)
  gives the `account_id`, which the place keeps, and the address to show.
  Signing in to another than this vault's last asks first, as for Drive.
- **Stopping sync** revokes the token (`auth/token/revoke`), then forgets it.
- **Errors.** 401 `expired_access_token` refreshes the token once and tries
  again; `invalid_grant` asks to connect again. 429 waits its `Retry-After`,
  then ends the round. 409 `insufficient_space` says the account is full.

### Before people can use it

- **Development** (now): up to 500 accounts can sign in, but Dropbox asks for
  production approval within two weeks of the app's 50th. Enough to build
  and try it.
- **Production** is Dropbox's review of the app: a description of it,
  screenshots, the privacy policy on shellwing.app, saying that shellwing
  reads and writes only its own folder in Dropbox and that what it puts
  there is encrypted on the device.

### Accounts of a team

Not measured: the spike had a personal account only. A Dropbox Business
member's app folder is in their own space, and the API documents the
`Dropbox-API-Path-Root` header for team spaces, which an app folder does not
need. Until measured, a team account is let in and its first sync watched.

### Building it

1. A spike against the real API (done, 2026-12-05, a personal account): the
   findings above.
2. The backend and desktop sign-in, with a fake Dropbox in the tests, as
   for OneDrive: two devices, a stale rev, an `add` race, a deleted file
   written again, 429 `too_many_write_operations` with `Retry-After`, a
   batch with one entry refused, an expired access token, a redirect on the
   wrong port. A test against the real Dropbox runs when
   `SHELLWING_DROPBOX_REFRESH` holds a refresh token (built: Settings ›
   Sync › Dropbox; against the real Dropbox, a vault of 21 hosts started in
   6.6 s, and a second device joined and synced in 7.3 s). Still to do: a
   first sync of a large vault, timed.
3. The longpoll, so an open device takes a change in seconds (built; the
   real Dropbox's answer is timed in `against_the_real_dropbox`).
4. Android, then iOS sign-in (built: Settings › Sync › Dropbox on the
   phones), the same redirect as OneDrive.
5. Production approval, before Dropbox is offered beyond the developers.

## iCloud

A person on an iPhone, an iPad or a Mac picks *iCloud* and the vault syncs:
no sign-in (the system's Apple ID), no folder, nothing typed. On Linux,
Windows and Android they sign in to their Apple ID in a browser, and the app
reaches the same records through CloudKit Web Services (below), with what
that costs said where they pick it.

### Where the files go

- **The app's zone in the person's CloudKit private database**, in the
  container `iCloud.com.hivepaas.shellwing`, the zone `shellwing`. The
  person's iCloud storage holds it; nobody else, Apple's servers included
  for what is encrypted, reads it.
- **A record per file**, of type `File`, named by the engine's path
  (`format.json`, `records/<id>.sw`): names with `/` are kept as they are.
  The bytes go in `data`; past 700 KB, in `asset` (a record holds about
  1 MB in all, measured).

### The backend

Rust holds the logic (`crates/remote/src/icloud.rs`); the platform only
reaches CloudKit, through the trait `CloudStore` (iOS: `CloudKitStore.swift`
behind the foreign trait `ICloudStore`; macOS: `crates/cloudkit`; set with
`icloud::set_platform_store`; Linux, Windows and Android: `icloud::WebStore`,
through the web, below).

- **Few round trips.** A CloudKit request takes 0.4 to 0.6 s (measured), so
  files are not read one by one: the zone's changes feed
  (`recordZoneChanges` with a change token) gives whole records, kept by
  name, and a round with nothing new costs that one call (measured on the
  Simulator). Every round begins with the engine's `refresh`; the worker's
  pairing look, folder check and sync, back to back, would ask three times,
  so rounds begun within 5 s of the last ask are one. Another device's save
  in those seconds comes at the next round, and a save over it is refused
  all the same. A token CloudKit forgot (`changeTokenExpired`) lists
  everything again.
- **Conditional saves.** A record's version is its change tag, and its
  archived system fields, which the platform needs to save over exactly that
  save of it; Rust keeps them opaque. A replace is conditional on the version
  this device last read or wrote (`ifServerRecordUnchanged`), a new record on
  there being none; CloudKit refuses either with `serverRecordChanged` when
  another device saved first (measured), and the feed brings theirs.
- **Whose iCloud.** `[sync] icloud = { account_id = "…" }`: the account's
  user record name in the container, taken when connecting. Another Apple ID
  signed in later is refused, not synced with.
- **Told of changes.** Once the account is checked, the place asks the
  platform to `watch`: it saves the private database's subscription
  `shellwing-changes` (`CKDatabaseSubscription`, a silent push:
  `shouldSendContentAvailable`) and registers the app for pushes. The app
  hands each push to `icloud::changed`, which counts it and wakes the sync
  worker: a feed asked before the last notice is not trusted as fresh, so
  the sync asks again, at once. iOS: `CloudNotices.swift`, the app's
  delegate, also waits for that sync in the background (`sync_and_wait`, 25
  of the 30 s iOS gives). macOS: GPUI owns the application delegate, so
  `crates/cloudkit` adds `application:didReceiveRemoteNotification:` to its
  class before the app runs. A `watch` that fails is asked again at the
  next round; until then, and where pushes do not come, the minute's sync
  finds the changes.
- **Several at once.** A save takes about half a second, so a sync reads
  and writes up to eight files together (`Backend::parallel`); the reads
  wait for one ask of the feed.
- **Records in batches.** A sync saves records 100 a request
  (`CloudStore::save_all`, `BATCH`), and at most `BATCH_BYTES` (1 MB) of
  them, one bigger on its own: a first sync of a big vault takes a few
  requests, not one a record. On the devices one `CKModifyRecordsOperation`
  (`ifServerRecordUnchanged`, not atomic), each record answered apart: a
  refused one is `Changed` as on its own, a missing zone is made and those
  records saved again. A save over whatever is there (`Expect::Any`, none
  in a sync) goes on its own, as its save policy differs.

### Through the web: Linux, Windows, Android

CloudKit Web Services reach the person's private database over HTTPS, with
an API token of the container's and the person's sign-in. The spike
(2026-12-05, Development, a script calling the REST API from Linux) measured
what is marked measured below.

**What it reaches.** The same zone and records as the apps on Apple devices
(measured: `zones/list` gives `shellwing`, and `records/changes` the seven
records the iOS Simulator saved, `File` with `data` as bytes, each with its
`recordChangeTag`). So a vault syncs across an iPhone, a Mac and a Linux
desktop alike, in one environment.

**The backend** is `icloud::WebStore`, a `CloudStore` of our own over
`reqwest` in `crates/remote`; the rest of `icloud.rs` is shared.

- **The feed**: `records/changes` with the zone's `syncToken` (measured:
  44 characters; given back, only what changed since).
- **A version is the record's change tag**; `Version::fields` stays empty,
  which only the platforms' stores read.
- **Saves are conditional** as on the devices (measured, `records/modify`):
  - `create` of a name that exists: `CONFLICT`, "record to insert already
    exists";
  - `update` with the tag this device last read or wrote: done, the new tag;
    with an older one: `CONFLICT`, "client oplock error";
  - `delete` with a stale tag: `CONFLICT` too; `forceDelete` of a record
    already gone: done.
- **Past 700 KB, an asset**: `assets/upload` gives an address, the bytes go
  there, and the record is saved with its receipt; reading follows the
  `downloadURL` the feed gives. Measured: 1 MiB up in 6.2 s, down in 1.7 s,
  the same bytes.
- **One write at a time.** A request takes 0.6 to 1 s (measured). Reads go
  together (eight lookups at once: all done in 0.8 s), but two writes to
  the zone at once are refused, one of them `409 TRY_AGAIN_LATER`, "Sync
  zone CAS Op-Lock failed" (measured: of eight at once, two went through).
  So `WebStore` writes one request at a time, and on `TRY_AGAIN_LATER` (which
  another device's write can cause too) waits 1, 2 and 4 s, then ends the
  round. Eight saves one after another took 7 s.
- **Batches.** `records/modify` takes many records in one request, not
  atomic, each answered apart (measured: 50 in 2.2 s, 200 in 4.6 s), so
  `save_all` sends a sync's batch (100) as one request's operations, each
  record's `CONFLICT` a `Changed` of its own.

**The person's sign-in** is a web auth token, which the store sends with
every request.

- **It changes**: every answer carries the next one
  (`X-Apple-CloudKit-Web-Auth-Token`, measured), which the store keeps
  as the place's device secret, saved when a round ends. **The ones before
  keep working** (measured: the first, used again after later ones were
  given, minutes on), so an answer lost on the way, or the app stopped
  before saving, does not sign the device out, and reads can share one.
- **How long it lasts**: Apple says 30 minutes, or two weeks with *Keep me
  signed in* ticked on its sign-in page. Being measured: whether a token
  still works after hours, and whether one kept up to date lasts longer
  than the sign-in's two weeks.
- **Signed out**, `421 AUTHENTICATION_REQUIRED` with an address to sign in
  at: the place says to sign in again, and Settings › Sync offers it.
- **Signing in** is Apple's page in the browser, the Apple ID and password
  typed there every time (measured: a second sign-in in the same browser
  asked for them again), and a two-factor code when Apple asks. The page
  then sends the browser to the API token's callback with `ckWebAuthToken`
  in its query. The callback is one of:
  - `https://` an address of ours: not used. The token would reach our
    server in the query, and its logs would hold one that keeps working.
  - `http://localhost`: not used. Measured, Apple drops the port: the
    callback set as `localhost:8765/icloud` was sent to
    `http://localhost/icloud`, twice. Port 80 needs root on Linux.
  - `cloudkit-icloud.com.hivepaas.shellwing://`, a scheme of the app's own:
    **used**, as `cloudkit-icloud.com.hivepaas.shellwing://signed-in` (the
    CloudKit Console refuses the scheme with nothing after it). Measured on
    Linux (Chrome, 2026-12-05): Apple sends the browser there with
    `?ckWebAuthToken=…&ckSession=…`; Chrome asks once whether to open
    `xdg-open`, and the app on the right config has the token a moment
    later.
    - Android: the sign-in opens in a Custom Tab, and an intent filter on
      the scheme brings the token back.
    - The desktop registers the scheme for the person when they sign in:
      on Windows under `HKCU\Software\Classes`; on Linux a `.desktop` file
      in `~/.local/share/applications` and `xdg-mime default`. The browser
      starts `shellwing <address>`, which hands it to the open app as any
      second start does (one app per config, #299). A directory
      `$SHELLWING_CONFIG_DIR` chose goes in the Linux command
      (`env SHELLWING_CONFIG_DIR=…`), as `shellwing mcp` is told it; not on
      Windows, where setting it goes through `cmd` and the address's `&`
      would break it: pasted there.
    - Where nothing answers the scheme (a browser that will not open it),
      the address the browser shows can be pasted into the app.
- **Whose iCloud**: `public/users/caller` gives the user record name, the
  same `account_id` as the devices' (measured: one `_…` name, from the web).
- **The API token** goes in every request's address and is no secret (web
  pages carry theirs); each environment has its own, in the source, its
  callback on the scheme: *shellwing spike (web services)* in Development,
  *shellwing (web services)* in Production (made 2026-12-05).
- **Signed in again**: Apple ends a web sign-in now and then (421).
  Settings › Sync then has *Sign in to iCloud again*, which replaces the
  place's secret only (the same Apple ID, else refused) and syncs.
- **Starting over**: the zone is the app's own and cannot be deleted by
  hand off Apple devices; joining offers *Start over here*, as at every
  place (on the Mac too).

**What it costs, said when picking iCloud there:**

1. Sign in to your Apple ID in the browser on this device, and again when
   Apple ends it: at least every two weeks.
2. Slower than on an Apple device, and a first sync of a big vault takes
   minutes.
3. As elsewhere, changes come on focus and every few minutes, not at once.

### Environments

CloudKit has a Development and a Production environment, each with its own
data. A Developer ID-signed Mac app may use Production only (its profile
allows nothing else), so every build on an Apple device uses Production, iOS
debug builds too (`com.apple.developer.icloud-container-environment`): the
devices meet there. Linux, Windows and Android use Development in debug
builds and Production in release ones, each with its API token. The schema
(`File`: `data` bytes, `asset` asset) was made by saves in Development and
deployed to Production in the CloudKit Console; a new field must be
deployed the same way before a build saves it.

Pushes have environments of their own (`aps-environment`): iOS builds Xcode
signs ask for development, which an App Store export turns to production;
the Mac's Developer ID build asks for production
(`com.apple.developer.aps-environment`), which its profile must allow: the
App ID has Push Notifications on. CloudKit sends its pushes itself: no APNs
key or certificate of ours.

### Building it

1. A spike against the real CloudKit (done, 2026-12-04, on the iOS
   Simulator): measured as above.
2. The backend with a fake store, and iOS (built).
3. The desktop on macOS (built: `crates/cloudkit`, through
   `objc2-cloud-kit`, offered only to a build signed with the container's
   entitlement, as CloudKit stops a process that asks for a container it is
   not entitled to). Its Developer ID profile allows Production only.
4. Changes pushed at once (built: `CKDatabaseSubscription` and silent
   pushes, above). The subscription and the push registration are measured
   on the iOS Simulator; a push from another device's save is not yet.
5. Linux, Windows, Android, through the web:
   1. A spike against CloudKit Web Services (done, 2026-12-05): measured as
      above; how long a token lasts, being measured.
   2. `WebStore`, with a fake CloudKit in the tests (a stale tag, a create
      that exists, `TRY_AGAIN_LATER`, the token changing, 421, an asset)
      (built, #362); the desktop's sign-in and the scheme on Linux and
      Windows; Settings › Sync › iCloud there, with what it costs (built;
      run end to end on Linux: sign-in, starting over, a restart syncing
      with the kept token).
   3. Android: the Custom Tab and the intent filter (built; run end to end
      on an emulator: sign-in, starting over, a restart syncing with the
      kept token). Its Rust library is built in release by default, which
      reaches Production, where the Apple devices sync: to try it against
      Development, build with `scripts/build_android.sh --debug`.
   4. Batched writes, for a first sync (built: `Backend::replace_all`,
      `CloudStore::save_all` on every store).
   5. Production's API token, so release builds offer it (built).

[`file_id`]: ../../crates/vault/src/sync.rs
[`SignIn`]: ../../crates/remote/src/server.rs
