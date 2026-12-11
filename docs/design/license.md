# Plans and the license

Agreed 2026-12-05. shellwing is free to use, with Plus for syncing through
the services people already use and for AI and session logs without limits.
Pro and Business come with shellwing cloud and are shown, but not sold, until
it opens.

## Plans

| | Free | Plus | Pro | Business |
| --- | --- | --- | --- | --- |
| Price | – | $1.99 a month, $19.99 a year | $2.99 a month, $29.99 a year | $3.99 a person a month, $39.99 a person a year |
| On sale | – | Yes | Coming soon | Coming soon |
| Sync through a folder, WebDAV, S3, Git, a shellwing server | ✓ | ✓ | ✓ | ✓ |
| Sync through Google Drive, OneDrive, iCloud, Dropbox | – | ✓ | ✓ | ✓ |
| Sync through shellwing cloud | – | – | ✓ | ✓ |
| Hosts given to AI | 2 | No limit | No limit | No limit |
| AI activity log | ✓ | ✓ | ✓ | ✓ |
| Session logs | – | ✓ | ✓ | ✓ |
| Shared hosts and secrets, an organization ([teams.md](teams.md)) | – | – | – | ✓ |

Each plan has everything of the one before it.

- **Hosts and devices are not limited** on any plan. The host limits drafted
  in [sync.md](sync.md) are dropped.
- **Free still syncs.** A folder kept in step by Dropbox, OneDrive or iCloud
  Drive's own app is a folder, and free. What Plus adds is signing in to the
  service, with nothing else to install: the only way on Android, and the only
  way to reach iCloud from Windows, Linux or Android.
- **The AI activity log is free on every plan.** It is what an agent ran, and a
  person who gives a host to an agent has to be able to read it back.
- **Hosts given to AI** count once each, whichever clients hold them, and
  *Local terminal* counts as one. A paused grant counts.
- **Session logs** are *Start Logging* and `[log] always`.
- **Pro is Plus with shellwing cloud.** **Business is Pro for an
  organization**, by the person: its seats, shared collections and admins
  ([teams.md](teams.md)).

**The yearly price** is 10 months of the monthly one, which the pricing page
says. Paddle takes 5% and $0.50 a payment: about 30% of a $1.99 month and 7.5%
of a $19.99 year, so the year is the one shown first.

**A trial:** 14 days of Plus, once per account, started from the portal's
account page, as packwing's. Its key says it is a trial, and Settings ›
License shows *Trial, until …*; past it, Free.

## Where a limit applies

A limit **stops what is started**, not what runs. Nothing is deleted, and
nothing is locked away:

| Without Plus | What happens |
| --- | --- |
| Choosing Google Drive, OneDrive, iCloud or Dropbox in Settings › Sync | Their chips say *Plus*. Connecting says what Plus is, with *Buy* and *Enter a key* |
| A device already syncing through one of them (a license ended) | The round does not run. The cloud is orange, and Settings › Sync says *Sync through Dropbox needs Plus*, with *Renew* and *Stop syncing*. The vault and the place are left as they are, and syncing goes on once a key is back |
| Giving a third host to AI | *Give hosts…* says *2 of 2 hosts on Free*, and gives none over it. The hosts given before stay given |
| *Start Logging*, or a session opening with `[log] always` | It does not start, and the pane's menu says *Session logs need Plus*. Logs written before stay, and open |

Nothing else changes with the plan: a policy or a security feature is never
turned off by a bill.

**Before this,** 0.6.0 and earlier gave every host and logged every session
freely. Those users are few, so no exception is made for them: from the
version with plans, they are Free until they hold a key. Hosts they gave stay
given, and logs written stay; Google Drive, OneDrive, iCloud and Dropbox came
in 0.6.0, so nobody synced through them before plans existed.

## The key

The portal issues the key, as it does for packwing and Tracewing
(`hivepaas-portal`, `base/product.go`). A new product there, `shellwing`, the
app:

- **Bound to an account**, delivered as a **key** checked offline, under its
  own signing context, `shellwing-license-v1`, so that no other product's key
  can pass for it. The key pair is the one every product shares.
- **Plans**, named with the app first, since the portal sells several apps and
  a plan's ID is the portal's alone (`pro` is packwing's and Tracewing's):
  - `shellwing-plus`, "Plus": a subscription, monthly or yearly, and the
    trial's plan;
  - `shellwing-pro`, "Pro", and `shellwing-business`, "Business" (by the
    seat), not sold until shellwing cloud opens.

  Paddle's prices say `{"product": "shellwing", "plan": "shellwing-plus",
  "period": "monthly"}` (or `"yearly"`), and the catalog's products carry the
  app's name, "Shellwing Plus", so that a receipt says what was bought. The app
  shows the plan's name alone.
- **One key for every device** of the person: the desktop and Android. Keys are
  not counted per device.
- A key carries its plan, who it is issued to, and when it ends; past its end
  and the portal's grace (30 days), it is Free.

`shellwing-server`, the license of a server somebody hosts, stays its own
product ([teams.md](teams.md)): the app's key does not license a server, nor a
server's the app.

**The check** is in `crates/core` (`license`), where the desktop and the phones
both reach it. It is packwing's `crates/license`, with shellwing's context:
the portal's two signatures (Ed25519 and ML-DSA-65), the public keys built in,
the development keys in debug builds only. It never asks a server whether a key
is valid. A key is the same signed envelope as the list of releases, which
`crates/signed` opens for both; its tests read keys the portal's own signer
made (`crates/core/testdata/license`). A debug build can ask another portal,
one signing with the development keys, with `SHELLWING_PORTAL`.

**The refresh.** A monthly key ends with its month, so the app asks the portal
for a newer one (`POST /api/licenses/refresh`, with the key) once a day and when
*Refresh* is clicked, and keeps the answer: a renewal, a change of plan or a
cancel reaches the device within a day. The request carries the key and nothing
else. Settings › License can turn it off; the key then lasts to its end. The
privacy policy says so before it ships.

The code is free software, so this asks people to pay rather than stopping
them, as [teams.md](teams.md) says of the server: anyone may build shellwing
without the check. The builds that can sign in to Google, Microsoft, Apple and
Dropbox are the released ones, which hold the apps' client IDs and secrets.

## Settings › License

A page of its own, just before About, as packwing's:

- **The plan**: Free, Plus (or a trial), with what it gives, in a line.
- **For a key:** issued to, until when (*Until …*; past it, *Ended …* with the
  days of grace left, then *Free since …*: a key does not say whether its
  subscription renews), and *Refresh*, *Remove*.
- **Without one:** the plans and their prices, *Buy Plus* (the portal's
  `/pricing/shellwing`, which sells it and starts the trial; shellwing.app's
  pricing page, when it is made, leads there too), and a field to paste a key,
  with *Activate*.
- **Manage subscription** opens the account's subscriptions on the portal.
- The key is kept in the vault, as the device's own, and **does not sync**:
  each device takes it once.

The Mac App Store's build sells Plus as an App Store subscription and still
takes a key; its page is in [app-store.md](app-store.md).

Android has the same page under Settings, through the mobile crate. So has the
iPhone, with Plus as an App Store subscription besides the key, as the Mac App
Store's build ([app-store.md](app-store.md)): one record, a subscription bought
on either is Plus on both.

## What else changes

- **Settings › Sync** marks the four services *Plus* on Free, and shows the
  place paused when its plan ended.
- **Hosts given** shows *n of 2* on Free.
- **The pane's menu** shows *Start Logging* with *Plus* on Free.
- **The upsell** is one sentence and a button where the limit is met, never a
  dialog that comes back by itself.
- **shellwing.app/pricing**: the four plans, Pro and Business *Coming soon*.
- **The portal:** the `shellwing` product, its prices in Paddle (sandbox, then
  live), its page `/pricing/shellwing`, and Paddle's approval of shellwing.app
  (prices, terms, privacy and refund pages, a contact).

## Order

1. The portal: the `shellwing` product, its plans and trial, the sandbox
   catalog.
2. `crates/core`'s `license`: the check, the refresh, its tests with keys
   signed by the development pair.
3. Settings › License on the desktop: paste, refresh, remove, buy.
4. The limits: the four services in sync, hosts given to AI, session logs, each
   with its UI test.
5. Android: Settings › License and the same limits, through the mobile crate.
6. On sale: the live catalog, the pricing pages, Paddle's approval, the privacy
   policy's line on the refresh.
