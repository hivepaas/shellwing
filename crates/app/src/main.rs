//! shellwing: a native SSH client.
//!
//! Usage: `shellwing [-L|-R|-D spec]... [[user@]host[:port]]`. Without a host the
//! window opens with the host list. `-L`, `-R` and `-D` forward ports as ssh's
//! options do, in the tab the host opens in. `host` may be a host from `hosts.toml` in the config directory
//! or an alias from `~/.ssh/config` (`$SHELLWING_SSH_CONFIG` overrides the file).
//! Settings and themes come from the config directory too (see
//! `docs/configuration.md`). Authentication follows OpenSSH: agent keys, key
//! files, keyboard-interactive, password; any passphrase, code or password is
//! asked for in the terminal. A new host key is shown with its fingerprint and
//! must be accepted; a changed one is refused. In a debug build
//! `$SHELLWING_PASSWORD` is tried once before asking (a release ignores it),
//! and `$SHELLWING_KNOWN_HOSTS` replaces `~/.ssh/known_hosts` (both meant for
//! scripts and benchmarks).

// A GUI program on Windows: no console window opens beside it.
#![cfg_attr(windows, windows_subsystem = "windows")]

mod access;
mod activity_view;
mod ai_view;
mod app_lock;
mod app_store;
mod chrome;
mod colors;
mod copies;
mod drop_in;
mod editors;
mod files;
mod group_editor;
mod host_editor;
mod host_icons;
mod hotkeys;
mod import_view;
mod input;
mod keys_view;
mod known_hosts_view;
mod library_window;
mod look;
#[cfg(target_os = "macos")]
mod menus;
mod move_in;
mod note_images;
mod note_window;
mod notice;
mod palette;
mod pane;
mod placement;
mod prompt;
mod run_view;
mod scrollbar;
mod settings_view;
mod shell_syntax;
mod sidebar;
mod snippet_window;
mod snippets_view;
mod store;
mod sync_panel;
mod tab_overview;
mod term_viewer;
mod ui_font;
mod url_scheme;
mod view;
mod workspace;

#[cfg(all(test, feature = "ui-tests"))]
mod ui_tests;

use std::sync::Arc;
use std::time::Duration;

use gpui::{App, AppContext as _, Entity, WindowDecorations, WindowOptions};
use shellwing_config::Store;

// The UI-free half, under the names the app's modules use.
use shellwing_core::{
    Writer, bench, environment, library, local, placing, secrets, session, snippets,
    sync as syncing, target,
};

/// Icons drawn into the binary: the app has no other files.
struct Assets;

const ICONS: &[(&str, &[u8])] = &[
    (
        "icons/folder-plus.svg",
        include_bytes!("../assets/icons/folder-plus.svg"),
    ),
    ("icons/home.svg", include_bytes!("../assets/icons/home.svg")),
    ("icons/info.svg", include_bytes!("../assets/icons/info.svg")),
    ("icons/run.svg", include_bytes!("../assets/icons/run.svg")),
    (
        "icons/chevron-down.svg",
        include_bytes!("../assets/icons/chevron-down.svg"),
    ),
    (
        "icons/chevron-right.svg",
        include_bytes!("../assets/icons/chevron-right.svg"),
    ),
    (
        "icons/laptop.svg",
        include_bytes!("../assets/icons/laptop.svg"),
    ),
    (
        "icons/refresh.svg",
        include_bytes!("../assets/icons/refresh.svg"),
    ),
    (
        "icons/upload.svg",
        include_bytes!("../assets/icons/upload.svg"),
    ),
    ("icons/logo.svg", include_bytes!("../assets/icons/logo.svg")),
    // The other apps from the same author, as About shows them: drawn in
    // their own colors, as images.
    (
        "brands/tracewing.svg",
        include_bytes!("../assets/brands/tracewing.svg"),
    ),
    (
        "brands/packwing.svg",
        include_bytes!("../assets/brands/packwing.svg"),
    ),
    ("icons/tabs.svg", include_bytes!("../assets/icons/tabs.svg")),
    (
        "icons/cloud.svg",
        include_bytes!("../assets/icons/cloud.svg"),
    ),
    (
        "icons/check.svg",
        include_bytes!("../assets/icons/check.svg"),
    ),
    ("icons/eye.svg", include_bytes!("../assets/icons/eye.svg")),
    (
        "icons/users.svg",
        include_bytes!("../assets/icons/users.svg"),
    ),
    (
        "icons/eye-off.svg",
        include_bytes!("../assets/icons/eye-off.svg"),
    ),
    (
        "icons/terminal.svg",
        include_bytes!("../assets/icons/terminal.svg"),
    ),
    (
        "icons/folder.svg",
        include_bytes!("../assets/icons/folder.svg"),
    ),
    ("icons/file.svg", include_bytes!("../assets/icons/file.svg")),
    (
        "icons/panel-close.svg",
        include_bytes!("../assets/icons/panel-close.svg"),
    ),
    (
        "icons/panel-open.svg",
        include_bytes!("../assets/icons/panel-open.svg"),
    ),
    (
        "icons/search.svg",
        include_bytes!("../assets/icons/search.svg"),
    ),
    (
        "icons/server.svg",
        include_bytes!("../assets/icons/server.svg"),
    ),
    (
        "icons/settings.svg",
        include_bytes!("../assets/icons/settings.svg"),
    ),
    (
        "icons/minimize.svg",
        include_bytes!("../assets/icons/minimize.svg"),
    ),
    (
        "icons/maximize.svg",
        include_bytes!("../assets/icons/maximize.svg"),
    ),
    (
        "icons/close.svg",
        include_bytes!("../assets/icons/close.svg"),
    ),
    // The caption buttons as Windows draws them.
    (
        "icons/win-minimize.svg",
        include_bytes!("../assets/icons/win-minimize.svg"),
    ),
    (
        "icons/win-maximize.svg",
        include_bytes!("../assets/icons/win-maximize.svg"),
    ),
    (
        "icons/win-restore.svg",
        include_bytes!("../assets/icons/win-restore.svg"),
    ),
    (
        "icons/win-close.svg",
        include_bytes!("../assets/icons/win-close.svg"),
    ),
    (
        "icons/cloud/akamai.svg",
        include_bytes!("../assets/icons/cloud/akamai.svg"),
    ),
    (
        "icons/cloud/alibaba-cloud.svg",
        include_bytes!("../assets/icons/cloud/alibaba-cloud.svg"),
    ),
    (
        "icons/cloud/cloudflare.svg",
        include_bytes!("../assets/icons/cloud/cloudflare.svg"),
    ),
    (
        "icons/cloud/digitalocean.svg",
        include_bytes!("../assets/icons/cloud/digitalocean.svg"),
    ),
    (
        "icons/cloud/google-cloud.svg",
        include_bytes!("../assets/icons/cloud/google-cloud.svg"),
    ),
    (
        "icons/cloud/hetzner.svg",
        include_bytes!("../assets/icons/cloud/hetzner.svg"),
    ),
    (
        "icons/cloud/openstack.svg",
        include_bytes!("../assets/icons/cloud/openstack.svg"),
    ),
    (
        "icons/cloud/ovh.svg",
        include_bytes!("../assets/icons/cloud/ovh.svg"),
    ),
    (
        "icons/cloud/scaleway.svg",
        include_bytes!("../assets/icons/cloud/scaleway.svg"),
    ),
    (
        "icons/cloud/upcloud.svg",
        include_bytes!("../assets/icons/cloud/upcloud.svg"),
    ),
    (
        "icons/cloud/vmware.svg",
        include_bytes!("../assets/icons/cloud/vmware.svg"),
    ),
    (
        "icons/cloud/vultr.svg",
        include_bytes!("../assets/icons/cloud/vultr.svg"),
    ),
    (
        "icons/os/alma.svg",
        include_bytes!("../assets/icons/os/alma.svg"),
    ),
    (
        "icons/os/alpine.svg",
        include_bytes!("../assets/icons/os/alpine.svg"),
    ),
    (
        "icons/os/arch.svg",
        include_bytes!("../assets/icons/os/arch.svg"),
    ),
    (
        "icons/os/centos.svg",
        include_bytes!("../assets/icons/os/centos.svg"),
    ),
    (
        "icons/os/debian.svg",
        include_bytes!("../assets/icons/os/debian.svg"),
    ),
    (
        "icons/os/fedora.svg",
        include_bytes!("../assets/icons/os/fedora.svg"),
    ),
    (
        "icons/os/freebsd.svg",
        include_bytes!("../assets/icons/os/freebsd.svg"),
    ),
    (
        "icons/os/kali.svg",
        include_bytes!("../assets/icons/os/kali.svg"),
    ),
    (
        "icons/os/linux.svg",
        include_bytes!("../assets/icons/os/linux.svg"),
    ),
    (
        "icons/os/macos.svg",
        include_bytes!("../assets/icons/os/macos.svg"),
    ),
    (
        "icons/os/mint.svg",
        include_bytes!("../assets/icons/os/mint.svg"),
    ),
    (
        "icons/os/nixos.svg",
        include_bytes!("../assets/icons/os/nixos.svg"),
    ),
    (
        "icons/os/opensuse.svg",
        include_bytes!("../assets/icons/os/opensuse.svg"),
    ),
    (
        "icons/os/openwrt.svg",
        include_bytes!("../assets/icons/os/openwrt.svg"),
    ),
    (
        "icons/os/proxmox.svg",
        include_bytes!("../assets/icons/os/proxmox.svg"),
    ),
    (
        "icons/os/raspberry-pi.svg",
        include_bytes!("../assets/icons/os/raspberry-pi.svg"),
    ),
    (
        "icons/os/redhat.svg",
        include_bytes!("../assets/icons/os/redhat.svg"),
    ),
    (
        "icons/os/rocky.svg",
        include_bytes!("../assets/icons/os/rocky.svg"),
    ),
    (
        "icons/os/truenas.svg",
        include_bytes!("../assets/icons/os/truenas.svg"),
    ),
    (
        "icons/os/ubuntu.svg",
        include_bytes!("../assets/icons/os/ubuntu.svg"),
    ),
    (
        "icons/os/windows.svg",
        include_bytes!("../assets/icons/os/windows.svg"),
    ),
    (
        "icons/theme/bastion.svg",
        include_bytes!("../assets/icons/theme/bastion.svg"),
    ),
    (
        "icons/theme/compute.svg",
        include_bytes!("../assets/icons/theme/compute.svg"),
    ),
    (
        "icons/theme/container.svg",
        include_bytes!("../assets/icons/theme/container.svg"),
    ),
    (
        "icons/theme/database.svg",
        include_bytes!("../assets/icons/theme/database.svg"),
    ),
    (
        "icons/theme/firewall.svg",
        include_bytes!("../assets/icons/theme/firewall.svg"),
    ),
    (
        "icons/theme/git.svg",
        include_bytes!("../assets/icons/theme/git.svg"),
    ),
    (
        "icons/theme/mail.svg",
        include_bytes!("../assets/icons/theme/mail.svg"),
    ),
    (
        "icons/theme/router.svg",
        include_bytes!("../assets/icons/theme/router.svg"),
    ),
    (
        "icons/theme/storage.svg",
        include_bytes!("../assets/icons/theme/storage.svg"),
    ),
    (
        "icons/theme/test.svg",
        include_bytes!("../assets/icons/theme/test.svg"),
    ),
    (
        "icons/theme/web.svg",
        include_bytes!("../assets/icons/theme/web.svg"),
    ),
];

impl gpui::AssetSource for Assets {
    fn load(&self, path: &str) -> gpui::Result<Option<std::borrow::Cow<'static, [u8]>>> {
        Ok(ICONS
            .iter()
            .find(|(p, _)| *p == path)
            .map(|(_, bytes)| std::borrow::Cow::Borrowed(*bytes)))
    }

    fn list(&self, path: &str) -> gpui::Result<Vec<gpui::SharedString>> {
        Ok(ICONS
            .iter()
            .filter(|(p, _)| p.starts_with(path))
            .map(|(p, _)| (*p).into())
            .collect())
    }
}

/// How often the config files are checked for edits.
const CONFIG_POLL: Duration = Duration::from_millis(500);

const USAGE: &str = "usage: shellwing [-L|-R|-D spec]... [[user@]host[:port]]
       shellwing --local
       shellwing mcp
  host     a name from hosts.toml, an alias from ~/.ssh/config, or a host name
  --local  a shell on this computer
  mcp      the MCP server an AI client starts (Settings › AI gives its config)
  -L spec  [bind:]port:host:hostport  a port here reaches host:hostport from the server
  -R spec  [bind:]port:host:hostport  a port on the server reaches host:hostport from here
  -D spec  [bind:]port                a SOCKS proxy here, going out from the server";

/// The host to open and the forwards for it, from the command line.
fn parse_args(
    mut args: impl Iterator<Item = String>,
) -> Result<(Option<String>, Vec<String>), String> {
    let (mut host, mut forwards) = (None, vec![]);
    while let Some(a) = args.next() {
        match a.as_str() {
            "-L" | "-R" | "-D" => {
                let spec = args.next().ok_or(format!("{a} needs a value"))?;
                forwards.push(format!("{a} {spec}"));
            }
            "--local" if crate::app_store::BUILD => {
                return Err(crate::app_store::no_local_terminal());
            }
            "--local" if host.is_some() => return Err("only one host can be given".into()),
            "--local" => host = Some(local::SPEC.to_string()),
            s if ["-L", "-R", "-D"].iter().any(|f| s.starts_with(f)) => forwards.push(a),
            s if s.starts_with('-') => return Err(format!("unknown option {s}")),
            _ if host.is_some() => return Err("only one host can be given".into()),
            _ => host = Some(a),
        }
    }
    for f in &forwards {
        f.parse::<shellwing_ssh::Forward>()
            .map_err(|e| e.to_string())?;
    }
    if !forwards.is_empty() && host.as_deref().is_none_or(|h| h == local::SPEC) {
        return Err("forwards need a host to go through".into());
    }
    Ok((host, forwards))
}

/// Windows starts a GUI program without a console. Started from a terminal,
/// the app takes that one, so `--help`, errors and logs are written there.
#[cfg(windows)]
#[allow(unsafe_code)]
fn attach_console() {
    use windows_sys::Win32::System::Console::{ATTACH_PARENT_PROCESS, AttachConsole};
    // SAFETY: no pointers or handles go in. Without a parent console it
    // fails and changes nothing, which is what a start from Explorer wants.
    unsafe { AttachConsole(ATTACH_PARENT_PROCESS) };
}

/// One shellwing per config: with one open already, it comes forward and
/// opens what this one was asked to, and this one ends. Two on the same
/// config would each write it over the other's.
/// `SHELLWING_SECOND_INSTANCE=1` opens a second one all the same.
fn shown_by_the_open_one() -> bool {
    if std::env::var_os("SHELLWING_SECOND_INSTANCE").is_some_and(|v| v == "1") {
        return false;
    }
    let Some(dir) = Store::default_dir() else {
        return false;
    };
    let at = shellwing_core::ai::socket::Endpoint::for_config(&dir);
    let args: Vec<String> = std::env::args().skip(1).collect();
    let shown = tokio::runtime::Builder::new_current_thread()
        .enable_all()
        .build()
        .is_ok_and(|rt| rt.block_on(shellwing_core::ai::socket::show(&at, &args)));
    if shown {
        eprintln!(
            "shellwing is open already (on {}): it came forward. SHELLWING_SECOND_INSTANCE=1 opens a second one.",
            dir.display()
        );
    }
    shown
}

/// `shellwing mcp`: what an AI client starts as its MCP server.
fn mcp_bridge() -> anyhow::Result<()> {
    let at = Store::default_dir()
        .map(|d| shellwing_core::ai::socket::Endpoint::for_config(&d))
        .ok_or_else(|| anyhow::anyhow!("no config directory"))?;
    let rt = tokio::runtime::Builder::new_current_thread()
        .enable_all()
        .build()?;
    rt.block_on(shellwing_core::ai::socket::bridge(
        at,
        std::env::var("SHELLWING_TOKEN").ok(),
    ))?;
    Ok(())
}

fn main() -> anyhow::Result<()> {
    app_store::use_the_container();
    // An AI client's MCP server: its stdio to the running app, and nothing
    // drawn (docs/configuration.md, AI access). First: the stdio is the
    // client's pipes, not a console's.
    if std::env::args().nth(1).as_deref() == Some("mcp") {
        return mcp_bridge();
    }
    #[cfg(windows)]
    attach_console();
    if std::env::args().skip(1).any(|a| a == "-h" || a == "--help") {
        println!("{USAGE}");
        return Ok(());
    }
    // iCloud's sign-in coming back (url_scheme.rs) is for the open app,
    // which waits for it; with none open, nothing waits: this one opens.
    let given = std::env::args()
        .skip(1)
        .filter(|a| !shellwing_remote::icloud::web::is_callback(a));
    let (arg, forwards) = match parse_args(given) {
        Ok(a) => a,
        Err(e) => {
            eprintln!("shellwing: {e}\n{USAGE}");
            std::process::exit(2);
        }
    };
    if shown_by_the_open_one() {
        return Ok(());
    }
    // In the App Sandbox, the folders given before (~/.ssh, Downloads) are
    // reached again before anything reads them.
    // The App Store's build, moving from shellwing.app: a copy made on the
    // last run takes the folder's place, before anything reads it.
    if app_store::BUILD
        && let Some(dir) = Store::default_dir()
        && let Some(Err(e)) = move_in::finish(&dir)
    {
        eprintln!("shellwing: the copy of shellwing.app's folder did not take its place: {e}");
    }
    let access = Store::default_dir()
        .map(|d| access::Access::load(&d))
        .unwrap_or_default();
    let (live, problems) = look::Live::open(Store::default_dir().map(Store::new));
    // The app's language, before anything is said.
    shellwing_i18n::set_language(live.settings().general.language.as_deref());
    // A note's text kept from another device's edit is titled in it.
    shellwing_vault::title_copies(syncing::copy_title);
    // iCloud, where this build may reach it (signed with its entitlement).
    #[cfg(target_os = "macos")]
    shellwing_remote::icloud::set_platform_store(shellwing_cloudkit::store());
    // One network runtime for every tab.
    let rt = tokio::runtime::Builder::new_multi_thread()
        .enable_all()
        .thread_name("shellwing-net")
        .build()?;
    let rt_handle = rt.handle().clone();
    let bench = std::env::var("SHELLWING_BENCH")
        .ok()
        .filter(|m| !m.is_empty())
        .map(|m| (m, Arc::new(bench::Probe::new())));

    gpui_platform::application()
        .with_assets(Assets)
        .run(move |cx: &mut App| {
            // Questions are drawn in the app's look on every system, not in
            // each one's own dialog (and Linux has none: GPUI would draw a
            // white box).
            cx.set_prompt_builder(prompt::render);
            // Linux's UI font, where the settings name none.
            let ui_family = ui_font::find(cx);
            cx.set_global(ui_font::SystemUiFont(ui_family));
            cx.set_global(access);
            // The notes' editor: its keys, while it has the focus.
            shellwing_note_editor::bind_keys(cx);
            // The Mac's menu bar: shellwing's menu, Edit, Window and Help.
            #[cfg(target_os = "macos")]
            menus::install(cx);
            app_lock::guard_other_windows(cx);
            let window_bounds = placement::initial(live.store().and_then(|s| s.window_state()), cx);
            // GNOME's Wayland compositor draws no window frame, so Linux gets
            // client-side decorations. macOS and Windows keep the system's frame
            // but hide its title bar, and the app draws its own in its place,
            // with the tabs in it (see chrome::window_chrome).
            let client_side = cfg!(any(target_os = "linux", target_os = "freebsd"));
            let options = WindowOptions {
                window_bounds: Some(window_bounds),
                window_min_size: Some(gpui::size(
                    gpui::px(placement::MIN_SIZE.0),
                    gpui::px(placement::MIN_SIZE.1),
                )),
                window_decorations: client_side.then_some(WindowDecorations::Client),
                titlebar: (!client_side).then(|| gpui::TitlebarOptions {
                    title: Some("shellwing".into()),
                    appears_transparent: true,
                    traffic_light_position: Some(chrome::TRAFFIC_LIGHTS),
                }),
                app_id: Some("shellwing".into()),
                ..Default::default()
            };
            let mut setup = Some((live, problems, bench));
            let Ok(window) = cx.open_window(options, |window, cx| {
                cx.new(|cx| {
                    let (live, problems, bench) = setup
                        .take()
                        .unwrap_or_else(|| (look::Live::open(None).0, vec![], None));
                    let mut ws =
                        workspace::Workspace::new(live, problems, rt_handle.clone(), bench, cx);
                    ws.start(arg.as_deref(), &forwards, window, cx);
                    ws
                })
            }) else {
                eprintln!("cannot open a window");
                cx.quit();
                return;
            };
            let Ok(ws) = window.update(cx, |_, _, cx| cx.entity()) else {
                return;
            };
            let ws: Entity<workspace::Workspace> = ws;
            let _ = window.update(cx, |ws, window, cx| {
                let active = ws.active_index();
                ws.activate(active, window, cx);
                cx.activate(true);
                ws.track_bounds(window, cx);
                ws.track_appearance(window, cx);
                ws.sync_on_focus(window, cx);
                ws.guard_close(window, cx);
            });
            // One window: closing it quits, on macOS too, where apps otherwise stay
            // in the Dock with no window and no way to open one.
            // Note windows go with the main one.
            cx.on_window_closed(|cx, _| {
                let main = cx
                    .windows()
                    .iter()
                    .any(|w| w.downcast::<workspace::Workspace>().is_some());
                if !main {
                    cx.quit();
                }
            })
            .detach();
            // Edits to the config files apply while running.
            cx.spawn(async move |cx| {
                loop {
                    cx.background_executor().timer(CONFIG_POLL).await;
                    ws.update(cx, |ws, cx| ws.poll_config(cx));
                }
            })
            .detach();
        });
    drop(rt);
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::parse_args;

    fn parse(args: &[&str]) -> Result<(Option<String>, Vec<String>), String> {
        parse_args(args.iter().map(|a| a.to_string()))
    }

    #[test]
    fn reads_a_host_and_its_forwards() {
        assert_eq!(parse(&[]), Ok((None, vec![])));
        // The App Store's build has no local terminal, and says so.
        if crate::app_store::BUILD {
            assert_eq!(
                parse(&["--local"]),
                Err(crate::app_store::no_local_terminal())
            );
        } else {
            assert_eq!(
                parse(&["--local"]),
                Ok((Some(crate::local::SPEC.into()), vec![]))
            );
        }
        assert_eq!(
            parse(&["-L", "8080:localhost:80", "-D1080", "me@web"]),
            Ok((
                Some("me@web".into()),
                vec!["-L 8080:localhost:80".into(), "-D1080".into()]
            ))
        );
        for (args, why) in [
            (&["-L"][..], "needs a value"),
            (&["-L", "80", "web"], "bad forward"),
            (&["-D", "1080"], "need a host"),
            (&["-x", "web"], "unknown option"),
            (&["a", "b"], "only one host"),
            (&["--local", "web"], "only one host"),
            (&["-D", "1080", "--local"], "need a host"),
        ] {
            // The App Store's build refuses --local before anything else.
            if crate::app_store::BUILD && args.contains(&"--local") {
                continue;
            }
            let e = parse(args).expect_err(why);
            assert!(e.contains(why), "{args:?}: {e}");
        }
    }
}
