//! Tabs and panes: several sessions in one window, as a user keeps them.

use super::{Policy, Ui, scenario};
use crate::session::Status;

fn signed_in(ui: &mut Ui) -> super::Server {
    let server = ui.server(Policy::password());
    ui.trust(&server);
    ui.connect(&server.spec());
    ui.login();
    server
}

scenario!(
    /// Two tabs to two servers: each keeps its own session, and switching
    /// tabs switches what is typed into.
    two_tabs_two_servers,
    |ui| {
        let a = signed_in(ui);
        let b = ui.server(Policy::password());
        ui.trust(&b);
        ui.palette(&b.spec());
        ui.wait_until("a second tab", |ui| ui.tabs() == 2);
        ui.login();
        ui.line("to b");
        ui.wait_for("you said: to b");
        ui.keys("ctrl-tab");
        ui.wait_until("the first tab", |ui| ui.ws(|ws, _, _| ws.active_index()) == 0);
        ui.line("to a");
        ui.wait_for("you said: to a");
        assert_eq!(a.seen(|s| s.lines.clone()), ["to a"]);
        assert_eq!(b.seen(|s| s.lines.clone()), ["to b"]);
    }
);

scenario!(
    /// Alt+number (Cmd on macOS) goes straight to a tab.
    go_to_a_tab_by_number,
    |ui| {
        let server = signed_in(ui);
        ui.palette_new_tab(&server.spec());
        ui.wait_until("a second tab", |ui| ui.tabs() == 2);
        ui.login();
        let first = if cfg!(target_os = "macos") { "cmd-1" } else { "alt-1" };
        ui.keys(first);
        ui.wait_until("the first tab", |ui| ui.ws(|ws, _, _| ws.active_index()) == 0);
        let second = if cfg!(target_os = "macos") { "cmd-2" } else { "alt-2" };
        ui.keys(second);
        ui.wait_until("the second tab", |ui| ui.ws(|ws, _, _| ws.active_index()) == 1);
    }
);

scenario!(
    /// Splitting a pane opens a second session to the same host beside it.
    split_opens_a_second_session,
    |ui| {
        let server = signed_in(ui);
        ui.shortcut("d");
        ui.wait_until("two panes", |ui| ui.panes() == 2);
        ui.login();
        ui.line("in the new pane");
        ui.wait_for("you said: in the new pane");
        assert_eq!(ui.tabs(), 1);
        assert_eq!(server.seen(|s| s.connections), 2);
    }
);

scenario!(
    /// The app's own question (as drawn outside tests) takes Tab and Shift+Tab
    /// along its buttons, and Enter presses the one chosen: Close at first.
    a_question_takes_tab,
    |ui| {
        ui.cx.update(|cx| cx.set_prompt_builder(crate::prompt::render));
        ui.connect("local:");
        ui.wait_until("the shell to start", |ui| ui.status() == Status::Connected);
        ui.shortcut("w");
        ui.wait_until("the question", |ui| ui.find("prompt-card").is_some());
        ui.keys("tab");
        ui.keys("enter");
        ui.wait_until("it answered", |ui| ui.find("prompt-card").is_none());
        assert_eq!(ui.tabs(), 1, "closed with Cancel chosen");

        ui.shortcut("w");
        ui.wait_until("the question", |ui| ui.find("prompt-card").is_some());
        ui.keys("tab");
        ui.keys("shift-tab");
        ui.keys("enter");
        ui.wait_until("the tab to close", |ui| ui.tabs() == 0);
    }
);

scenario!(
    /// A long question and a long answer stay inside the card: the title
    /// wraps, and the buttons go to a row of their own.
    a_long_question_stays_in_its_card,
    |ui| {
        ui.cx.update(|cx| cx.set_prompt_builder(crate::prompt::render));
        ui.open();
        ui.ws(|_, window, cx| {
            let answer = window.prompt(
                gpui::PromptLevel::Warning,
                "This vault synced with another Google account here",
                Some("Your devices sync through one Google account's Drive."),
                &["Cancel", "Use someone.with.a.rather.long.address@example.com"],
                cx,
            );
            // Kept: dropped, the question would go.
            std::mem::forget(answer);
        });
        ui.wait_until("the question", |ui| ui.find("prompt-card").is_some());
        let card = ui.bounds("prompt-card");
        for part in ["prompt-title", "prompt-buttons"] {
            let b = ui.bounds(part);
            assert!(
                b.right() <= card.right() && b.bottom() <= card.bottom(),
                "{part} {b:?} goes past the card {card:?}"
            );
        }
    }
);

scenario!(
    /// While the app's own question is up, nothing under it takes a click or
    /// a key: clicked, the terminal does not get what is typed after, and the
    /// question keeps Escape.
    nothing_under_a_question_takes_a_click,
    |ui| {
        ui.cx.update(|cx| cx.set_prompt_builder(crate::prompt::render));
        ui.connect("local:");
        ui.wait_until("the shell to start", |ui| ui.status() == Status::Connected);
        ui.shortcut("w");
        ui.wait_until("the question", |ui| ui.find("prompt-card").is_some());
        // The terminal's corner, beside the question's card.
        ui.click_cell(0, 0, gpui::Modifiers::none());
        ui.type_text("zz-under-the-question");
        ui.settle(std::time::Duration::from_millis(300));
        assert!(
            !ui.screen().contains("zz-under-the-question"),
            "the terminal took keys under the question"
        );
        // The pane given the focus meanwhile, as when another closes.
        ui.ws(|ws, window, cx| ws.activate(0, window, cx));
        ui.type_text("zz-focused-meanwhile");
        ui.settle(std::time::Duration::from_millis(300));
        assert!(
            !ui.screen().contains("zz-focused-meanwhile"),
            "the terminal took keys once focused under the question"
        );
        ui.keys("escape");
        ui.wait_until("it answered", |ui| ui.find("prompt-card").is_none());
        assert_eq!(ui.tabs(), 1);
    }
);

scenario!(
    /// Closing a pane whose session is open asks first; Cancel keeps it,
    /// Close ends it.
    closing_an_open_session_asks_first,
    |ui| {
        signed_in(ui);
        let close = if cfg!(target_os = "macos") { "cmd-w" } else { "ctrl-shift-w" };
        ui.keys(close);
        ui.answer_prompt("Cancel");
        assert_eq!(ui.tabs(), 1);
        assert_eq!(ui.status(), Status::Connected);
        ui.keys(close);
        ui.answer_prompt("Close");
        ui.wait_until("the tab to close", |ui| ui.tabs() == 0);
    }
);

scenario!(
    /// A session that already ended closes without a question.
    closing_an_ended_session_does_not_ask,
    |ui| {
        signed_in(ui);
        ui.line("exit");
        ui.wait_until("the session to close", |ui| ui.status() == Status::Closed);
        let close = if cfg!(target_os = "macos") { "cmd-w" } else { "ctrl-shift-w" };
        ui.keys(close);
        ui.wait_until("the tab to close", |ui| ui.tabs() == 0);
        assert!(!ui.cx.has_pending_prompt());
    }
);

scenario!(
    /// Typing to every pane (broadcast): one line reaches both sessions.
    broadcast_typing_reaches_every_pane,
    |ui| {
        let server = signed_in(ui);
        ui.shortcut("d");
        ui.wait_until("two panes", |ui| ui.panes() == 2);
        ui.login();
        ui.keys(if cfg!(target_os = "macos") { "cmd-shift-i" } else { "ctrl-shift-i" });
        ui.line("uptime everywhere");
        ui.wait_until("both sessions to get it", |_| {
            server.seen(|s| s.lines.iter().filter(|l| *l == "uptime everywhere").count()) == 2
        });
    }
);

scenario!(
    /// Broadcast with one pane only says how to get a second one.
    broadcast_needs_two_panes,
    |ui| {
        let server = signed_in(ui);
        ui.keys(if cfg!(target_os = "macos") { "cmd-shift-i" } else { "ctrl-shift-i" });
        ui.wait_for_notice("Split");
        ui.line("just here");
        ui.wait_for("you said: just here");
        assert_eq!(server.seen(|s| s.lines.clone()), ["just here"]);
    }
);

scenario!(
    /// One tab's server dying leaves the other tab working.
    one_tab_dies_the_other_lives,
    |ui| {
        let a = signed_in(ui);
        let b = ui.server(Policy::password());
        ui.trust(&b);
        ui.palette(&b.spec());
        ui.wait_until("a second tab", |ui| ui.tabs() == 2);
        ui.login();
        a.kill();
        ui.settle(std::time::Duration::from_millis(500));
        ui.line("still fine");
        ui.wait_for("you said: still fine");
        ui.keys("ctrl-tab");
        ui.wait_until("the first tab lost", |ui| {
            ui.ws(|ws, _, _| ws.active_index()) == 0 && ui.status() != Status::Connected
        });
    }
);

/// The host `web` in hosts.toml, connected and signed in to.
fn web(ui: &mut Ui) -> crate::ui_tests::Server {
    let server = ui.server(Policy::password());
    ui.trust(&server);
    ui.config_file(
        "hosts.toml",
        &format!(
            "[[host]]\nname = \"web\"\naddress = \"127.0.0.1\"\nport = {}\nuser = \"{}\"\n",
            server.port,
            crate::ui_tests::USER
        ),
    );
    ui.connect("web");
    ui.login();
    server
}

scenario!(
    /// Another tab to web (palette): a second tab, a second connection.
    another_tab_to_the_same_host,
    |ui| {
        let server = web(ui);
        ui.palette("Another tab");
        ui.wait_until("a second tab", |ui| ui.tabs() == 2);
        ui.login();
        assert_eq!(server.seen(|s| s.connections), 2);
        assert_eq!(ui.view(|v, _| v.session().title.clone()), "web");
    }
);

scenario!(
    /// Split down (palette): a second pane below the first, connected on its
    /// own.
    split_down_opens_a_pane_below,
    |ui| {
        let server = web(ui);
        ui.draw();
        let above = ui.view(|v, _| v.bounds());
        ui.palette("Split down");
        ui.wait_until("a second pane", |ui| ui.panes() == 2);
        ui.login();
        ui.draw();
        let below = ui.view(|v, _| v.bounds());
        assert_eq!(ui.tabs(), 1);
        assert_eq!(below.origin.x, above.origin.x, "{above:?} {below:?}");
        assert!(below.origin.y > above.origin.y, "{above:?} {below:?}");
        assert_eq!(server.seen(|s| s.connections), 2);
    }
);

scenario!(
    /// Closing the window while a session is open asks first; Cancel keeps
    /// it open, connected.
    closing_the_window_with_a_session_open_asks,
    |ui| {
        let _server = web(ui);
        ui.ws(|ws, window, cx| ws.guard_close(window, cx));
        let mut vcx = gpui::VisualTestContext::from_window(ui.window().into(), &ui.cx);
        vcx.simulate_close();
        ui.wait_until("the question", |ui| ui.cx.has_pending_prompt());
        let (message, _) = ui.cx.pending_prompt().expect("a prompt");
        assert_eq!(message, "Quit shellwing?");
        ui.answer_prompt("Cancel");
        assert_eq!(ui.tabs(), 1);
        assert_eq!(ui.status(), Status::Connected);
    }
);

scenario!(
    /// The tab overview (All 2 tabs, by host…): typing a host's name and
    /// Enter goes to its tab.
    tab_overview_goes_to_a_tab,
    |ui| {
        let web_server = web(ui);
        let db_server = ui.server(Policy::password());
        ui.trust(&db_server);
        ui.palette(&db_server.spec());
        ui.wait_until("a second tab", |ui| ui.tabs() == 2);
        ui.login();
        assert_eq!(ui.ws(|ws, _, _| ws.active_index()), 1);
        ui.palette("All 2 tabs");
        ui.wait_until("the overview", |ui| ui.ws(|ws, _, _| ws.overview_open()));
        // Each host's tile heads its tabs, their dots under its middle.
        let tile = ui.bounds("overview-tile:web");
        assert_eq!(tile.size.width, gpui::px(22.));
        let dot = ui.bounds("overview-dot:0");
        let middle = |b: gpui::Bounds<gpui::Pixels>| f32::from(b.origin.x + b.size.width / 2.);
        assert!((middle(dot) - middle(tile)).abs() <= 0.5, "{dot:?} under {tile:?}");
        ui.type_text("web");
        ui.keys("enter");
        ui.wait_until("the overview to close", |ui| !ui.ws(|ws, _, _| ws.overview_open()));
        assert_eq!(ui.ws(|ws, _, _| ws.active_index()), 0);
        assert_eq!(ui.view(|v, _| v.session().title.clone()), "web");
        drop(web_server);
    }
);

scenario!(
    /// Tabs open when the app last closed are opened again at start, the
    /// active one active, each connecting.
    tabs_reopened_at_start,
    |ui| {
        let (a, b) = (ui.server(Policy::password()), ui.server(Policy::password()));
        ui.trust(&a);
        ui.trust(&b);
        let state = ui.config_dir().join("state");
        std::fs::create_dir_all(&state).expect("state dir");
        let leaf = |spec: String| format!("{{\"root\":{{\"kind\":\"leaf\",\"spec\":\"{spec}\"}},\"focused\":0}}");
        std::fs::write(
            state.join("session.json"),
            format!(
                "{{\"tabs\":[{},{}],\"active\":1}}",
                leaf(a.spec()),
                leaf(b.spec())
            ),
        )
        .expect("session.json");
        ui.open();
        ui.wait_until("two tabs", |ui| ui.tabs() == 2);
        assert_eq!(ui.ws(|ws, _, _| ws.active_index()), 1);
        assert_eq!(ui.view(|v, _| v.session().spec.clone()), b.spec());
        ui.login();
        ui.wait_until("both servers reached", |_| {
            a.seen(|s| s.connections) >= 1 && b.seen(|s| s.connections) >= 1
        });
    }
);

/// Opens `n` more tabs (Run on hosts ones, which connect to nothing).
fn open_tabs(ui: &mut Ui, n: usize) {
    for _ in 0..n {
        ui.ws(|ws, window, cx| ws.open_run(vec![], window, cx));
    }
    ui.draw();
    // The tabs' room is measured as they are drawn: drawn again with it.
    ui.draw();
}

scenario!(
    /// Many tabs share the title bar's room: each grows narrower, then is
    /// its tile alone (the active one keeping its ✕), then they scroll, the
    /// active one in view. The + stays in view throughout.
    tabs_share_the_room,
    |ui| {
        ui.open();
        ui.resize(1100., 700.);
        open_tabs(ui, 2);
        let roomy = ui.bounds("tab:0").size.width;
        assert!(ui.find("tab-title:0").is_some(), "named");

        open_tabs(ui, 6);
        let shared = ui.bounds("tab:0").size.width;
        assert!(shared < roomy, "narrower: {roomy:?} then {shared:?}");
        assert!(ui.find("tab-title:0").is_some(), "still named");
        let plus = ui.bounds("new-tab");
        assert!(ui.bounds("tab:7").right() <= plus.left(), "all in view, the + after them");

        open_tabs(ui, 14);
        assert!(ui.find("tab-title:0").is_none(), "its tile alone");
        assert_eq!(f32::from(ui.bounds("tab:0").size.width), 34.);
        assert!(ui.find("tab-title:21").is_none());
        assert!(ui.find("close-tab:21").is_some(), "the active one keeps its ✕");
        let plus = ui.bounds("new-tab");
        assert!(ui.bounds("tab:21").right() <= plus.left());

        open_tabs(ui, 30);
        let strip = ui.bounds("tab-strip");
        let active = ui.bounds("tab:51");
        assert!(
            strip.left() <= active.left() && active.right() <= strip.right() + gpui::px(0.5),
            "scrolled to the active one: {active:?} in {strip:?}"
        );
        assert!(ui.bounds("tab:0").right() < strip.left(), "the first ones scrolled away");
        let window = ui.ws(|_, window, _| window.viewport_size());
        assert!(ui.bounds("new-tab").right() <= window.width, "the + in view");
    }
);

scenario!(
    /// Tabs closed with the mouse keep the others' width until the pointer
    /// leaves them, so the next ✕ comes under it; then they widen.
    closing_tabs_keeps_their_width,
    |ui| {
        ui.open();
        ui.resize(1100., 700.);
        open_tabs(ui, 9);
        let before = ui.bounds("tab:0").size.width;
        ui.click("close-tab:8");
        ui.draw();
        assert_eq!(ui.tabs(), 8);
        assert_eq!(ui.bounds("tab:0").size.width, before, "kept while the pointer is there");
        ui.hover("run-view");
        ui.draw();
        assert!(ui.bounds("tab:0").size.width > before, "wider once it leaves");
    }
);
