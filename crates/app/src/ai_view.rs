//! Settings › AI: the AI clients let in, each with its token and the config
//! to paste into it, and the hosts given them (docs/configuration.md, AI
//! access).

use std::collections::{BTreeMap, BTreeSet};

use gpui::{
    App, AppContext, ClipboardItem, Context, Entity, FocusHandle, Focusable, FontWeight,
    InteractiveElement, IntoElement, ParentElement, Render, SharedString,
    StatefulInteractiveElement, Styled, WeakEntity, Window, div, prelude::FluentBuilder, px, rgb,
};
use serde_json::json;
use shellwing_config::{AiClient, AiGrant, AiHow, AiMode, AiState};
use shellwing_core::ai;
use shellwing_i18n::{tr, tr_n};

use crate::colors::colors;
use crate::host_editor::{hint_text, label_text, outline_button, primary_button};
use crate::input::{Changed, TextInput};
use crate::look::ui;
use crate::run_view::Pick;
use crate::workspace::Workspace;

/// The clients a config is given for: id, name.
pub const KINDS: [(&str, &str); 10] = [
    ("claude-code", "Claude Code"),
    ("claude-desktop", "Claude Desktop"),
    ("cursor", "Cursor"),
    ("vscode", "VS Code"),
    ("windsurf", "Devin Desktop (Windsurf)"),
    ("zed", "Zed"),
    ("codex", "Codex CLI"),
    ("gemini", "Gemini CLI"),
    ("cline", "Cline"),
    ("stdio", "Another MCP client"),
];

/// `name`, else `name 2`, `name 3`…: the first no client in `clients`
/// has, so that two of a kind are told apart wherever a client is named.
fn name_apart(name: &str, clients: &[AiClient]) -> String {
    let taken = |n: &str| clients.iter().any(|c| c.name == n);
    if !taken(name) {
        return name.to_string();
    }
    (2..)
        .map(|i| format!("{name} {i}"))
        .find(|n| !taken(n))
        .unwrap_or_else(|| name.to_string())
}

/// Renames the clients that share a name with one before them (as two
/// added before clients were named apart): whether any was.
pub(crate) fn name_clients_apart(clients: &mut [AiClient]) -> bool {
    let mut renamed = false;
    for i in 1..clients.len() {
        let (before, rest) = clients.split_at_mut(i);
        let c = &mut rest[0];
        if before.iter().any(|b| b.name == c.name) {
            c.name = name_apart(&c.name, before);
            renamed = true;
        }
    }
    renamed
}

fn kind_name(kind: &str) -> String {
    KINDS
        .iter()
        .find(|(k, _)| *k == kind)
        .map_or_else(|| kind.to_string(), |(_, n)| n.to_string())
}

/// Counts a client's connection `via` one way coming (`up`) or going: a
/// client is in `connected` while any lasts, so one of its sessions going
/// leaves it connected while another stays.
pub(crate) fn count_connection(
    connected: &mut BTreeMap<String, BTreeMap<ai::Via, usize>>,
    id: &str,
    via: ai::Via,
    up: bool,
) {
    let vias = connected.entry(id.to_string()).or_default();
    let n = vias.entry(via).or_default();
    *n = if up { *n + 1 } else { n.saturating_sub(1) };
    vias.retain(|_, n| *n > 0);
    if vias.is_empty() {
        connected.remove(id);
    }
}

/// How a client is connected now: stdio, HTTP, or both.
fn connected_said(vias: &BTreeMap<ai::Via, usize>) -> String {
    let stdio = vias.contains_key(&ai::Via::Stdio);
    let http = vias.contains_key(&ai::Via::Http);
    match (stdio, http) {
        (true, true) => tr!("connected over stdio and HTTP"),
        (false, true) => tr!("connected over HTTP"),
        _ => tr!("connected over stdio"),
    }
}

/// What connects a client of `kind` once its config is in: a client reads
/// its MCP servers when it starts, not while it runs.
fn connect_hint(kind: &str) -> String {
    match kind {
        "claude-code" => tr!(
            "Not connected yet: Claude Code reads its MCP servers when a session starts. Start a new session, or run /mcp in an open one and reconnect shellwing."
        ),
        "stdio" => tr!(
            "Not connected yet: a client reads its MCP servers when it starts. Start it again once this config is in."
        ),
        _ => tr!(
            "Not connected yet: {client} reads its MCP servers when it starts. Start it again once this config is in.",
            client = kind_name(kind)
        ),
    }
}

/// Where VS Code takes MCP servers for good: Copilot's file, shared with
/// Copilot CLI. Its own `mcp.json` (`servers`, MCP: Open User
/// Configuration) belongs to the Local harness, deprecated and gone by
/// February 2027; the Local harness reads Copilot's file too (MCP
/// discovery, on by default). Each server lists its tools: all of them.
fn copilot_where() -> String {
    tr!(
        "Add this to {file}:",
        file = if cfg!(windows) {
            r"%USERPROFILE%\.copilot\mcp-config.json"
        } else {
            "~/.copilot/mcp-config.json"
        }
    )
}

/// Where Devin Desktop (Windsurf until June 2026) takes MCP servers: a
/// file per user, under its config folder; the editor's own
/// `~/.codeium/windsurf/mcp_config.json` is no longer the one it opens.
fn devin_where() -> String {
    tr!(
        "Add this to {file}, then press refresh in Customize › MCPs:",
        file = if cfg!(windows) {
            r"%AppData%\devin\mcp_config.json"
        } else {
            "~/.config/devin/mcp_config.json"
        }
    )
}

/// Where a client of `kind` takes its config, and the config: shellwing at
/// `exe` (the full path: an app started from a dock has no PATH), its
/// token in the environment, never on a command line. `dir`: the app's
/// config directory when it is not the platform's
/// (`$SHELLWING_CONFIG_DIR`), so `shellwing mcp` reaches this app.
pub fn config_for(kind: &str, exe: &str, token: &str, dir: Option<&str>) -> (String, String) {
    let mut env = json!({"SHELLWING_TOKEN": token});
    if let Some(d) = dir {
        env["SHELLWING_CONFIG_DIR"] = json!(d);
    }
    let entry = json!({"command": exe, "args": ["mcp"], "env": env});
    let wrapped = |key: &str, entry: serde_json::Value| {
        serde_json::to_string_pretty(&json!({ key: {"shellwing": entry} })).unwrap_or_default()
    };
    let quote = |s: &str| {
        if s.chars()
            .all(|c| c.is_ascii_alphanumeric() || "/._-".contains(c))
        {
            s.to_string()
        } else {
            format!("\"{}\"", s.replace('"', "\\\""))
        }
    };
    match kind {
        "claude-code" => (
            tr!("Run this once in a terminal:"),
            format!(
                "claude mcp add --scope user shellwing --env SHELLWING_TOKEN={token}{} -- {} mcp",
                dir.map(|d| format!(" --env SHELLWING_CONFIG_DIR={}", quote(d)))
                    .unwrap_or_default(),
                quote(exe)
            ),
        ),
        "claude-desktop" => (
            tr!(
                "In Claude Desktop, Settings › Developer › Edit Config, add this to claude_desktop_config.json:"
            ),
            wrapped("mcpServers", entry),
        ),
        "cursor" => (
            tr!("Add this to {file}:", file = "~/.cursor/mcp.json"),
            wrapped("mcpServers", entry),
        ),
        "vscode" => {
            let mut e = entry;
            e["type"] = json!("stdio");
            e["tools"] = json!(["*"]);
            (copilot_where(), wrapped("mcpServers", e))
        }
        "windsurf" => (devin_where(), wrapped("mcpServers", entry)),
        "zed" => (
            tr!("Add this to {file}:", file = "Zed's settings.json"),
            wrapped("context_servers", entry),
        ),
        "codex" => (
            tr!("Add this to {file}:", file = "~/.codex/config.toml"),
            format!(
                "[mcp_servers.shellwing]\ncommand = {}\nargs = [\"mcp\"]\n\n[mcp_servers.shellwing.env]\nSHELLWING_TOKEN = \"{token}\"{}",
                toml::Value::String(exe.to_string()),
                dir.map(|d| format!(
                    "\nSHELLWING_CONFIG_DIR = {}",
                    toml::Value::String(d.to_string())
                ))
                .unwrap_or_default()
            ),
        ),
        "gemini" => (
            tr!("Add this to {file}:", file = "~/.gemini/settings.json"),
            wrapped("mcpServers", entry),
        ),
        "cline" => (
            tr!("In Cline, MCP Servers › Configure, add this to cline_mcp_settings.json:"),
            wrapped("mcpServers", entry),
        ),
        _ => (
            tr!("A client that starts its MCP server itself, over stdio:"),
            format!(
                "command  {exe} mcp\nenv      SHELLWING_TOKEN={token}{}",
                dir.map(|d| format!("\nenv      SHELLWING_CONFIG_DIR={d}"))
                    .unwrap_or_default()
            ),
        ),
    }
}

/// What the page shows, from the workspace.
pub struct AiSnap {
    pub state: AiState,
    /// Clients connected now, by id: how many times each way.
    pub connected: BTreeMap<String, BTreeMap<ai::Via, usize>>,
    pub picks: Vec<Pick>,
    /// shellwing itself, for the configs.
    pub exe: String,
    /// The HTTP endpoint now (docs/design/ai-http.md).
    pub http_status: ai::http::Status,
}

/// The HTTP endpoint's address on `port`: `127.0.0.1`, not `localhost`,
/// which some clients take as `::1` first, where shellwing does not listen.
pub fn http_url(port: u16) -> String {
    format!("http://127.0.0.1:{port}/mcp")
}

/// Where a client of `kind` takes a server over HTTP, and the config: the
/// endpoint at `url`, the token as a bearer. None for a client whose local
/// config takes no URL: Claude Desktop, whose URLs (connectors) are reached
/// from Anthropic's servers, which cannot reach this computer's loopback.
pub fn http_config_for(kind: &str, url: &str, token: &str) -> Option<(String, String)> {
    let headers = json!({"Authorization": format!("Bearer {token}")});
    let wrapped = |key: &str, entry: serde_json::Value| {
        serde_json::to_string_pretty(&json!({ key: {"shellwing": entry} })).unwrap_or_default()
    };
    Some(match kind {
        "claude-code" => (
            tr!("Run this once in a terminal:"),
            format!(
                "claude mcp add --transport http --scope user shellwing {url} --header \"Authorization: Bearer {token}\""
            ),
        ),
        "claude-desktop" => return None,
        "cursor" => (
            tr!("Add this to {file}:", file = "~/.cursor/mcp.json"),
            wrapped("mcpServers", json!({"url": url, "headers": headers})),
        ),
        "vscode" => (
            copilot_where(),
            wrapped(
                "mcpServers",
                json!({"type": "http", "url": url, "headers": headers, "tools": ["*"]}),
            ),
        ),
        "windsurf" => (
            devin_where(),
            wrapped("mcpServers", json!({"url": url, "headers": headers})),
        ),
        "zed" => (
            tr!("Add this to {file}:", file = "Zed's settings.json"),
            wrapped("context_servers", json!({"url": url, "headers": headers})),
        ),
        "codex" => (
            tr!("Add this to {file}:", file = "~/.codex/config.toml"),
            format!(
                "[mcp_servers.shellwing]\nurl = {}\nhttp_headers = {{ Authorization = {} }}",
                toml::Value::String(url.to_string()),
                toml::Value::String(format!("Bearer {token}"))
            ),
        ),
        "gemini" => (
            tr!("Add this to {file}:", file = "~/.gemini/settings.json"),
            wrapped("mcpServers", json!({"httpUrl": url, "headers": headers})),
        ),
        "cline" => (
            tr!("In Cline, MCP Servers › Configure, add this to cline_mcp_settings.json:"),
            wrapped(
                "mcpServers",
                json!({"type": "streamableHttp", "url": url, "headers": headers}),
            ),
        ),
        _ => (
            tr!("A client that takes an MCP server's address, over Streamable HTTP:"),
            format!("url      {url}\nheader   Authorization: Bearer {token}"),
        ),
    })
}

/// Why the HTTP endpoint does not listen, said to the person; None while
/// it listens or is off.
pub(crate) fn http_said(status: &ai::http::Status) -> Option<String> {
    use ai::http::Status;
    Some(match status {
        Status::TakenByShellwing { port, config } => tr!(
            "Port {port} is used by another shellwing (its config: {config}): AI clients cannot reach this one over HTTP.",
            port = port.to_string(),
            config = config.clone()
        ),
        Status::TakenByOther(port) => tr!(
            "Port {port} is used by another program: AI clients cannot reach shellwing over HTTP.",
            port = port.to_string()
        ),
        Status::Failed { port, why } => tr!(
            "AI clients cannot reach shellwing over HTTP, on port {port}: {why}",
            port = port.to_string(),
            why = why.clone()
        ),
        Status::Off | Status::Listening(_) => return None,
    })
}

#[derive(Clone, Copy, PartialEq, Eq)]
enum Until {
    TakenBack,
    Session,
    Hour,
    EightHours,
    /// A grant changed keeps the time it had left.
    Kept,
}

impl Until {
    /// When a grant given now ends, and whether it ends with the session;
    /// None: as it was.
    fn ends(self) -> Option<(Option<u64>, bool)> {
        match self {
            Until::TakenBack => Some((None, false)),
            Until::Session => Some((None, true)),
            Until::Hour => Some((Some(ai::now() + 3600), false)),
            Until::EightHours => Some((Some(ai::now() + 8 * 3600), false)),
            Until::Kept => None,
        }
    }
}

/// The form that gives hosts, or changes what one host given may do.
struct Giving {
    /// The hosts ticked, by spec, in the order they were.
    hosts: Vec<String>,
    client: Option<String>,
    /// It changes the one grant of `client` to `hosts[0]`, under its row:
    /// no host or client to choose.
    editing: bool,
    until: Until,
    mode: AiMode,
    how: AiHow,
    /// What it may do: run commands, read files, write files, read notes,
    /// add to notes, use snippets.
    may: [bool; 6],
}

/// A mode's name, and what it does.
fn mode_text(mode: AiMode) -> (String, String) {
    match mode {
        AiMode::Free => (
            tr!("Run freely"),
            tr!("Commands run at once. Each is kept in AI activity, as it runs."),
        ),
        AiMode::Risky => (
            tr!("Ask for risky ones"),
            tr!("A command with words from the list below waits for you; the rest run."),
        ),
        AiMode::Ask => (
            tr!("Ask every time"),
            tr!("Each command waits until you allow it, or allow it for the session."),
        ),
    }
}

const MODES: [AiMode; 3] = [AiMode::Free, AiMode::Risky, AiMode::Ask];

/// The hosts given to AI, each once whichever clients hold it: a paused
/// grant counts, one whose time is over does not (docs/design/license.md).
fn hosts_given(state: &AiState) -> BTreeSet<&str> {
    let now = ai::now();
    state
        .grants
        .iter()
        .filter(|g| g.until.is_none_or(|t| t > now))
        .map(|g| g.host.as_str())
        .collect()
}

/// Giving `hosts` beside those given, over what the plan gives: the hosts
/// given, and the most. A host given already is no more.
fn over_the_plan(
    plan: shellwing_core::license::Plan,
    state: &AiState,
    hosts: &[String],
) -> Option<(usize, usize)> {
    let most = plan.ai_hosts()?;
    let given = hosts_given(state);
    let after = given
        .iter()
        .copied()
        .chain(hosts.iter().map(String::as_str))
        .collect::<BTreeSet<&str>>()
        .len();
    (after > most && after > given.len()).then_some((given.len(), most))
}

pub struct AiView {
    workspace: WeakEntity<Workspace>,
    focus: FocusHandle,
    /// Choosing a client to add.
    adding: bool,
    /// The client just added: its id and its token, shown this once.
    token: Option<(String, String)>,
    /// A client whose config shows again (without its token).
    showing: Option<String>,
    giving: Option<Giving>,
    /// Clients whose hosts the table folds away, by id.
    folded: BTreeSet<String>,
    /// The hosts to give, a list of its own in the page: its scroll, and a
    /// drag of its bar's thumb.
    hosts_scroll: gpui::ScrollHandle,
    hosts_drag: crate::scrollbar::Drag,
    filter: Entity<TextInput>,
    /// The risky list, a line each.
    risky: Entity<TextInput>,
    /// Whether the person has put the list's cursor somewhere: a line of
    /// the usual list goes there, else at the end.
    risky_placed: std::cell::Cell<bool>,
    /// A command to try against the list: whether it would wait, and why.
    try_command: Entity<TextInput>,
    /// How much AI activity this computer keeps, in MB.
    activity_mb: Entity<TextInput>,
    /// How long sudo's password may be kept for an agent, in minutes.
    sudo_minutes: Entity<TextInput>,
    /// The HTTP endpoint's port, as typed.
    http_port: Entity<TextInput>,
    /// Why the port typed was not kept.
    http_port_problem: Option<String>,
    mono: SharedString,
}

impl Focusable for AiView {
    fn focus_handle(&self, _: &App) -> FocusHandle {
        self.focus.clone()
    }
}

impl AiView {
    pub fn new(workspace: WeakEntity<Workspace>, cx: &mut Context<Self>) -> AiView {
        let filter = crate::input::said(cx, || tr!("Find a host"));
        cx.subscribe(&filter, |_, _, _: &Changed, cx| cx.notify())
            .detach();
        let words = workspace
            .upgrade()
            .map(|w| w.read(cx).ai_snapshot(cx).state.risky())
            .unwrap_or_default()
            .join("\n");
        let risky = cx.new(|cx| {
            let mut i = TextInput::said(|| tr!("A command with these words waits"), cx)
                .multiline(4, 10)
                // Its box pads it by 10 and 8: the bar along the box's edge,
                // clear of its rounded corners.
                .bar_at_edge(px(10.), px(6.));
            i.set_text(&words, 0..0, cx);
            i
        });
        // Kept as it is typed: a line each, the empty ones left out.
        cx.subscribe(&risky, |v: &mut AiView, input, _: &Changed, cx| {
            let lines = risky_lines(input.read(cx).text());
            v.change(cx, |s| s.risky = kept_risky(lines));
        })
        .detach();
        let try_command = crate::input::said(cx, || tr!("Try a command: sudo rm -f -r /srv/old"));
        cx.subscribe(&try_command, |_, _, _: &Changed, cx| cx.notify())
            .detach();
        let mb = workspace
            .upgrade()
            .and_then(|w| w.read(cx).ai_snapshot(cx).state.activity_mb)
            .unwrap_or(shellwing_config::AI_ACTIVITY_MB);
        let activity_mb = cx.new(|cx| {
            let mut i = TextInput::new("", cx);
            i.set_text(&mb.to_string(), 0..0, cx);
            i
        });
        // Kept as it is typed, once it is a number of MB that may be.
        cx.subscribe(&activity_mb, |v: &mut AiView, input, _: &Changed, cx| {
            let typed: Option<u32> = input.read(cx).text().trim().parse().ok();
            match typed.filter(|n| *n >= LEAST_MB) {
                Some(mb) => v.change(cx, |s| {
                    s.activity_mb = (mb != shellwing_config::AI_ACTIVITY_MB).then_some(mb)
                }),
                None => cx.notify(),
            }
        })
        .detach();
        let minutes = workspace
            .upgrade()
            .map(|w| w.read(cx).ai_snapshot(cx).state.sudo_minutes())
            .unwrap_or(shellwing_config::SUDO_MINUTES);
        let sudo_minutes = cx.new(|cx| {
            let mut i = TextInput::new("", cx);
            i.set_text(&minutes.to_string(), 0..0, cx);
            i
        });
        // Kept as it is typed, once it is a number of minutes that may be.
        cx.subscribe(&sudo_minutes, |v: &mut AiView, input, _: &Changed, cx| {
            let typed: Option<u32> = input.read(cx).text().trim().parse().ok();
            match typed.filter(|n| *n <= shellwing_config::MOST_SUDO_MINUTES) {
                Some(m) => v.change(cx, |s| {
                    s.sudo_minutes = (m != shellwing_config::SUDO_MINUTES).then_some(m)
                }),
                None => cx.notify(),
            }
        })
        .detach();
        let port = workspace
            .upgrade()
            .and_then(|w| w.read(cx).ai_snapshot(cx).state.http)
            .unwrap_or_default()
            .port;
        let http_port = cx.new(|cx| {
            let mut i = TextInput::new("", cx);
            i.set_text(&port.to_string(), 0..0, cx);
            i
        });
        cx.subscribe(&http_port, |v: &mut AiView, _, _: &Changed, cx| {
            v.http_port_problem = None;
            cx.notify();
        })
        .detach();
        AiView {
            workspace,
            focus: cx.focus_handle(),
            adding: false,
            token: None,
            showing: None,
            giving: None,
            folded: BTreeSet::new(),
            hosts_scroll: gpui::ScrollHandle::new(),
            hosts_drag: Default::default(),
            filter,
            risky,
            risky_placed: Default::default(),
            try_command,
            activity_mb,
            sudo_minutes,
            http_port,
            http_port_problem: None,
            mono: SharedString::default(),
        }
    }

    /// The folders on this computer a client may copy files from and to: a
    /// chip each, to take away, and a way to add one.
    fn folders_part(&self, c: &AiClient, cx: &mut Context<Self>) -> gpui::Div {
        let mut row = div()
            .debug_selector({
                let n = c.name.clone();
                move || format!("ai-folders:{n}")
            })
            .flex()
            .flex_wrap()
            .items_center()
            .gap(px(6.))
            .px(px(14.))
            .py(px(8.))
            .border_b_1()
            .border_color(rgb(colors().line))
            .text_size(ui(12.))
            .child(
                div()
                    .text_color(rgb(colors().muted))
                    .child(tr!("Local folders")),
            );
        if c.folders.is_empty() {
            row = row.child(hint_text(&tr!(
                "none: it copies no file to or from this computer"
            )));
        }
        for (i, f) in c.folders.iter().enumerate() {
            let (id, folder) = (c.id.clone(), f.clone());
            row = row.child(
                div()
                    .flex()
                    .items_center()
                    .gap(px(4.))
                    .px(px(8.))
                    .py(px(2.))
                    .rounded(px(5.))
                    .border_1()
                    .border_color(rgb(colors().field_edge))
                    .bg(rgb(colors().chip))
                    .child(f.clone())
                    .child(
                        div()
                            .id(SharedString::from(format!("ai-folder-remove:{}:{i}", c.id)))
                            .debug_selector({
                                let n = c.name.clone();
                                move || format!("ai-folder-remove:{n}:{i}")
                            })
                            .cursor_pointer()
                            .text_color(rgb(colors().muted))
                            .child("✕")
                            .on_click(cx.listener(move |v, _, _, cx| {
                                let (id, folder) = (id.clone(), folder.clone());
                                v.change(cx, |s| {
                                    for c in s.clients.iter_mut().filter(|c| c.id == id) {
                                        c.folders.retain(|x| *x != folder);
                                    }
                                })
                            })),
                    ),
            );
        }
        let id = c.id.clone();
        row.child(
            client_button("ai-add-folder", c, &tr!("Add folder…"))
                .h(px(24.))
                .text_size(ui(12.))
                .on_click(cx.listener(move |v, _, _, cx| v.add_folder(id.clone(), cx))),
        )
    }

    /// Asks for a folder the client `id` may copy files from and to.
    fn add_folder(&mut self, id: String, cx: &mut Context<Self>) {
        let picked = cx.prompt_for_paths(gpui::PathPromptOptions {
            files: false,
            directories: true,
            multiple: false,
            prompt: Some(tr!("Let the AI client use this folder").into()),
        });
        cx.spawn(async move |this, cx| {
            if let Ok(Ok(Some(paths))) = picked.await
                && let Some(folder) = paths.into_iter().next()
            {
                let folder = folder.display().to_string();
                let _ = this.update(cx, |v, cx| {
                    v.change(cx, |s| {
                        for c in s.clients.iter_mut().filter(|c| c.id == id) {
                            if !c.folders.contains(&folder) {
                                c.folders.push(folder.clone());
                            }
                        }
                    })
                });
            }
        })
        .detach();
    }

    fn change(&self, cx: &mut Context<Self>, f: impl FnOnce(&mut AiState)) {
        if let Some(ws) = self.workspace.upgrade() {
            ws.update(cx, |ws, cx| ws.change_ai(f, cx));
        }
        cx.notify();
    }

    fn add_client(&mut self, kind: &str, cx: &mut Context<Self>) {
        let token = ai::new_token();
        let id = shellwing_config::new_id();
        let mut client = AiClient {
            id: id.clone(),
            kind: kind.to_string(),
            name: kind_name(kind),
            token_sha256: ai::token_hash(&token),
            added_at: ai::now(),
            paused: false,
            folders: vec![],
            http_port: None,
            last_seen: None,
        };
        self.change(cx, |s| {
            client.name = name_apart(&client.name, &s.clients);
            s.clients.push(client)
        });
        self.adding = false;
        self.showing = None;
        self.token = Some((id, token));
    }

    /// Opens the form that gives hosts, with `hosts` (specs) ticked: the
    /// client too, when there is only one.
    pub fn start_giving(
        &mut self,
        hosts: Vec<String>,
        window: &mut Window,
        cx: &mut Context<Self>,
    ) {
        let state = self
            .workspace
            .upgrade()
            .map(|w| w.read(cx).ai_snapshot(cx).state)
            .unwrap_or_default();
        let client = match state.clients.as_slice() {
            [only] => Some(only.id.clone()),
            _ => None,
        };
        self.giving = Some(Giving {
            hosts,
            client,
            editing: false,
            until: Until::TakenBack,
            mode: state.default_mode,
            how: AiHow::Background,
            may: [true, true, false, false, false, false],
        });
        window.focus(&self.filter.focus_handle(cx), cx);
        cx.notify();
    }

    /// Gives each host ticked, a grant of its own; one the client held
    /// already is replaced.
    fn give(&mut self, cx: &mut Context<Self>) {
        let Some(g) = &self.giving else {
            return;
        };
        let (hosts, Some(client)) = (g.hosts.clone(), g.client.clone()) else {
            return;
        };
        if hosts.is_empty() {
            return;
        }
        if g.editing {
            return self.save(cx);
        }
        // Over the plan's hosts: none given (the form says so).
        if let Some(ws) = self.workspace.upgrade() {
            let ws = ws.read(cx);
            if over_the_plan(ws.plan(), &ws.ai_snapshot(cx).state, &hosts).is_some() {
                return;
            }
        }
        let (until, session) = g.until.ends().unwrap_or((None, false));
        let grants: Vec<AiGrant> = hosts
            .iter()
            .map(|host| AiGrant {
                client: client.clone(),
                host: host.clone(),
                how: g.how,
                mode: g.mode,
                until,
                session,
                run: g.may[0],
                read: g.may[1],
                write: g.may[2],
                notes_read: g.may[3],
                notes_add: g.may[4],
                snippets: g.may[5],
                paused: false,
            })
            .collect();
        self.change(cx, move |s| {
            s.grants
                .retain(|g| !(g.client == client && hosts.contains(&g.host)));
            s.grants.extend(grants);
        });
        self.giving = None;
    }

    /// Opens, under its row, the form that changes what `client` may do on
    /// `host`, filled in as it is now; open already, it closes.
    fn start_editing(&mut self, client: String, host: String, cx: &mut Context<Self>) {
        if self.editing_of() == Some((client.as_str(), host.as_str())) {
            self.giving = None;
            return cx.notify();
        }
        let state = self
            .workspace
            .upgrade()
            .map(|w| w.read(cx).ai_snapshot(cx).state)
            .unwrap_or_default();
        let Some(g) = state
            .grants
            .iter()
            .find(|g| g.client == client && g.host == host)
        else {
            return;
        };
        let until = match (g.until, g.session) {
            (_, true) => Until::Session,
            (None, _) => Until::TakenBack,
            (Some(t), _) if t > ai::now() => Until::Kept,
            // Ended: giving it again starts a time of its own.
            (Some(_), _) => Until::Hour,
        };
        self.giving = Some(Giving {
            hosts: vec![host],
            client: Some(client),
            editing: true,
            until,
            mode: g.mode,
            how: g.how,
            may: [
                g.run,
                g.read,
                g.write,
                g.notes_read,
                g.notes_add,
                g.snippets,
            ],
        });
        cx.notify();
    }

    /// The grant the form changes: its client and host.
    fn editing_of(&self) -> Option<(&str, &str)> {
        let g = self.giving.as_ref().filter(|g| g.editing)?;
        Some((g.client.as_deref()?, g.hosts.first()?.as_str()))
    }

    /// Changes the grant the form is open for, in its place: paused it
    /// stays paused, and its time goes on unless another is chosen.
    fn save(&mut self, cx: &mut Context<Self>) {
        let Some(g) = self.giving.take() else {
            return;
        };
        let (Some(client), Some(host)) = (g.client, g.hosts.into_iter().next()) else {
            return;
        };
        let ends = g.until.ends();
        self.change(cx, move |s| {
            for x in s.grants.iter_mut() {
                if x.client == client && x.host == host {
                    x.how = g.how;
                    x.mode = g.mode;
                    if let Some((until, session)) = ends {
                        x.until = until;
                        x.session = session;
                    }
                    [
                        x.run,
                        x.read,
                        x.write,
                        x.notes_read,
                        x.notes_add,
                        x.snippets,
                    ] = g.may;
                }
            }
        });
    }

    fn clients_part(&self, snap: &AiSnap, cx: &mut Context<Self>) -> gpui::Div {
        let mut part = div().flex().flex_col().gap(px(10.)).child(
            div()
                .flex()
                .items_center()
                .gap(px(12.))
                .child(
                    div()
                        .flex_1()
                        .min_w_0()
                        .flex()
                        .flex_col()
                        .gap(px(2.))
                        .child(heading(&tr!("AI clients")))
                        .child(hint_text(&tr!(
                            "Agents that reach your hosts through shellwing, over MCP. They never see a key, a password or a passphrase: shellwing signs in for them."
                        ))),
                )
                .child(
                    primary_button("ai-add-client", &tr!("Add client"))
                        .on_click(cx.listener(|v, _, _, cx| {
                            v.adding = !v.adding;
                            v.token = None;
                            cx.notify();
                        })),
                ),
        );
        if self.adding {
            let mut kinds = div().flex().flex_wrap().gap(px(6.));
            for (kind, name) in KINDS {
                kinds = kinds.child(
                    outline_button(&format!("ai-kind:{kind}"), name)
                        .h(px(28.))
                        .text_size(ui(12.))
                        .on_click(cx.listener(move |v, _, _, cx| v.add_client(kind, cx))),
                );
            }
            part = part.child(card().child(label_text(&tr!("Which client?"))).child(kinds));
        }
        let mut list = div()
            .flex()
            .flex_col()
            .rounded(px(10.))
            .border_1()
            .border_color(rgb(colors().line))
            .bg(rgb(colors().surface))
            .overflow_hidden();
        if snap.state.clients.is_empty() {
            list = list.child(
                div()
                    .px(px(14.))
                    .py(px(12.))
                    .child(hint_text(&tr!("No client yet: Add client lets one in."))),
            );
        }
        for c in &snap.state.clients {
            let vias = snap.connected.get(&c.id);
            let on = vias.is_some() && !c.paused;
            let (id, id2, id3, id4) = (c.id.clone(), c.id.clone(), c.id.clone(), c.id.clone());
            let paused = c.paused;
            let shown = self.showing.as_ref() == Some(&c.id)
                || self.token.as_ref().is_some_and(|(t, _)| *t == c.id);
            list = list.child(
                div()
                    .debug_selector({
                        let n = c.name.clone();
                        move || format!("ai-client:{n}")
                    })
                    .flex()
                    .items_center()
                    .gap(px(12.))
                    .h(px(52.))
                    .px(px(14.))
                    .border_b_1()
                    .border_color(rgb(colors().line))
                    .child(
                        div()
                            .flex_1()
                            .flex()
                            .flex_col()
                            .child(
                                div()
                                    .font_weight(FontWeight::MEDIUM)
                                    .when(paused, |d| d.text_color(rgb(colors().muted)))
                                    .child(c.name.clone()),
                            )
                            .child(hint_text(&tr!(
                                "token …{end}",
                                end = c.token_sha256.chars().take(4).collect::<String>()
                            ))),
                    )
                    // Its config names a port the endpoint left.
                    .when(
                        c.http_port
                            .is_some_and(|p| p != snap.state.http.unwrap_or_default().port),
                        |d| {
                            d.child(
                                div()
                                    .debug_selector({
                                        let n = c.name.clone();
                                        move || format!("ai-config-stale:{n}")
                                    })
                                    .text_size(ui(12.))
                                    .text_color(rgb(colors().warn_text))
                                    .child(tr!("its config changed: copy it again")),
                            )
                        },
                    )
                    .child(
                        div()
                            .debug_selector({
                                let said = match (paused, vias, c.last_seen) {
                                    (true, _, _) => "paused",
                                    (_, Some(v), _) if v.len() > 1 => "both",
                                    (_, Some(v), _) if v.contains_key(&ai::Via::Http) => "http",
                                    (_, Some(_), _) => "stdio",
                                    (_, None, Some(_)) => "seen",
                                    (_, None, None) => "never",
                                };
                                let n = c.name.clone();
                                move || format!("ai-client-status:{n}:{said}")
                            })
                            .flex()
                            .items_center()
                            .gap(px(6.))
                            .text_size(ui(12.))
                            .text_color(rgb(if on {
                                colors().good_text
                            } else {
                                colors().muted
                            }))
                            .child(div().size(px(7.)).rounded_full().bg(rgb(if on {
                                colors().ok
                            } else {
                                colors().idle
                            })))
                            .child(if paused {
                                tr!("paused")
                            } else if let Some(vias) = vias {
                                connected_said(vias)
                            } else if let Some(t) = c.last_seen {
                                tr!(
                                    "last seen {when}",
                                    when = crate::sync_panel::ago(
                                        std::time::UNIX_EPOCH + std::time::Duration::from_secs(t)
                                    )
                                )
                            } else {
                                tr!("not connected")
                            }),
                    )
                    .child(
                        client_button(
                            "ai-pause-client",
                            c,
                            &if paused { tr!("Resume") } else { tr!("Pause") },
                        )
                        .h(px(28.))
                        .text_size(ui(12.))
                        .on_click(cx.listener(move |v, _, _, cx| {
                            let id = id4.clone();
                            v.change(cx, |s| {
                                for c in s.clients.iter_mut().filter(|c| c.id == id) {
                                    c.paused = !paused;
                                }
                            })
                        })),
                    )
                    .child(
                        client_button("ai-config", c, &tr!("Config"))
                            .h(px(28.))
                            .text_size(ui(12.))
                            .on_click(cx.listener(move |v, _, _, cx| {
                                v.showing = if v.showing.as_ref() == Some(&id) {
                                    None
                                } else {
                                    Some(id.clone())
                                };
                                cx.notify();
                            })),
                    )
                    .child(
                        client_button("ai-remove", c, &tr!("Remove"))
                            .h(px(28.))
                            .text_size(ui(12.))
                            .text_color(rgb(colors().bad))
                            .on_click(cx.listener(move |v, _, _, cx| {
                                let id = id2.clone();
                                if v.token.as_ref().is_some_and(|(t, _)| *t == id) {
                                    v.token = None;
                                }
                                v.change(cx, |s| {
                                    s.clients.retain(|c| c.id != id);
                                    s.grants.retain(|g| g.client != id);
                                });
                            })),
                    ),
            );
            list = list.child(self.folders_part(c, cx));
            if shown {
                let token = match &self.token {
                    Some((t, token)) if *t == id3 => Some(token.clone()),
                    _ => None,
                };
                list = list.child(self.config_part(c, token, snap, cx));
            }
        }
        part.child(list).when(!snap.state.clients.is_empty(), |d| {
            d.child(hint_text(&tr!(
                "Pause stops a client for now, and keeps its token and the hosts given it. Remove takes its token back."
            )))
        })
    }

    /// A client's config: with its token right after it is added, else
    /// with where the token goes, since only its hash is kept. Started by
    /// the client (stdio), or over HTTP where the client takes a URL.
    fn config_part(
        &self,
        c: &AiClient,
        token: Option<String>,
        snap: &AiSnap,
        cx: &mut Context<Self>,
    ) -> gpui::Div {
        let shown_token = token
            .clone()
            .unwrap_or_else(|| tr!("(the token shown when it was added)"));
        let http = snap.state.http.unwrap_or_default();
        let url = http_url(http.port);
        let offered = http_config_for(&c.kind, &url, "").is_some();
        let over_http = offered && c.http_port.is_some();
        let (where_, text) = match http_config_for(&c.kind, &url, &shown_token) {
            Some(config) if over_http => config,
            _ => {
                let dir =
                    shellwing_config::Store::chosen_dir().map(|d| d.to_string_lossy().into_owned());
                config_for(&c.kind, &snap.exe, &shown_token, dir.as_deref())
            }
        };
        let copy = text.clone();
        let (id, id2, id3) = (c.id.clone(), c.id.clone(), c.id.clone());
        let port = http.port;
        let connection = div()
            .flex()
            .items_center()
            .gap(px(8.))
            .child(label_text(&tr!("Connection")))
            .child(
                segment(
                    &format!("ai-connection:stdio:{}", c.id),
                    &tr!("Started by the client (stdio)"),
                    !over_http,
                )
                .debug_selector(|| "ai-connection:stdio".into())
                .on_click(cx.listener(move |v, _, _, cx| {
                    let id = id.clone();
                    v.change(cx, |s| {
                        for c in s.clients.iter_mut().filter(|c| c.id == id) {
                            c.http_port = None;
                        }
                    })
                })),
            )
            .child(
                segment(&format!("ai-connection:http:{}", c.id), "HTTP", over_http)
                    .debug_selector(|| "ai-connection:http".into())
                    .on_click(cx.listener(move |v, _, _, cx| {
                        let id = id2.clone();
                        v.change(cx, |s| {
                            for c in s.clients.iter_mut().filter(|c| c.id == id) {
                                c.http_port = Some(port);
                            }
                        })
                    })),
            );
        div()
            .debug_selector(|| "ai-config".into())
            .flex()
            .flex_col()
            .gap(px(8.))
            .px(px(14.))
            .py(px(12.))
            .border_b_1()
            .border_color(rgb(colors().line))
            .bg(rgb(colors().page))
            .when(offered, |d| d.child(connection))
            .when(over_http, |d| {
                d.child(
                    div()
                        .debug_selector(|| "ai-http-open-hint".into())
                        .child(hint_text(&tr!(
                            "Over HTTP, shellwing has to be open when the client starts: if it is not, the client has no shellwing tools until it reconnects. Started by the client (stdio), it always has them, and is told to open shellwing."
                        ))),
                )
            })
            .when(over_http && !http.on, |d| {
                d.child(
                    div()
                        .flex()
                        .items_center()
                        .gap(px(10.))
                        .child(
                            div()
                                .text_size(ui(12.))
                                .text_color(rgb(colors().warn_text))
                                .child(tr!(
                                    "The HTTP endpoint is off: no client reaches it until it is on."
                                )),
                        )
                        .child(
                            outline_button(&format!("ai-http-turn-on:{}", c.id), &tr!("Turn it on"))
                                .debug_selector(|| "ai-http-turn-on".into())
                                .h(px(28.))
                                .text_size(ui(12.))
                                .on_click(cx.listener(|v, _, _, cx| v.set_http_on(true, cx))),
                        ),
                )
            })
            .child(hint_text(&where_))
            .child(
                div()
                    .debug_selector(|| "ai-config-text".into())
                    .px(px(12.))
                    .py(px(10.))
                    .rounded(px(8.))
                    .bg(rgb(colors().field))
                    .border_1()
                    .border_color(rgb(colors().line))
                    .font_family(self.mono.clone())
                    .text_size(ui(12.))
                    .child(text),
            )
            .child(
                div()
                    .flex()
                    .items_center()
                    .gap(px(10.))
                    .child(
                        outline_button(&format!("ai-copy-config:{}", c.id), &tr!("Copy"))
                            .debug_selector(|| "ai-copy-config".into())
                            .h(px(28.))
                            .on_click(cx.listener(move |v, _, _, cx| {
                                cx.write_to_clipboard(ClipboardItem::new_string(copy.clone()));
                                // Copied over HTTP: its config names this port now.
                                if over_http {
                                    let id = id3.clone();
                                    v.change(cx, |s| {
                                        for c in s.clients.iter_mut().filter(|c| c.id == id) {
                                            c.http_port = Some(port);
                                        }
                                    });
                                }
                            })),
                    )
                    .child(hint_text(&if token.is_some() {
                        tr!("The token shows this once: shellwing keeps only its hash. Remove takes it back.")
                    } else {
                        tr!("The token is not kept, only its hash: to see one again, remove the client and add it again.")
                    })),
            )
            .when(!c.paused && !snap.connected.contains_key(&c.id), |d| {
                d.child(
                    div()
                        .debug_selector(|| "ai-connect-hint".into())
                        .text_size(ui(12.))
                        .text_color(rgb(colors().warn_text))
                        .child(connect_hint(&c.kind)),
                )
            })
    }

    /// The HTTP endpoint: on or off, where it listens or why it cannot,
    /// and its port.
    fn http_part(&self, snap: &AiSnap, window: &Window, cx: &mut Context<Self>) -> gpui::Div {
        use ai::http::Status;
        let http = snap.state.http.unwrap_or_default();
        let typed = self.http_port.read(cx).text().trim().to_string();
        let typed_port = typed.parse::<u16>().ok().filter(|p| *p >= 1024);
        let focused = self.http_port.focus_handle(cx).is_focused(window);
        let (good, said) = match &snap.http_status {
            Status::Listening(p) => (true, tr!("Listening at {url}", url = http_url(*p))),
            _ if !http.on => (
                false,
                tr!("Off: AI clients reach shellwing over stdio only."),
            ),
            Status::Off => (false, tr!("Starting…")),
            other => (false, http_said(other).unwrap_or_default()),
        };
        let stuck = http.on && !matches!(snap.http_status, Status::Listening(_) | Status::Off);
        let status = div()
            .debug_selector(|| "ai-http-status".into())
            .flex()
            .items_center()
            .gap(px(6.))
            .text_size(ui(12.))
            .text_color(rgb(if good {
                colors().good_text
            } else if stuck {
                colors().bad_text
            } else {
                colors().muted
            }))
            .child(div().size(px(7.)).rounded_full().bg(rgb(if good {
                colors().ok
            } else if stuck {
                colors().bad
            } else {
                colors().idle
            })))
            .child(said);
        div()
            .flex()
            .flex_col()
            .gap(px(10.))
            .child(
                div()
                    .flex()
                    .flex_col()
                    .gap(px(2.))
                    .child(heading(&tr!("HTTP endpoint")))
                    .child(hint_text(&tr!(
                        "For a client that takes a URL, or that runs where shellwing cannot be started (WSL, a container): MCP over HTTP, at this computer's 127.0.0.1. Each client still needs its token."
                    ))),
            )
            .child(
                div()
                    .flex()
                    .items_center()
                    .gap(px(8.))
                    .child(
                        segment("ai-http:off", &tr!("Off"), !http.on)
                            .on_click(cx.listener(|v, _, _, cx| v.set_http_on(false, cx))),
                    )
                    .child(
                        segment("ai-http:on", &tr!("On"), http.on)
                            .on_click(cx.listener(|v, _, _, cx| v.set_http_on(true, cx))),
                    ),
            )
            .child(status)
            .when(stuck, |d| {
                d.child(
                    div()
                        .flex()
                        .items_center()
                        .gap(px(8.))
                        .child(
                            outline_button("ai-http-retry", &tr!("Try again"))
                                .h(px(28.))
                                .text_size(ui(12.))
                                .on_click(cx.listener(|v, _, _, cx| {
                                    if let Some(w) = v.workspace.upgrade() {
                                        w.read(cx).retry_ai_http();
                                    }
                                })),
                        )
                        .child(
                            outline_button("ai-http-other-port", &tr!("Use another port"))
                                .h(px(28.))
                                .text_size(ui(12.))
                                .on_click(cx.listener(move |v, _, _, cx| {
                                    if let Some(p) = ai::http::free_after(http.port) {
                                        v.set_http_port(p, cx);
                                    }
                                })),
                        ),
                )
            })
            .child(
                div()
                    .flex()
                    .items_center()
                    .gap(px(6.))
                    .child(label_text(&tr!("Port")))
                    .child(
                        div()
                            .debug_selector(|| "ai-http-port".into())
                            .w(px(90.))
                            .h(px(30.))
                            .px(px(8.))
                            .flex()
                            .items_center()
                            .rounded(px(6.))
                            .border_1()
                            .border_color(rgb(if typed_port.is_none() {
                                colors().bad
                            } else if focused {
                                colors().accent
                            } else {
                                colors().field_edge
                            }))
                            .bg(rgb(colors().field))
                            .child(self.http_port.clone()),
                    )
                    .when(typed_port.is_some_and(|p| p != http.port), |d| {
                        d.child(
                            outline_button("ai-http-use-port", &tr!("Use it"))
                                .h(px(28.))
                                .text_size(ui(12.))
                                .on_click(cx.listener(move |v, _, _, cx| {
                                    if let Some(p) = typed_port {
                                        v.try_http_port(p, cx);
                                    }
                                })),
                        )
                    })
                    .when_some(
                        self.http_port_problem.clone().or_else(|| {
                            typed_port
                                .is_none()
                                .then(|| tr!("A port from 1024 to 65535."))
                        }),
                        |d, why| {
                            d.child(
                                div()
                                    .text_size(ui(12.))
                                    .text_color(rgb(colors().bad_text))
                                    .child(why),
                            )
                        },
                    ),
            )
            .child(hint_text(&tr!(
                "On a computer shared with others, use stdio: any program here can reach a port, while only you can open stdio's socket."
            )))
    }

    fn set_http_on(&mut self, on: bool, cx: &mut Context<Self>) {
        self.change(cx, |s| {
            let mut http = s.http.unwrap_or_default();
            http.on = on;
            s.http = Some(http);
        });
    }

    /// Keeps `port` for the endpoint, and shows it.
    fn set_http_port(&mut self, port: u16, cx: &mut Context<Self>) {
        self.http_port_problem = None;
        self.http_port
            .update(cx, |i, cx| i.set_text(&port.to_string(), 0..0, cx));
        self.change(cx, |s| {
            let mut http = s.http.unwrap_or_default();
            http.port = port;
            s.http = Some(http);
        });
    }

    /// A port typed: kept only if it is free now, else said.
    fn try_http_port(&mut self, port: u16, cx: &mut Context<Self>) {
        if std::net::TcpListener::bind((std::net::Ipv4Addr::LOCALHOST, port)).is_err() {
            self.http_port_problem = Some(tr!(
                "Port {port} is in use: it was not kept.",
                port = port.to_string()
            ));
            return cx.notify();
        }
        self.set_http_port(port, cx);
    }

    fn grants_part(&self, snap: &AiSnap, window: &Window, cx: &mut Context<Self>) -> gpui::Div {
        let name_of = |spec: &str| {
            snap.picks
                .iter()
                .flat_map(|p| &p.hosts)
                .find(|h| h.spec == spec)
                .map_or_else(|| spec.to_string(), |h| h.name.clone())
        };
        // On Free, how many of the hosts it gives are given.
        let free_count = self
            .workspace
            .upgrade()
            .and_then(|w| w.read(cx).plan().ai_hosts())
            .map(|most| {
                tr!(
                    "{given} of {most} hosts on Free",
                    given = hosts_given(&snap.state).len().to_string(),
                    most = most.to_string()
                )
            });
        let mut part = div().flex().flex_col().gap(px(10.)).child(
            div()
                .flex()
                .items_center()
                .gap(px(12.))
                .child(
                    div()
                        .flex_1()
                        .min_w_0()
                        .flex()
                        .flex_col()
                        .gap(px(2.))
                        .child(
                            div()
                                .flex()
                                .items_baseline()
                                .gap(px(10.))
                                .child(heading(&tr!("Hosts given")))
                                .when_some(free_count, |d, said| {
                                    d.child(
                                        div()
                                            .debug_selector(|| "ai-hosts-count".into())
                                            .text_size(ui(12.))
                                            .text_color(rgb(colors().muted))
                                            .child(said),
                                    )
                                }),
                        )
                        .child(hint_text(&tr!(
                            "A client reaches only these. Its commands run in the background, on a connection of their own, and each is kept in AI activity."
                        ))),
                )
                .child(
                    outline_button("ai-open-activity", &tr!("AI activity")).on_click(cx.listener(
                        |v, _, window, cx| {
                            if let Some(ws) = v.workspace.upgrade() {
                                ws.update(cx, |ws, cx| {
                                    ws.close_settings(window, cx);
                                    ws.open_activity(window, cx);
                                });
                            }
                        },
                    )),
                )
                .when(!snap.state.grants.is_empty(), |d| {
                    d.child(
                        outline_button("ai-take-all", &tr!("Take every one back"))
                            .text_color(rgb(colors().bad))
                            .on_click(cx.listener(|v, _, _, cx| v.change(cx, |s| s.grants.clear()))),
                    )
                })
                .when(!snap.state.clients.is_empty(), |d| {
                    d.child(
                        primary_button("ai-give", &tr!("Give hosts…")).on_click(cx.listener(
                            |v, _, window, cx| v.start_giving(vec![], window, cx),
                        )),
                    )
                }),
        );
        // A grant changed has the form under its row.
        if self.giving.as_ref().is_some_and(|g| !g.editing) {
            part = part.child(self.give_part(snap, window, cx));
        }
        if snap.state.grants.is_empty() {
            return part.child(
                div()
                    .rounded(px(10.))
                    .border_1()
                    .border_color(rgb(colors().line))
                    .bg(rgb(colors().surface))
                    .px(px(14.))
                    .py(px(12.))
                    .child(hint_text(&tr!("No host is given to an AI client."))),
            );
        }
        // A card for each client, its hosts under it.
        for c in &snap.state.clients {
            let rows: Vec<(usize, &AiGrant)> = snap
                .state
                .grants
                .iter()
                .enumerate()
                .filter(|(_, g)| g.client == c.id)
                .collect();
            if rows.is_empty() {
                continue;
            }
            let open = !self.folded.contains(&c.id);
            let own = rows.iter().filter(|(_, g)| g.paused).count();
            let mut summary = tr_n!(
                rows.len(),
                "{n} host",
                "{n} hosts",
                n = rows.len().to_string()
            );
            if own > 0 && !c.paused {
                summary = format!(
                    "{summary} · {}",
                    tr_n!(own, "{n} paused", "{n} paused", n = own.to_string())
                );
            }
            let (fold_id, take_id) = (c.id.clone(), c.id.clone());
            let mut card = div()
                .debug_selector({
                    let n = c.name.clone();
                    move || format!("ai-granted:{n}")
                })
                .flex()
                .flex_col()
                .rounded(px(10.))
                .border_1()
                .border_color(rgb(colors().line))
                .bg(rgb(colors().surface))
                .overflow_hidden()
                .child(
                    div()
                        .flex()
                        .items_center()
                        .gap(px(10.))
                        .h(px(44.))
                        .pl(px(6.))
                        .pr(px(10.))
                        .bg(rgb(colors().page))
                        .child(
                            div()
                                .id(SharedString::from(format!("ai-fold:{}", c.id)))
                                .debug_selector({
                                    let n = c.name.clone();
                                    move || format!("ai-fold:{n}")
                                })
                                .flex_1()
                                .min_w_0()
                                .h(px(36.))
                                .px(px(8.))
                                .flex()
                                .items_center()
                                .gap(px(8.))
                                .rounded(px(6.))
                                .cursor_pointer()
                                .hover(|s| s.bg(rgb(colors().hover)))
                                .on_click(cx.listener(move |v, _, _, cx| {
                                    if !v.folded.remove(&fold_id) {
                                        v.folded.insert(fold_id.clone());
                                    }
                                    cx.notify();
                                }))
                                .child(
                                    gpui::svg()
                                        .path(if open {
                                            "icons/chevron-down.svg"
                                        } else {
                                            "icons/chevron-right.svg"
                                        })
                                        .size(px(14.))
                                        .flex_shrink_0()
                                        .text_color(rgb(colors().muted)),
                                )
                                .child(
                                    div()
                                        .font_weight(FontWeight::SEMIBOLD)
                                        .child(c.name.clone()),
                                )
                                .child(hint_text(&summary))
                                .when(c.paused, |d| d.child(chip(&tr!("Client paused")))),
                        )
                        .child(
                            client_button("ai-take-all", c, &tr!("Take all back"))
                                .h(px(26.))
                                .text_size(ui(12.))
                                .text_color(rgb(colors().bad))
                                .on_click(cx.listener(move |v, _, _, cx| {
                                    let id = take_id.clone();
                                    v.change(cx, |s| s.grants.retain(|g| g.client != id))
                                })),
                        ),
                );
            if open {
                for (i, g) in rows {
                    card = card.child(self.grant_row(i, g, &name_of(&g.host), c.paused, cx));
                    if self.editing_of() == Some((g.client.as_str(), g.host.as_str())) {
                        card = card.child(
                            div()
                                .border_t_1()
                                .border_color(rgb(colors().line))
                                .p(px(10.))
                                .bg(rgb(colors().page))
                                .child(self.give_part(snap, window, cx)),
                        );
                    }
                }
            }
            part = part.child(card);
        }
        part
    }

    /// One host given, in its client's card: dimmed while it, or the
    /// client (`client_paused`), is paused.
    fn grant_row(
        &self,
        i: usize,
        g: &AiGrant,
        host: &str,
        client_paused: bool,
        cx: &mut Context<Self>,
    ) -> gpui::Div {
        let mut how = vec![];
        if g.run {
            how.push(match g.how {
                AiHow::Background => tr!("in the background"),
                AiHow::Tab => tr!("through a tab"),
            });
        }
        if g.read {
            how.push(tr!("reads files"));
        }
        if g.write {
            how.push(tr!("writes files"));
        }
        if g.notes_read {
            how.push(tr!("reads notes"));
        }
        if g.notes_add {
            how.push(tr!("adds to notes"));
        }
        if g.snippets {
            how.push(tr!("uses snippets"));
        }
        let until = match (g.until, g.session) {
            (_, true) => tr!("while shellwing stays open"),
            (None, _) => tr!("until taken back"),
            (Some(t), _) if t <= ai::now() => tr!("ended"),
            (Some(t), _) => tr!(
                "for {n} min more",
                n = (t.saturating_sub(ai::now()) / 60 + 1).to_string()
            ),
        };
        // What it may do and for how long, as one text that wraps: the row
        // grows with it, however many rights are ticked.
        how.push(until);
        let how = how.join(", ");
        let dim = g.paused || client_paused;
        let (client, spec, mode, paused) = (g.client.clone(), g.host.clone(), g.mode, g.paused);
        let (client2, spec2) = (client.clone(), spec.clone());
        let (client3, spec3) = (client.clone(), spec.clone());
        let (client4, spec4) = (client.clone(), spec.clone());
        let open = self.editing_of() == Some((g.client.as_str(), g.host.as_str()));
        // The host and what it may do: a click opens the form that changes
        // it, under the row.
        let what = div()
            .id(SharedString::from(format!("ai-grant-open:{i}")))
            .debug_selector({
                let h = host.to_string();
                move || format!("ai-grant-open:{h}")
            })
            .flex_1()
            .min_w_0()
            .min_h(px(36.))
            .px(px(8.))
            .flex()
            .items_center()
            .gap(px(12.))
            .rounded(px(6.))
            .cursor_pointer()
            .hover(|s| s.bg(rgb(colors().hover)))
            .when(open, |d| d.bg(rgb(colors().selected)))
            .on_click(
                cx.listener(move |v, _, _, cx| v.start_editing(client4.clone(), spec4.clone(), cx)),
            )
            .child(
                gpui::svg()
                    .path(if open {
                        "icons/chevron-down.svg"
                    } else {
                        "icons/chevron-right.svg"
                    })
                    .size(px(14.))
                    .flex_shrink_0()
                    .text_color(rgb(colors().muted)),
            )
            .child(
                div()
                    .w(px(176.))
                    .flex_shrink_0()
                    .flex()
                    .items_center()
                    .gap(px(8.))
                    .font_weight(FontWeight::MEDIUM)
                    .when(dim, |d| d.text_color(rgb(colors().muted)))
                    .child(host.to_string())
                    .when(paused, |d| {
                        d.child(
                            div()
                                .debug_selector({
                                    let h = host.to_string();
                                    move || format!("ai-grant-paused:{h}")
                                })
                                .child(chip(&tr!("Paused"))),
                        )
                    }),
            )
            .child(
                div()
                    .debug_selector({
                        let h = host.to_string();
                        move || format!("ai-grant-how:{h}")
                    })
                    .flex_1()
                    .min_w_0()
                    .text_color(rgb(colors().muted))
                    .child(how),
            );
        div()
            .debug_selector({
                let h = host.to_string();
                move || format!("ai-grant:{h}")
            })
            .flex()
            .items_center()
            .gap(px(12.))
            .min_h(px(44.))
            .pl(px(6.))
            .pr(px(14.))
            .py(px(4.))
            .border_t_1()
            .border_color(rgb(colors().line))
            .when(dim, |d| d.bg(rgb(colors().page)))
            .child(what)
            .child(
                outline_button(&format!("ai-mode:{i}"), &mode_text(g.mode).0)
                    .h(px(26.))
                    .flex_shrink_0()
                    .text_size(ui(12.))
                    .on_click(cx.listener(move |v, _, _, cx| {
                        let next =
                            MODES[(MODES.iter().position(|m| *m == mode).unwrap_or(0) + 1) % 3];
                        let (client, spec) = (client.clone(), spec.clone());
                        // The form open for it shows the mode it has now.
                        if v.editing_of() == Some((client.as_str(), spec.as_str()))
                            && let Some(f) = &mut v.giving
                        {
                            f.mode = next;
                        }
                        v.change(cx, move |s| {
                            for g in s.grants.iter_mut() {
                                if g.client == client && g.host == spec {
                                    g.mode = next;
                                }
                            }
                        })
                    })),
            )
            .child(
                outline_button(
                    &format!("ai-pause:{i}"),
                    &if paused { tr!("Resume") } else { tr!("Pause") },
                )
                .h(px(26.))
                .flex_shrink_0()
                .text_size(ui(12.))
                .on_click(cx.listener(move |v, _, _, cx| {
                    let (client, spec) = (client2.clone(), spec2.clone());
                    v.change(cx, move |s| {
                        for g in s.grants.iter_mut() {
                            if g.client == client && g.host == spec {
                                g.paused = !paused;
                            }
                        }
                    })
                })),
            )
            .child(
                outline_button(&format!("ai-take-back:{i}"), &tr!("Take back"))
                    .h(px(26.))
                    .flex_shrink_0()
                    .text_size(ui(12.))
                    .on_click(cx.listener(move |v, _, _, cx| {
                        let (client, spec) = (client3.clone(), spec3.clone());
                        if v.editing_of() == Some((client.as_str(), spec.as_str())) {
                            v.giving = None;
                        }
                        v.change(cx, |s| {
                            s.grants.retain(|g| !(g.client == client && g.host == spec))
                        })
                    })),
            )
    }

    fn give_part(&self, snap: &AiSnap, window: &Window, cx: &mut Context<Self>) -> gpui::Div {
        let Some(g) = &self.giving else {
            return div();
        };
        let query = self.filter.read(cx).text().trim().to_lowercase();
        // What the client chosen holds already: giving again replaces it.
        let held: Vec<&str> = g
            .client
            .as_ref()
            .map(|c| {
                snap.state
                    .grants
                    .iter()
                    .filter(|x| x.client == *c)
                    .map(|x| x.host.as_str())
                    .collect()
            })
            .unwrap_or_default();
        let mut hosts = div()
            .id("ai-hosts")
            .debug_selector(|| "ai-hosts".into())
            .flex()
            .flex_col()
            .gap(px(2.))
            .max_h(px(300.))
            .overflow_y_scroll()
            .track_scroll(&self.hosts_scroll)
            .on_scroll_wheel({
                // GPUI scrolls every list under the mouse, the page too: a
                // list longer than it shows keeps the wheel to itself (its
                // own scroll has run by then).
                let scroll = self.hosts_scroll.clone();
                move |_, _, cx| {
                    if scroll.max_offset().y > px(0.) {
                        cx.stop_propagation();
                    }
                }
            });
        for p in &snap.picks {
            let shown: Vec<_> = p
                .hosts
                .iter()
                .filter(|h| {
                    query.is_empty()
                        || h.name.to_lowercase().contains(&query)
                        || h.detail.to_lowercase().contains(&query)
                        || p.group.to_lowercase().contains(&query)
                })
                .collect();
            if shown.is_empty() {
                continue;
            }
            let specs: Vec<String> = shown.iter().map(|h| h.spec.clone()).collect();
            let every = specs.iter().all(|s| g.hosts.contains(s));
            hosts = hosts.child(
                div()
                    .flex()
                    .items_center()
                    .gap(px(8.))
                    .h(px(30.))
                    .px(px(8.))
                    .child(
                        div()
                            .text_size(ui(12.))
                            .font_weight(FontWeight::SEMIBOLD)
                            .child(p.group.clone()),
                    )
                    .child(hint_text(&shown.len().to_string()))
                    .child(div().flex_1())
                    .child(
                        outline_button(
                            &format!("ai-pick-group:{}", p.group),
                            &if every {
                                tr!("Clear group")
                            } else {
                                tr!("Select all")
                            },
                        )
                        .h(px(24.))
                        .text_size(ui(11.5))
                        .on_click(cx.listener(move |v, _, _, cx| {
                            if let Some(g) = &mut v.giving {
                                if every {
                                    g.hosts.retain(|s| !specs.contains(s));
                                } else {
                                    for s in &specs {
                                        if !g.hosts.contains(s) {
                                            g.hosts.push(s.clone());
                                        }
                                    }
                                }
                            }
                            cx.notify();
                        })),
                    ),
            );
            for h in shown {
                let on = g.hosts.contains(&h.spec);
                let spec = h.spec.clone();
                hosts = hosts.child(
                    div()
                        .id(SharedString::from(format!(
                            "ai-pick:{}:{}",
                            p.group, h.spec
                        )))
                        .debug_selector({
                            let n = h.name.clone();
                            move || format!("ai-pick:{n}")
                        })
                        .flex()
                        .items_center()
                        .gap(px(10.))
                        .h(px(34.))
                        .px(px(8.))
                        .rounded(px(6.))
                        .cursor_pointer()
                        .when(on, |d| d.bg(rgb(colors().selected)))
                        .hover(|s| s.bg(rgb(colors().hover)))
                        .on_click(cx.listener(move |v, _, _, cx| {
                            if let Some(g) = &mut v.giving {
                                match g.hosts.iter().position(|s| *s == spec) {
                                    Some(i) => {
                                        g.hosts.remove(i);
                                    }
                                    None => g.hosts.push(spec.clone()),
                                }
                            }
                            cx.notify();
                        }))
                        .child(crate::host_editor::checkbox(on))
                        .child(div().font_weight(FontWeight::MEDIUM).child(h.name.clone()))
                        .child(div().flex_1().min_w_0().child(hint_text(&h.detail)))
                        .when(held.contains(&h.spec.as_str()), |d| {
                            d.child(chip(&tr!("given already")))
                        }),
                );
            }
        }
        let name_of = |spec: &String| {
            snap.picks
                .iter()
                .flat_map(|p| &p.hosts)
                .find(|h| h.spec == *spec)
                .map_or_else(|| spec.clone(), |h| h.name.clone())
        };
        let n = g.hosts.len();
        let chosen = div()
            .flex()
            .items_center()
            .gap(px(10.))
            .child(
                div()
                    .flex_1()
                    .min_w_0()
                    .text_size(ui(12.))
                    .child(if n == 0 {
                        tr!("No host chosen yet.")
                    } else {
                        format!(
                            "{}: {}",
                            tr_n!(n, "{n} host chosen", "{n} hosts chosen", n = n.to_string()),
                            g.hosts.iter().map(name_of).collect::<Vec<_>>().join(", ")
                        )
                    }),
            )
            .when(n > 0, |d| {
                d.child(
                    outline_button("ai-pick-clear", &tr!("Clear"))
                        .h(px(24.))
                        .text_size(ui(11.5))
                        .on_click(cx.listener(|v, _, _, cx| {
                            if let Some(g) = &mut v.giving {
                                g.hosts.clear();
                            }
                            cx.notify();
                        })),
                )
            });
        let replaced: Vec<String> = g
            .hosts
            .iter()
            .filter(|s| held.contains(&s.as_str()))
            .map(name_of)
            .collect();
        let client_name = g
            .client
            .as_ref()
            .and_then(|c| snap.state.clients.iter().find(|x| x.id == *c))
            .map(|c| c.name.clone())
            .unwrap_or_default();
        let mut clients = div().flex().flex_wrap().gap(px(6.));
        for c in &snap.state.clients {
            let on = g.client.as_ref() == Some(&c.id);
            let id = c.id.clone();
            clients = clients.child(
                client_button("ai-give-to", c, &c.name)
                    .h(px(28.))
                    .text_size(ui(12.))
                    .when(on, |d| d.bg(rgb(colors().selected)))
                    .on_click(cx.listener(move |v, _, _, cx| {
                        if let Some(g) = &mut v.giving {
                            g.client = Some(id.clone());
                        }
                        cx.notify();
                    })),
            );
        }
        // A grant changed with time left may keep it, as it is now.
        let left = g
            .editing
            .then(|| {
                snap.state.grants.iter().find(|x| {
                    Some(&x.client) == g.client.as_ref() && g.hosts.first() == Some(&x.host)
                })
            })
            .flatten()
            .filter(|x| !x.session)
            .and_then(|x| x.until)
            .filter(|t| *t > ai::now());
        let mut untils = div().flex().flex_wrap().gap(px(6.));
        for (u, label, sel) in left
            .map(|t| {
                (
                    Until::Kept,
                    tr!(
                        "Keep the time left: {n} min",
                        n = (t.saturating_sub(ai::now()) / 60 + 1).to_string()
                    ),
                    "ai-until:kept",
                )
            })
            .into_iter()
            .chain([
                (
                    Until::TakenBack,
                    tr!("Until I take it back"),
                    "ai-until:back",
                ),
                (
                    Until::Session,
                    tr!("While shellwing stays open"),
                    "ai-until:session",
                ),
                (Until::Hour, tr!("1 hour"), "ai-until:1h"),
                (Until::EightHours, tr!("8 hours"), "ai-until:8h"),
            ])
        {
            let on = g.until == u;
            untils = untils.child(
                outline_button(sel, &label)
                    .h(px(28.))
                    .text_size(ui(12.))
                    .when(on, |d| d.bg(rgb(colors().selected)))
                    .on_click(cx.listener(move |v, _, _, cx| {
                        if let Some(g) = &mut v.giving {
                            g.until = u;
                        }
                        cx.notify();
                    })),
            );
        }
        let plan = self
            .workspace
            .upgrade()
            .map_or(shellwing_core::license::Plan::Free, |w| w.read(cx).plan());
        let over = (!g.editing)
            .then(|| over_the_plan(plan, &snap.state, &g.hosts))
            .flatten();
        let ready = n > 0 && g.client.is_some() && g.may.iter().any(|m| *m) && over.is_none();
        let give_label = if g.editing {
            tr!("Save")
        } else if n == 0 {
            tr!("Give access")
        } else {
            tr_n!(
                n,
                "Give access to {n} host",
                "Give access to {n} hosts",
                n = n.to_string()
            )
        };
        let focused = self.filter.focus_handle(cx).is_focused(window);
        let editing = g.editing;
        card()
            .debug_selector(|| "ai-give-form".into())
            .when(!editing, |d| d
            .child(label_text(&tr!("Hosts")))
            .child(
                div()
                    .w(px(280.))
                    .h(px(30.))
                    .px(px(10.))
                    .flex()
                    .items_center()
                    .rounded(px(6.))
                    .border_1()
                    .border_color(rgb(if focused {
                        colors().accent
                    } else {
                        colors().field_edge
                    }))
                    .bg(rgb(colors().field))
                    .child(self.filter.clone()),
            )
            // The bar every list has, over it: the wheel scrolls the page
            // around it too, so the list is dragged by its own.
            .child(
                div()
                    .relative()
                    .child(hosts)
                    .child(crate::scrollbar::overlay(
                        self.hosts_scroll.clone(),
                        self.hosts_drag.clone(),
                    )),
            )
            .child(chosen)
            .child(label_text(&tr!("To")))
            .child(clients))
            .child(label_text(&tr!("For")))
            .child(untils)
            .child(label_text(&tr!("How")))
            .child({
                let mut hows = div().flex().gap(px(10.));
                for (h, name, what, sel) in [
                    (
                        AiHow::Background,
                        tr!("In the background"),
                        tr!("On a connection of its own, with no tab. Each command and its output are in AI activity."),
                        "ai-give-how:background",
                    ),
                    (
                        AiHow::Tab,
                        tr!("Through a tab"),
                        tr!("Typed into a tab to the host, in its shell, where you see it; a tab opens if none is. A password the host asks for there is yours to type."),
                        "ai-give-how:tab",
                    ),
                ] {
                    let on = g.how == h;
                    hows = hows.child(
                        div()
                            .id(sel)
                            .debug_selector(move || sel.into())
                            .flex_1()
                            .min_w_0()
                            .flex()
                            .flex_col()
                            .gap(px(4.))
                            .p(px(12.))
                            .rounded(px(10.))
                            .border_1()
                            .border_color(rgb(if on { colors().accent } else { colors().line }))
                            .bg(rgb(if on { colors().selected } else { colors().surface }))
                            .cursor_pointer()
                            .on_click(cx.listener(move |v, _, _, cx| {
                                if let Some(g) = &mut v.giving {
                                    g.how = h;
                                }
                                cx.notify();
                            }))
                            .child(div().font_weight(FontWeight::SEMIBOLD).child(name))
                            .child(hint_text(&what)),
                    );
                }
                hows
            })
            .child(label_text(&tr!("It may")))
            .child({
                let mut may = div().flex().flex_col().gap(px(6.));
                for (i, (label, what, sel)) in [
                    (tr!("Run commands"), tr!("and see what they print"), "ai-may:run"),
                    (tr!("Read files"), tr!("list folders and read files, over SFTP"), "ai-may:read"),
                    (
                        tr!("Write files"),
                        tr!("over SFTP; where risky ones wait, every write waits for you"),
                        "ai-may:write",
                    ),
                    (
                        tr!("Read notes"),
                        tr!("the notes about the host, but never a sensitive one"),
                        "ai-may:notes-read",
                    ),
                    (
                        tr!("Add to notes"),
                        tr!("a new note about the host, or more at the end of one; never changes what is there"),
                        "ai-may:notes-add",
                    ),
                    (
                        tr!("Use snippets"),
                        tr!("list the snippets offered for the host, and run one where it may run commands"),
                        "ai-may:snippets",
                    ),
                ]
                .into_iter()
                .enumerate()
                {
                    let on = g.may[i];
                    may = may.child(
                        div()
                            .id(sel)
                            .debug_selector(move || sel.into())
                            .flex()
                            .items_center()
                            .gap(px(8.))
                            .cursor_pointer()
                            .on_click(cx.listener(move |v, _, _, cx| {
                                if let Some(g) = &mut v.giving {
                                    g.may[i] = !g.may[i];
                                }
                                cx.notify();
                            }))
                            .child(crate::host_editor::checkbox(on))
                            .child(div().font_weight(FontWeight::MEDIUM).child(label))
                            .child(hint_text(&what)),
                    );
                }
                may
            })
            .child(label_text(&tr!("Commands")))
            .child({
                let mut modes = div().flex().flex_wrap().gap(px(6.));
                for m in MODES {
                    let on = g.mode == m;
                    modes = modes.child(
                        outline_button(&format!("ai-give-mode:{m:?}"), &mode_text(m).0)
                            .h(px(28.))
                            .text_size(ui(12.))
                            .when(on, |d| d.bg(rgb(colors().selected)))
                            .on_click(cx.listener(move |v, _, _, cx| {
                                if let Some(g) = &mut v.giving {
                                    g.mode = m;
                                }
                                cx.notify();
                            })),
                    );
                }
                modes
            })
            .when(!editing && !replaced.is_empty(), |d| {
                d.child(
                    div()
                        .debug_selector(|| "ai-give-replaces".into())
                        .px(px(12.))
                        .py(px(8.))
                        .rounded(px(8.))
                        .bg(rgb(colors().chip))
                        .text_size(ui(12.))
                        .child(tr!(
                            "Given to {client} already: {hosts}. Giving them again replaces what they had; to change one alone, click it under Hosts given.",
                            client = client_name.clone(),
                            hosts = replaced.join(", ")
                        )),
                )
            })
            .child(hint_text(&tr!(
                "It never sees a key, a password or a passphrase: a host that would ask for one is refused, and one whose key is not known yet waits for you to trust it. A host's output can carry words meant to steer an agent: give hosts to one you trust with them."
            )))
            .when_some(over, |d, (given, most)| {
                d.child(
                    div()
                        .debug_selector(|| "ai-give-over".into())
                        .flex()
                        .flex_wrap()
                        .items_center()
                        .gap(px(10.))
                        .px(px(12.))
                        .py(px(8.))
                        .rounded(px(8.))
                        .border_1()
                        .border_color(rgb(colors().warn_edge))
                        .bg(rgb(colors().warn_bg))
                        .text_size(ui(12.))
                        .child(
                            div()
                                .flex_1()
                                .min_w(px(200.))
                                .text_color(rgb(colors().warn_text))
                                .child(tr!(
                                    "{given} of {most} hosts on Free: take one back, or get Plus to give AI as many as you like.",
                                    given = given.to_string(),
                                    most = most.to_string()
                                )),
                        )
                        // The App Store's build sells it on the License page.
                        .child(if crate::store::there() {
                            outline_button("ai-give-plus", &tr!("Subscribe")).on_click(
                                cx.listener(|v, _, window, cx| {
                                    let _ = v.workspace.update(cx, |ws, cx| {
                                        ws.open_settings(crate::settings_view::Page::License, window, cx)
                                    });
                                }),
                            )
                        } else {
                            outline_button("ai-give-plus", &tr!("Buy Plus")).on_click(
                                cx.listener(|_, _, _, cx| {
                                    cx.open_url(&shellwing_core::license::pricing_page())
                                }),
                            )
                        }),
                )
            })
            .child(
                div()
                    .flex()
                    .justify_end()
                    .gap(px(8.))
                    .child(
                        outline_button("ai-give-cancel", &tr!("Cancel"))
                            .on_click(cx.listener(|v, _, _, cx| {
                                v.giving = None;
                                cx.notify();
                            })),
                    )
                    .child(if ready {
                        primary_button("ai-give-ok", &give_label)
                            .on_click(cx.listener(|v, _, _, cx| v.give(cx)))
                    } else {
                        outline_button("ai-give-ok", &give_label)
                            .text_color(rgb(colors().muted))
                    }),
            )
    }
}

impl AiView {
    /// What a new grant does with a command, and the risky list.
    fn modes_part(&self, snap: &AiSnap, window: &Window, cx: &mut Context<Self>) -> gpui::Div {
        let mut cards = div().flex().gap(px(10.));
        for m in MODES {
            let on = snap.state.default_mode == m;
            let (name, what) = mode_text(m);
            cards = cards.child(
                div()
                    .id(SharedString::from(format!("ai-default:{m:?}")))
                    .debug_selector(move || format!("ai-default:{m:?}"))
                    .flex_1()
                    .min_w_0()
                    .flex()
                    .flex_col()
                    .gap(px(4.))
                    .p(px(12.))
                    .rounded(px(10.))
                    .border_1()
                    .border_color(rgb(if on { colors().accent } else { colors().line }))
                    .bg(rgb(if on {
                        colors().selected
                    } else {
                        colors().surface
                    }))
                    .cursor_pointer()
                    .on_click(cx.listener(move |v, _, _, cx| v.change(cx, |s| s.default_mode = m)))
                    .child(div().font_weight(FontWeight::SEMIBOLD).child(name))
                    .child(hint_text(&what)),
            );
        }
        let focused = self.risky.focus_handle(cx).is_focused(window);
        if focused {
            self.risky_placed.set(true);
        }
        let usual = snap.state.risky.is_none();
        let lines = snap.state.risky();
        // The usual list's lines this one has not, as the app gains some.
        let lacks: Vec<&str> = shellwing_config::DEFAULT_RISKY
            .iter()
            .copied()
            .filter(|d| !lines.iter().any(|l| l.trim().eq_ignore_ascii_case(d)))
            .collect();
        let trying = self.try_command.focus_handle(cx).is_focused(window);
        let tried = self.try_command.read(cx).text().trim().to_string();
        div()
            .flex()
            .flex_col()
            .gap(px(10.))
            .child(
                div()
                    .flex()
                    .flex_col()
                    .gap(px(2.))
                    .child(heading(&tr!("When AI runs a command")))
                    .child(hint_text(&tr!(
                        "For hosts given from now on; each can be set apart in the table above. Every command is kept in AI activity, whichever this is."
                    ))),
            )
            .child(cards)
            .child(
                div()
                    .flex()
                    .items_center()
                    .gap(px(10.))
                    .child(label_text(&tr!(
                        "Risky: a command with any of these, a line each, waits for you"
                    )))
                    .child(div().flex_1())
                    .when(!usual, |d| {
                        d.child(
                            outline_button("ai-risky-usual", &tr!("The usual list"))
                                .h(px(26.))
                                .text_size(ui(12.))
                                .on_click(cx.listener(|v, _, _, cx| {
                                    v.risky_placed.set(false);
                                    v.change(cx, |s| s.risky = None);
                                    let words = shellwing_config::DEFAULT_RISKY.join("\n");
                                    v.risky.update(cx, |i, cx| i.set_text(&words, 0..0, cx));
                                })),
                        )
                    }),
            )
            .child(
                div()
                    .debug_selector(|| "ai-risky".into())
                    .px(px(10.))
                    .py(px(8.))
                    .rounded(px(8.))
                    .border_1()
                    .border_color(rgb(if focused {
                        colors().accent
                    } else {
                        colors().field_edge
                    }))
                    .bg(rgb(colors().field))
                    .font_family(self.mono.clone())
                    .text_size(ui(12.5))
                    .child(self.risky.clone()),
            )
            .when(!usual && !lacks.is_empty(), |d| {
                let missing = lacks.iter().map(|l| l.to_string()).collect::<Vec<_>>();
                let mut chips = div().flex().flex_wrap().gap(px(6.));
                for line in &lacks {
                    let line = line.to_string();
                    let id = format!("ai-risky-usual-line:{line}");
                    chips = chips.child(
                        div()
                            .id(SharedString::from(id.clone()))
                            .debug_selector(move || id.clone())
                            .h(px(22.))
                            .px(px(8.))
                            .flex()
                            .items_center()
                            .rounded_full()
                            .border_1()
                            .border_color(rgb(colors().line))
                            .bg(rgb(colors().surface))
                            .hover(|d| d.bg(rgb(colors().selected)))
                            .cursor_pointer()
                            .font_family(self.mono.clone())
                            .text_size(ui(11.5))
                            .child(format!("+ {line}"))
                            .on_click(cx.listener(move |v, _, _, cx| {
                                v.put_usual(std::slice::from_ref(&line), cx)
                            })),
                    );
                }
                d.child(
                    div()
                        .debug_selector(|| "ai-risky-lacks".into())
                        .flex()
                        .flex_col()
                        .gap(px(6.))
                        .child(
                            div()
                                .flex()
                                .items_center()
                                .gap(px(10.))
                                .child(div().flex_1().min_w_0().child(hint_text(&tr!(
                                    "Lines of the usual list this one does not have: a click puts one in where the cursor is in the list, or at its end."
                                ))))
                                .child(
                                    outline_button("ai-risky-add-usual", &tr!("Add them"))
                                        .flex_shrink_0()
                                        .h(px(26.))
                                        .text_size(ui(12.))
                                        .on_click(cx.listener(move |v, _, _, cx| {
                                            v.put_usual(&missing, cx)
                                        })),
                                ),
                        )
                        .child(chips),
                )
            })
            .child(
                div()
                    .debug_selector(|| "ai-risky-try".into())
                    .px(px(10.))
                    .py(px(6.))
                    .rounded(px(8.))
                    .border_1()
                    .border_color(rgb(if trying {
                        colors().accent
                    } else {
                        colors().field_edge
                    }))
                    .bg(rgb(colors().field))
                    .font_family(self.mono.clone())
                    .text_size(ui(12.5))
                    .child(self.try_command.clone()),
            )
            .when(!tried.is_empty(), |d| {
                let why = shellwing_core::ai::risky(&tried, &lines);
                let (verdict, text) = match why.as_deref() {
                    None => (
                        "runs",
                        tr!("It runs at once where risky ones wait: no line of the list is in it."),
                    ),
                    Some(shellwing_core::ai::UNREADABLE) => (
                        "unreadable",
                        tr!("It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe."),
                    ),
                    Some(words) => (
                        "waits",
                        tr!(
                            "It waits for you: it has {words}, from the risky list.",
                            words = words.to_string()
                        ),
                    ),
                };
                d.child(
                    div()
                        .debug_selector(move || format!("ai-risky-verdict:{verdict}"))
                        .text_size(ui(12.5))
                        .text_color(rgb(if verdict == "runs" {
                            colors().muted
                        } else {
                            colors().warn
                        }))
                        .child(text),
                )
            })
    }
}

impl AiView {
    /// How far the risky list is scrolled down.
    #[cfg(all(test, feature = "ui-tests"))]
    pub fn risky_scrolled(&self, cx: &App) -> gpui::Pixels {
        self.risky.read(cx).scrolled()
    }

    /// Puts lines of the usual list in the risky list, where its cursor is
    /// once the person has put it somewhere, else at its end; kept as
    /// typed lines are.
    fn put_usual(&mut self, lines: &[String], cx: &mut Context<Self>) {
        let at_end = !self.risky_placed.get();
        self.risky
            .update(cx, |i, cx| i.insert_lines(lines, at_end, cx));
        // The next ones follow these.
        self.risky_placed.set(true);
    }
}

/// The risky list as typed: a line each, the empty ones left out.
fn risky_lines(text: &str) -> Vec<String> {
    text.lines()
        .map(str::trim)
        .filter(|l| !l.is_empty())
        .map(str::to_string)
        .collect()
}

/// The risky list to keep: None for the usual one, so it follows the app's.
fn kept_risky(lines: Vec<String>) -> Option<Vec<String>> {
    let usual = lines
        .iter()
        .map(String::as_str)
        .eq(shellwing_config::DEFAULT_RISKY.iter().copied());
    (!usual).then_some(lines)
}

fn heading(s: &str) -> gpui::Div {
    div()
        .text_size(ui(15.))
        .font_weight(FontWeight::SEMIBOLD)
        .child(s.to_string())
}

/// A small grey label: what is paused.
fn chip(text: &str) -> gpui::Div {
    div()
        .flex_shrink_0()
        .h(px(20.))
        .px(px(8.))
        .flex()
        .items_center()
        .rounded_full()
        .bg(rgb(colors().chip))
        .text_color(rgb(colors().text))
        .text_size(ui(11.))
        .font_weight(FontWeight::SEMIBOLD)
        .child(text.to_string())
}

/// A button of the client `c`'s: its element's id is the client's, which
/// no other has (two clients may share a name, and buttons sharing an id
/// take each other's clicks); tests find it by `prefix:name`.
fn client_button(prefix: &str, c: &AiClient, label: &str) -> gpui::Stateful<gpui::Div> {
    let selector = format!("{prefix}:{}", c.name);
    outline_button(&format!("{prefix}:{}", c.id), label).debug_selector(move || selector)
}

/// One of a few choices side by side: marked when it is the one.
fn segment(id: &str, label: &str, on: bool) -> gpui::Stateful<gpui::Div> {
    let selector = id.to_string();
    div()
        .id(SharedString::from(id.to_string()))
        .debug_selector(move || selector)
        .h(px(28.))
        .px(px(12.))
        .flex()
        .items_center()
        .rounded(px(6.))
        .border_1()
        .border_color(rgb(if on { colors().accent } else { colors().line }))
        .bg(rgb(if on {
            colors().selected
        } else {
            colors().surface
        }))
        .text_size(ui(12.))
        .cursor_pointer()
        .child(label.to_string())
}

fn card() -> gpui::Div {
    div()
        .flex()
        .flex_col()
        .gap(px(10.))
        .p(px(14.))
        .rounded(px(10.))
        .border_1()
        .border_color(rgb(colors().info_edge))
        .bg(rgb(colors().surface))
}

impl Render for AiView {
    fn render(&mut self, window: &mut Window, cx: &mut Context<Self>) -> impl IntoElement {
        if self.mono.is_empty() {
            self.mono = crate::view::TermView::default_font(window).into();
        }
        let Some(snap) = self.workspace.upgrade().map(|w| w.read(cx).ai_snapshot(cx)) else {
            return div();
        };
        div()
            .debug_selector(|| "ai-page".into())
            .track_focus(&self.focus)
            .flex()
            .flex_col()
            .gap(px(26.))
            .child(self.clients_part(&snap, cx))
            .child(self.grants_part(&snap, window, cx))
            .child(self.http_part(&snap, window, cx))
            .child(self.modes_part(&snap, window, cx))
            .child(self.sudo_part(window, cx))
            .child(self.activity_part(&snap, window, cx))
    }
}

impl AiView {
    /// How much AI activity this computer keeps, in all.
    fn activity_part(&self, snap: &AiSnap, window: &Window, cx: &mut Context<Self>) -> gpui::Div {
        let mb = snap
            .state
            .activity_mb
            .unwrap_or(shellwing_config::AI_ACTIVITY_MB);
        let typed = self.activity_mb.read(cx).text().trim().to_string();
        let wrong = typed.parse::<u32>().map_or(true, |n| n < LEAST_MB);
        let focused = self.activity_mb.focus_handle(cx).is_focused(window);
        let step = |id: &'static str, label: &'static str, to: u32, cx: &mut Context<Self>| {
            outline_button(id, label)
                .h(px(30.))
                .w(px(30.))
                .px(px(0.))
                .justify_center()
                .on_click(cx.listener(move |v, _, _, cx| v.set_activity_mb(to, cx)))
        };
        div()
            .flex()
            .flex_col()
            .gap(px(10.))
            .child(
                div()
                    .flex()
                    .flex_col()
                    .gap(px(2.))
                    .child(heading(&tr!("AI activity")))
                    .child(hint_text(&tr!(
                        "Kept on this computer, as plain text, in parts of {part} MB: what each command printed, its first 64 KB. When they are more than this, the oldest part goes. AI activity shows the last 1000, and clears them all.",
                        part = (ai::log::PART / 1024 / 1024).to_string()
                    ))),
            )
            .child(
                div()
                    .flex()
                    .items_center()
                    .gap(px(6.))
                    .child(step(
                        "ai-activity-less",
                        "−",
                        mb.saturating_sub(STEP_MB).max(LEAST_MB),
                        cx,
                    ))
                    .child(
                        div()
                            .debug_selector(|| "ai-activity-mb".into())
                            .w(px(90.))
                            .h(px(30.))
                            .px(px(8.))
                            .flex()
                            .items_center()
                            .rounded(px(6.))
                            .border_1()
                            .border_color(rgb(if wrong {
                                colors().bad
                            } else if focused {
                                colors().accent
                            } else {
                                colors().field_edge
                            }))
                            .bg(rgb(colors().field))
                            .child(self.activity_mb.clone()),
                    )
                    .child(step(
                        "ai-activity-more",
                        "+",
                        mb.saturating_add(STEP_MB),
                        cx,
                    ))
                    .child(label_text("MB"))
                    .when(wrong, |d| {
                        d.child(
                            div()
                                .text_size(ui(12.))
                                .text_color(rgb(colors().bad_text))
                                .child(tr!(
                                    "At least {least} MB: {mb} MB is kept until then.",
                                    least = LEAST_MB.to_string(),
                                    mb = mb.to_string()
                                )),
                        )
                    }),
            )
    }

    /// Keeps `mb` (at least [`LEAST_MB`]) and shows it.
    /// How long sudo's password, given for an agent's command, may be kept
    /// for that client on that host.
    fn sudo_part(&self, window: &Window, cx: &mut Context<Self>) -> gpui::Div {
        let typed = self.sudo_minutes.read(cx).text().trim().to_string();
        let wrong = typed
            .parse::<u32>()
            .map_or(true, |n| n > shellwing_config::MOST_SUDO_MINUTES);
        let focused = self.sudo_minutes.focus_handle(cx).is_focused(window);
        div()
            .flex()
            .flex_col()
            .gap(px(10.))
            .child(
                div()
                    .flex()
                    .flex_col()
                    .gap(px(2.))
                    .child(heading(&tr!("sudo's password")))
                    .child(hint_text(&tr!(
                        "An agent's command that needs sudo's password waits for you to type it, every time; it never sees it. Allowed, it may be kept for that agent on that host this long, at most {most} minutes; 0: never kept.",
                        most = shellwing_config::MOST_SUDO_MINUTES.to_string()
                    ))),
            )
            .child(
                div()
                    .flex()
                    .items_center()
                    .gap(px(6.))
                    .child(
                        div()
                            .debug_selector(|| "ai-sudo-minutes".into())
                            .w(px(90.))
                            .h(px(30.))
                            .px(px(8.))
                            .flex()
                            .items_center()
                            .rounded(px(6.))
                            .border_1()
                            .border_color(rgb(if wrong {
                                colors().bad
                            } else if focused {
                                colors().accent
                            } else {
                                colors().field_edge
                            }))
                            .bg(rgb(colors().field))
                            .child(self.sudo_minutes.clone()),
                    )
                    .child(label_text(&tr!("minutes"))),
            )
    }

    fn set_activity_mb(&mut self, mb: u32, cx: &mut Context<Self>) {
        let mb = mb.max(LEAST_MB);
        self.activity_mb
            .update(cx, |i, cx| i.set_text(&mb.to_string(), 0..0, cx));
        self.change(cx, |s| {
            s.activity_mb = (mb != shellwing_config::AI_ACTIVITY_MB).then_some(mb)
        });
    }
}

/// The least AI activity keeps, in MB.
const LEAST_MB: u32 = ai::log::LEAST_MB;

/// What − and + change it by, in MB.
const STEP_MB: u32 = 32;

#[cfg(test)]
mod tests {
    use super::*;

    /// Each client's config parses as its own format, and holds the path and
    /// the token where the client reads them.
    #[test]
    fn every_config_is_well_formed() {
        let exe = r"C:\Program Files\shellwing\shellwing.exe";
        for (kind, _) in KINDS {
            let (_, text) = config_for(kind, exe, "shw_abc", None);
            assert!(!text.contains("SHELLWING_CONFIG_DIR"), "{kind}");
            assert!(text.contains("shw_abc"), "{kind}");
            match kind {
                "claude-code" => assert!(text.contains("\"C:\\Program Files")),
                "codex" => {
                    let v: toml::Value = toml::from_str(&text).expect("toml");
                    assert_eq!(v["mcp_servers"]["shellwing"]["command"].as_str(), Some(exe));
                    assert_eq!(
                        v["mcp_servers"]["shellwing"]["env"]["SHELLWING_TOKEN"].as_str(),
                        Some("shw_abc")
                    );
                }
                "stdio" => {}
                _ => {
                    let v: serde_json::Value = serde_json::from_str(&text).expect("json");
                    let key = match kind {
                        "zed" => "context_servers",
                        _ => "mcpServers",
                    };
                    assert_eq!(v[key]["shellwing"]["command"], exe, "{kind}");
                    if kind == "vscode" {
                        assert_eq!(v[key]["shellwing"]["type"], "stdio");
                        assert_eq!(v[key]["shellwing"]["tools"], json!(["*"]));
                    }
                    assert_eq!(v[key]["shellwing"]["args"][0], "mcp");
                    assert_eq!(v[key]["shellwing"]["env"]["SHELLWING_TOKEN"], "shw_abc");
                }
            }
        }
    }

    fn named(names: &[&str]) -> Vec<AiClient> {
        names
            .iter()
            .enumerate()
            .map(|(i, n)| AiClient {
                id: format!("c{i}"),
                kind: "claude-code".into(),
                name: (*n).into(),
                token_sha256: String::new(),
                added_at: 0,
                paused: false,
                folders: vec![],
                http_port: None,
                last_seen: None,
            })
            .collect()
    }

    /// Two clients of a kind are named apart: the second, and any that
    /// came before naming apart.
    #[test]
    fn clients_of_a_kind_are_named_apart() {
        assert_eq!(name_apart("Cursor", &named(&["Claude Code"])), "Cursor");
        assert_eq!(
            name_apart("Claude Code", &named(&["Claude Code", "Claude Code 2"])),
            "Claude Code 3"
        );
        assert_eq!(
            name_apart("Claude Code", &named(&["Claude Code 2"])),
            "Claude Code",
            "a name let go is taken again"
        );
        let mut clients = named(&["Claude Code", "Cursor", "Claude Code", "Claude Code"]);
        assert!(name_clients_apart(&mut clients));
        let names: Vec<&str> = clients.iter().map(|c| c.name.as_str()).collect();
        assert_eq!(
            names,
            ["Claude Code", "Cursor", "Claude Code 2", "Claude Code 3"]
        );
        assert!(!name_clients_apart(&mut clients), "once is enough");
    }

    /// Each client's config over HTTP parses as its own format, with the
    /// address and the token as a bearer where the client reads them (as
    /// each one's documentation says, 2026-12-10); Claude Desktop has none.
    #[test]
    fn a_client_stays_connected_while_any_session_lasts() {
        use ai::Via::{Http, Stdio};
        let mut connected = BTreeMap::new();
        count_connection(&mut connected, "a", Stdio, true);
        count_connection(&mut connected, "a", Stdio, true);
        count_connection(&mut connected, "a", Http, true);
        count_connection(&mut connected, "a", Stdio, false);
        assert_eq!(connected["a"].len(), 2, "one stdio session left, and HTTP");
        assert_eq!(
            connected_said(&connected["a"]),
            "connected over stdio and HTTP"
        );
        count_connection(&mut connected, "a", Stdio, false);
        assert_eq!(connected_said(&connected["a"]), "connected over HTTP");
        count_connection(&mut connected, "a", Http, false);
        assert!(connected.is_empty(), "{connected:?}");
        // A going never heard coming (the app opened after it) counts
        // nothing.
        count_connection(&mut connected, "b", Stdio, false);
        assert!(connected.is_empty(), "{connected:?}");
    }

    #[test]
    fn every_kind_is_told_how_it_connects() {
        assert!(connect_hint("claude-code").contains("/mcp"));
        for (kind, name) in KINDS {
            let hint = connect_hint(kind);
            assert!(hint.starts_with("Not connected yet"), "{kind}: {hint}");
            if !matches!(kind, "claude-code" | "stdio") {
                assert!(hint.contains(name), "{kind}: {hint}");
            }
        }
    }

    #[test]
    fn every_http_config_is_well_formed() {
        let url = http_url(27193);
        assert_eq!(url, "http://127.0.0.1:27193/mcp");
        for (kind, _) in KINDS {
            let Some((_, text)) = http_config_for(kind, &url, "shw_abc") else {
                assert_eq!(kind, "claude-desktop", "only it takes no URL");
                continue;
            };
            assert!(text.contains(&url), "{kind}: {text}");
            assert!(text.contains("Bearer shw_abc"), "{kind}: {text}");
            match kind {
                "claude-code" => assert!(
                    text.starts_with("claude mcp add --transport http --scope user shellwing ")
                        && text.ends_with("--header \"Authorization: Bearer shw_abc\""),
                    "{text}"
                ),
                "codex" => {
                    let v: toml::Value = toml::from_str(&text).expect("toml");
                    let s = &v["mcp_servers"]["shellwing"];
                    assert_eq!(s["url"].as_str(), Some(url.as_str()));
                    assert_eq!(
                        s["http_headers"]["Authorization"].as_str(),
                        Some("Bearer shw_abc")
                    );
                }
                "stdio" => {}
                _ => {
                    let v: serde_json::Value = serde_json::from_str(&text).expect("json");
                    let (key, at) = match kind {
                        "zed" => ("context_servers", "url"),
                        "gemini" => ("mcpServers", "httpUrl"),
                        _ => ("mcpServers", "url"),
                    };
                    let s = &v[key]["shellwing"];
                    assert_eq!(s[at], url, "{kind}");
                    assert_eq!(s["headers"]["Authorization"], "Bearer shw_abc", "{kind}");
                    let kind_said = match kind {
                        "vscode" => Some("http"),
                        "cline" => Some("streamableHttp"),
                        _ => None,
                    };
                    assert_eq!(s["type"].as_str(), kind_said, "{kind}");
                    assert!(s.get("command").is_none(), "{kind}");
                    if kind == "vscode" {
                        assert_eq!(s["tools"], json!(["*"]));
                    }
                }
            }
        }
    }

    /// An app on a config directory of its own tells the client which, so
    /// `shellwing mcp` reaches it and not the app on the platform's.
    #[test]
    fn a_config_directory_of_its_own_goes_with_the_token() {
        let (exe, dir) = ("/opt/shellwing/shellwing", "/home/me/shellwing test");
        for (kind, _) in KINDS {
            let (_, text) = config_for(kind, exe, "shw_abc", Some(dir));
            match kind {
                "claude-code" => assert!(
                    text.contains("--env SHELLWING_CONFIG_DIR=\"/home/me/shellwing test\" --"),
                    "{text}"
                ),
                "codex" => {
                    let v: toml::Value = toml::from_str(&text).expect("toml");
                    assert_eq!(
                        v["mcp_servers"]["shellwing"]["env"]["SHELLWING_CONFIG_DIR"].as_str(),
                        Some(dir)
                    );
                }
                "stdio" => assert!(
                    text.contains(&format!("SHELLWING_CONFIG_DIR={dir}")),
                    "{text}"
                ),
                _ => {
                    let v: serde_json::Value = serde_json::from_str(&text).expect("json");
                    let key = match kind {
                        "zed" => "context_servers",
                        _ => "mcpServers",
                    };
                    assert_eq!(
                        v[key]["shellwing"]["env"]["SHELLWING_CONFIG_DIR"], dir,
                        "{kind}"
                    );
                }
            }
        }
    }
}
