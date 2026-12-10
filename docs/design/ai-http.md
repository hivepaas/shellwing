# AI clients over HTTP

An AI client reaches shellwing today by starting `shellwing mcp`, which hands
its MCP messages (stdio) to the app over a socket only the person may open
(a named pipe on Windows): [socket.rs](../../crates/core/src/ai/socket.rs).
This note adds a second way in: MCP's Streamable HTTP, on this computer's
loopback. stdio stays the default and the one suggested.

## Why, and why not instead

HTTP helps where starting `shellwing mcp` does not work well:

- **The path to shellwing moves.** A stdio config holds the full path of the
  program (an app started from a dock has no `PATH`). An AppImage, a Flatpak
  or Snap, a Mac app moved to another folder, an update that renames it:
  the config breaks. A URL does not move.
- **The agent runs somewhere else on this computer**, where there is no
  `shellwing` to start: WSL, a dev container, a VS Code remote. Where that
  place reaches this computer's `127.0.0.1` (below), a URL works.
- **A client that only takes a URL**, or a person who would rather paste one.

What stdio keeps that HTTP loses, and why stdio stays the default:

- **Only the person can open the socket.** A port on `127.0.0.1` is open to
  every program on the computer, other people's too on a shared one, and to
  web pages through DNS rebinding. The client's token is all that stands
  there (below).
- **Up while the app is closed.** `shellwing mcp` answers `initialize` and
  lists its tools with the app closed, so a client counts it as up and a
  tool called later reaches the app once it is open. A URL with nothing
  behind it is down: many clients mark the server failed until it is
  connected again by hand.

## Transport

[Streamable HTTP](https://modelcontextprotocol.io/specification/2025-06-18/basic/transports#streamable-http)
at `http://127.0.0.1:<port>/mcp`. The old HTTP+SSE transport (2024-11-05) is
not served.

- **`POST /mcp`**: one JSON-RPC message or a batch, answered by
  `mcp::answer` as a line from the socket is. A request answered at once,
  with no progress said, gets `application/json`. One that says progress
  while it runs (`run` waiting, a transfer) gets `text/event-stream`: its
  `notifications/progress`, then its answer, then the stream ends.
  Notifications and responses alone get `202 Accepted`.
- **`GET /mcp`**: `405`. shellwing sends nothing a request did not ask for
  (no `listChanged`, no requests to the client), so there is no stream to
  open.
- **Sessions.** `initialize` is answered with an `Mcp-Session-Id` (random,
  128 bits); a later request without it, or with one not known, gets `400`
  or `404` as the spec says. `DELETE /mcp` ends it. A session unused for 30
  minutes ends by itself. While one is open, the client shows as connected
  in Settings › AI, as a socket open does (`Hub::client_connected`).
- **`MCP-Protocol-Version`** is read and checked as the spec says; none is
  taken as 2025-03-26.

The client's messages reach the same `Hub` as the socket's: grants, paused
clients, AI activity and sudo work as they do. Nothing in the tools changes.

## Who may call

- **The client's token, as a bearer.** `Authorization: Bearer shw_…`, the
  same token the client has for stdio: one client, one token, whichever way
  it comes in. Compared in constant time, through its SHA-256 as kept in
  `state/ai.json`. No token, or one not known: `401`, with the reason the
  socket gives in its body.
- **Loopback only.** Bound to `127.0.0.1`, never `0.0.0.0` or `::`. There is
  no setting for another address (below, *Not now*).
- **No browser.** A request with an `Origin` header is refused (`403`): no
  client sends one, and a page in a browser always does. `Host` must be
  `127.0.0.1:<port>` or `localhost:<port>`, else `403`, against DNS
  rebinding. No CORS headers, ever.
- **Tokens guessed.** After 10 refused tokens in a minute, every refused one
  waits a second before its answer; each is in AI activity once a minute at
  most ("refused N calls with a token not known, over HTTP").
- **A request is at most 16 MB**: the most `write_file` takes is 8 MB
  (`MOST_WRITE`), about 11 MB in base64, with room for the rest.

What stays open: **a program that takes the port before shellwing does gets
the tokens the clients send.** Nothing prevents that on a loopback port. So
the HTTP endpoint is **off until the person turns it on**, Settings › AI says
"On a computer shared with others, use stdio" beside it, and a client's
token, once given away, is taken back with *Remove* as it is today.

## The port

**27193**, the same on every computer, unless the person sets another.

- **Fixed, not chosen at each start.** A config pasted into a client holds
  the URL: a port that changed with each start would break every config
  each time shellwing opened.
- **27193** is in a range IANA lists as unassigned (27018–27344, checked
  2026-12-10), is under 32768 (Linux takes its ephemeral ports from 32768
  to 60999, Windows and macOS from 49152), and is none of the ports dev
  tools and servers take by default (3000, 5173, 8000, 8080, 9000…) or
  shellwing takes already (Dropbox's sign-in, 52819).
- **Configs say `127.0.0.1`, not `localhost`**: some clients resolve
  `localhost` to `::1` first, where shellwing does not listen.

### When the port is taken

shellwing **never moves to another port by itself.** The configs pasted into
clients would still name the old one, and whatever holds it would get their
tokens.

1. **At start, or when the person turns it on**, shellwing binds the port.
   If it is in use, it asks what is there, at `GET /mcp/whoami`:
   - **Another shellwing** answers with its config directory's tag (as the
     Windows pipe's name has it): "Port 27193 is used by another shellwing
     (its config: …)". A second app on another `SHELLWING_CONFIG_DIR`, or a
     development build beside the installed one.
   - **Anything else**: "Port 27193 is used by another program." **Later:**
     its name, where the system says (`/proc/net/tcp` on Linux, `lsof` on
     macOS, `GetExtendedTcpTable` on Windows).
2. **Settings › AI marks the endpoint** with the reason, in red, and says it
   once in a notice. stdio is not touched.
3. **Try again**, beside it, and shellwing tries by itself every 30 seconds:
   a program that lets the port go is followed by shellwing on it, the
   configs still right.
4. **Use another port** takes the first free one above it, keeps it
   (`state/ai.json`), and marks each client whose config shown last was the
   HTTP one: **"its config changed: copy it again"**, until it is shown
   again.

A port typed by the person is checked the same way before it is kept: in
use, it is said, and not kept.

## Settings › AI

**HTTP endpoint**, a section of its own, after the hosts given (giving
hosts, the page's usual work, stays at the top):

```
HTTP endpoint     [ Off | On ]
                  ● http://127.0.0.1:27193/mcp
                  Port [ 27193 ]
                  On a computer shared with others, use stdio.
```

- The dot: green while it listens; red, with the reason and *Try again* /
  *Use another port*, when it cannot (above).
- The port: typed, or − and +, as the AI activity's size is.
- Kept in `state/ai.json`: `"http": {"on": true, "port": 27193}`; nothing
  while it was never turned on.

**A client's config** (*Add client*, and *Show config* after) gets a
choice above it:

```
Connection   [ Started by the client (stdio) | HTTP ]
```

- **HTTP** shows the config with the URL and the bearer header in it. With
  the endpoint off, it says so, with *Turn it on* beside it.
  Under it, a line says what HTTP costs (*Up while the app is closed*,
  above): shellwing has to be open when the client starts, or the client has
  no shellwing tools until it reconnects; over stdio it has them always.
- Each client's line says how it is connected now (*over stdio*, *over
  HTTP*, or both), counted per session, else when it was last seen
  (`last_seen` in `state/ai.json`).
- The choice is remembered per client only to know whose config changed
  with the port (above); the token is the same either way.
- **Not offered** to a client whose local config takes no URL: Claude
  Desktop (its URLs, *connectors*, are reached from Anthropic's servers,
  which cannot reach this computer's loopback). It shows stdio alone.
- How each client takes a URL and a header (to check against each one's
  documentation when building it):

| Client | HTTP config |
| --- | --- |
| Claude Code | `claude mcp add --transport http --scope user shellwing <url> --header "Authorization: Bearer <token>"` |
| Cursor | `mcpServers.shellwing = {url, headers}` |
| VS Code | `mcpServers.shellwing = {type: "http", url, headers, tools: ["*"]}`, in `~/.copilot/mcp-config.json` (its `mcp.json`, `servers`, is the deprecated Local harness's, gone by February 2027) |
| Devin Desktop (Windsurf) | `mcpServers.shellwing = {url, headers}`, in `~/.config/devin/mcp_config.json` (its docs take `serverUrl` too, but Devin's reference lists `url` alone) |
| Zed | `context_servers.shellwing = {url, headers}` |
| Codex CLI | `[mcp_servers.shellwing] url`, the token from an environment variable (`bearer_token_env_var`) |
| Gemini CLI | `mcpServers.shellwing = {httpUrl, headers}` |
| Cline | `mcpServers.shellwing = {type: "streamableHttp", url, headers}` |
| Other | the URL and the header, as text |

## Reaching it from elsewhere on this computer

Where it works with the endpoint on `127.0.0.1`, to try when building:

- **WSL 2** with mirrored networking (`networkingMode=mirrored`): yes, at
  `127.0.0.1`. With NAT, WSL's default, it does not: Windows' loopback is
  not WSL's.
- **Docker Desktop** (macOS, Windows): `http://host.docker.internal:27193/mcp`.
  Docker on Linux, bridged: no.
- **VS Code remote / SSH**: through a forwarded port.

Where it does not, stdio (`shellwing mcp` started on this computer) or
binding another address (*Not now*) is what would.

## Not now

- **Another address than loopback** (another computer, Docker's bridge, WSL
  with NAT): it needs TLS and a design of its own.
- **OAuth** (MCP's authorization spec): a token pasted into the config is
  what every client above takes today.
- **The old HTTP+SSE transport**, for clients that have not moved to
  Streamable HTTP.

## Built in two pull requests

1. **The endpoint.** `crates/core/src/ai/http.rs`: Streamable HTTP over
   hyper, on the `Hub`; tokens, `Origin` and `Host` checks, sessions,
   progress as SSE; `whoami`; the port taken, said and tried again;
   `http` in `state/ai.json`. Tests with a client against the endpoint:
   initialize, a tool, progress, a token refused, an `Origin` refused, the
   port taken by another listener and by another shellwing.
2. **Settings › AI.** The *HTTP endpoint* section, the *Connection* choice
   and the HTTP config of each client, *copy it again* after a port change;
   UI scenarios; docs/configuration.md.
