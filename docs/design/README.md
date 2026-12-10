# Design notes

How shellwing stores, syncs and protects data, as agreed in October 2026. These
are decisions to build against, not descriptions of code that exists: none of
it is implemented yet. Questions still to settle are marked **Open**.

| Note | Covers |
| --- | --- |
| [ai-notes.md](ai-notes.md) | Notes an AI agent may read and add to, through the hosts given it |
| [ai-snippets.md](ai-snippets.md) | Snippets an AI agent may list and run, through the hosts given it |
| [ai-sudo.md](ai-sudo.md) | sudo's password for an AI agent's command, typed by the person, never seen by the agent |
| [ai-transfers.md](ai-transfers.md) | Files copied between this computer and a host for an AI agent, within folders the person gives |
| [ai-read-tab.md](ai-read-tab.md) | An AI agent reading a pane's text, allowed per pane for 15 minutes |
| [ai-http.md](ai-http.md) | AI clients over MCP's Streamable HTTP on loopback, beside stdio: the port, and when it is taken |
| [app-store.md](app-store.md) | The Mac App Store build: the sandbox, MCP, Plus as an App Store subscription |
| [collections.md](collections.md) | Hosts and secrets an organization shares, end-to-end encrypted |
| [collections-format.md](collections-format.md) | Their identities, wrapped keys and records, byte for byte, with test vectors |
| [config.md](config.md) | Files on disk, their formats, settings precedence |
| [import.md](import.md) | Hosts read from other SSH clients into `hosts.toml` |
| [note-conflicts.md](note-conflicts.md) | A note changed on two devices: both texts kept |
| [note-images.md](note-images.md) | Images in notes: attachments, their sync and removal |
| [license.md](license.md) | Free, Plus, Pro and Business: what each gives, the key, Settings › License |
| [sync.md](sync.md) | Accounts, the sync engine, backends |
| [teams.md](teams.md) | Organizations, sharing, the self-hosted server |
| [vault.md](vault.md) | Secrets, the key hierarchy, encryption, local storage |

Principles shared by all of them:

- **Works without an account.** Signing in only adds shellwing's own cloud sync
  and team features.
- **End-to-end encrypted sync.** Servers and storage backends hold ciphertext.
  Signing in proves who you are; it never unlocks data.
- **One sync engine.** shellwing cloud, a self-hosted server, Git, S3 and a
  plain folder are all backends of the same engine.
- **OpenSSH stays the reference.** `~/.ssh/config` and `~/.ssh/known_hosts` are
  read as `ssh` reads them; `~/.ssh/config` is never written.
