//! The Mac's menu bar: shellwing's menu (About, Settings, Services, Hide,
//! Quit), Edit, Window and Help. Without it the bar holds only shellwing's name,
//! whose menu is empty and opens nothing when clicked.
//!
//! The menus show no keys: the window's own shortcuts (hotkeys.rs, which
//! config.toml may change) handle those, and a key the menu took too would
//! run twice. Edit's commands are typed into the window in front, as its keys
//! (Cmd+C…), so each view does what it does for them.

use gpui::{App, Keystroke, Menu, MenuItem, SystemMenuType, Window, actions};
use shellwing_i18n::tr;

use crate::settings_view::Page;
use crate::workspace::Workspace;

actions!(
    shellwing_menu,
    [
        About,
        OpenSettings,
        Hide,
        HideOthers,
        ShowAll,
        Quit,
        Cut,
        Copy,
        Paste,
        SelectAll,
        Minimize,
        Zoom,
        Website,
    ]
);

const SITE: &str = "https://shellwing.app";

/// Sets the menu bar, and what its commands do.
pub fn install(cx: &mut App) {
    cx.on_action(|_: &About, cx| {
        in_workspace(cx, |ws, window, cx| {
            ws.open_settings(Page::About, window, cx)
        })
    });
    cx.on_action(|_: &OpenSettings, cx| {
        in_workspace(cx, |ws, window, cx| {
            ws.open_settings(Page::Appearance, window, cx)
        })
    });
    cx.on_action(|_: &Hide, cx| cx.hide());
    cx.on_action(|_: &HideOthers, cx| cx.hide_other_apps());
    cx.on_action(|_: &ShowAll, cx| cx.unhide_other_apps());
    cx.on_action(|_: &Quit, cx| quit(cx));
    cx.on_action(|_: &Cut, cx| type_keys("cmd-x", cx));
    cx.on_action(|_: &Copy, cx| type_keys("cmd-c", cx));
    cx.on_action(|_: &Paste, cx| type_keys("cmd-v", cx));
    cx.on_action(|_: &SelectAll, cx| type_keys("cmd-a", cx));
    cx.on_action(|_: &Minimize, cx| in_front(cx, |window, _| window.minimize_window()));
    cx.on_action(|_: &Zoom, cx| in_front(cx, |window, _| window.zoom_window()));
    cx.on_action(|_: &Website, cx| cx.open_url(SITE));
    cx.set_menus(menus());
}

fn menus() -> Vec<Menu> {
    vec![
        Menu::new("shellwing").items([
            MenuItem::action(tr!("About shellwing"), About),
            MenuItem::separator(),
            MenuItem::action(tr!("Settings…"), OpenSettings),
            MenuItem::separator(),
            MenuItem::os_submenu(tr!("Services"), SystemMenuType::Services),
            MenuItem::separator(),
            MenuItem::action(tr!("Hide shellwing"), Hide),
            MenuItem::action(tr!("Hide Others"), HideOthers),
            MenuItem::action(tr!("Show All"), ShowAll),
            MenuItem::separator(),
            MenuItem::action(tr!("Quit shellwing"), Quit),
        ]),
        Menu::new(tr!("Edit")).items([
            MenuItem::action(tr!("Cut"), Cut),
            MenuItem::action(tr!("Copy"), Copy),
            MenuItem::action(tr!("Paste"), Paste),
            MenuItem::action(tr!("Select All"), SelectAll),
        ]),
        // "Window" in English is the one macOS lists the windows in.
        Menu::new(tr!("Window")).items([
            MenuItem::action(tr!("Minimize"), Minimize),
            MenuItem::action(tr!("Zoom"), Zoom),
        ]),
        Menu::new(tr!("Help")).items([MenuItem::action(tr!("shellwing Website"), Website)]),
    ]
}

/// Runs `f` in the main window, brought to the front. Later, not at once:
/// a menu's command comes while the window in front is being updated, and a
/// window cannot be updated again inside its own update.
fn in_workspace(
    cx: &mut App,
    f: impl FnOnce(&mut Workspace, &mut Window, &mut gpui::Context<Workspace>) + 'static,
) {
    cx.defer(move |cx| {
        let Some(main) = main_window(cx) else {
            return;
        };
        let _ = main.update(cx, |ws, window, cx| {
            window.activate_window();
            f(ws, window, cx);
        });
    });
}

fn main_window(cx: &App) -> Option<gpui::WindowHandle<Workspace>> {
    cx.windows().iter().find_map(|w| w.downcast::<Workspace>())
}

/// Quits as the Quit shortcut does: asking first while sessions are open.
fn quit(cx: &mut App) {
    cx.defer(|cx| {
        let Some(main) = main_window(cx) else {
            return cx.quit();
        };
        let _ = main.update(cx, |ws, window, cx| {
            if ws.may_quit(window, cx) {
                cx.quit();
            }
        });
    });
}

/// Runs `f` in the window in front, later (as [`in_workspace`]).
fn in_front(cx: &mut App, f: impl FnOnce(&mut Window, &mut App) + 'static) {
    let Some(front) = cx.active_window() else {
        return;
    };
    cx.defer(move |cx| {
        let _ = front.update(cx, |_, window, cx| f(window, cx));
    });
}

/// Types `keys` into the window in front, as if pressed.
fn type_keys(keys: &str, cx: &mut App) {
    let Ok(keystroke) = Keystroke::parse(keys) else {
        return;
    };
    in_front(cx, move |window, cx| {
        window.dispatch_keystroke(keystroke, cx);
    });
}
