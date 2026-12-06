//! What Free stops, where it is met (docs/design/license.md): signing in to
//! Google Drive, OneDrive, iCloud or Dropbox, a device syncing through one
//! after its key ended, a third host given to AI, and session logs. Plus,
//! from a key pasted, lets each go on. Nothing reaches a service or the
//! portal: a sync held reaches nothing, and the key is the portal's
//! development one (crates/core/testdata/license).

use super::license::{plan_read, plus};
use super::{Policy, Ui, scenario};
use crate::settings_view::Page;

/// The chips of Settings › Sync's places, by their index: each one there.
fn sync_kinds(ui: &mut Ui) -> Vec<usize> {
    (0..12)
        .filter(|n| ui.find(&format!("sync-kind:{n}")).is_some())
        .collect()
}

scenario!(
    /// On Free, the services' chips say Plus, and picked, offer Buy Plus and
    /// Enter a key in place of signing in; a place of one's own does not.
    /// With Plus, signing in is there.
    services_need_plus_to_sign_in,
    |ui| {
        ui.open();
        plan_read(ui);
        ui.ws(|ws, window, cx| ws.open_settings(Page::Sync, window, cx));
        let kinds = sync_kinds(ui);
        let mut services = vec![];
        for &n in &kinds {
            ui.click(&format!("sync-kind:{n}"));
            ui.draw();
            let marked = ui.find(&format!("sync-kind-mark:{n}")).is_some();
            let upsell = ui.find("sync-needs-plus").is_some();
            assert_eq!(marked, upsell, "chip {n}: marked Plus, and offers it");
            if marked {
                assert!(ui.find("sync-connect").is_none(), "chip {n}: no sign-in on Free");
                assert!(ui.find("sync-buy").is_some() && ui.find("sync-enter-key").is_some());
                services.push(n);
            }
        }
        // OneDrive and Dropbox are offered everywhere; a folder is free.
        assert!(services.len() >= 2, "{services:?} of {kinds:?}");
        assert!(services.len() < kinds.len(), "a place of one's own is free");

        // Enter a key: the License page.
        let first = services[0];
        ui.click(&format!("sync-kind:{first}"));
        ui.click("sync-enter-key");
        ui.wait_until("the License page", |ui| ui.find("license-plan").is_some());

        plus(ui);
        ui.click("settings-page:Sync");
        for &n in &services {
            ui.click(&format!("sync-kind:{n}"));
            ui.draw();
            assert!(ui.find(&format!("sync-kind-mark:{n}")).is_none(), "chip {n} on Plus");
            assert!(ui.find("sync-needs-plus").is_none());
            assert!(ui.find("sync-connect").is_some(), "chip {n}: sign in on Plus");
        }
    }
);

scenario!(
    /// A device syncing through Dropbox with no key: nothing syncs, and
    /// nothing reaches Dropbox; Settings › Sync says why, with Renew (the
    /// License page) and Stop syncing, and the place is kept.
    a_service_without_plus_is_held,
    |ui| {
        ui.config_file(
            "config.toml",
            "[sync.dropbox]\naccount = \"me@example.com\"\naccount_id = \"dbid:me\"\n",
        );
        ui.open();
        plan_read(ui);
        let (held, tried) = ui.ws(|ws, _, _| ws.sync_held_for_tests());
        assert!(held, "held");
        assert!(!tried, "a round ran, or reached Dropbox");
        ui.ws(|ws, window, cx| ws.open_settings(Page::Sync, window, cx));
        ui.draw();
        assert!(ui.find("sync-renew").is_some(), "Renew");
        assert!(ui.find("sync-stop").is_some(), "Stop syncing");
        assert!(ui.find("sync-now").is_none(), "no Sync now");
        ui.click("sync-renew");
        ui.wait_until("the License page", |ui| ui.find("license-plan").is_some());
        let settings = ui.config_dir().join("config.toml");
        let kept = std::fs::read_to_string(settings).expect("config.toml");
        assert!(kept.contains("dbid:me"), "the place kept:\n{kept}");
    }
);

/// `name`, a host of hosts.toml: giving it connects nowhere.
fn host(name: &str) -> String {
    format!("[[host]]\nname = \"{name}\"\naddress = \"127.0.0.1\"\nport = 1\nuser = \"me\"\n")
}

/// Gives `hosts` to Claude Code, from the form.
fn give(ui: &mut Ui, hosts: &[&str]) {
    ui.click("ai-give");
    for h in hosts {
        ui.click(&format!("ai-pick:{h}"));
    }
    ui.click("ai-give-to:Claude Code");
    ui.click("ai-give-ok");
    ui.draw();
}

fn given(ui: &mut Ui, host: &str) -> bool {
    ui.find(&format!("ai-grant:{host}")).is_some()
}

scenario!(
    /// On Free, two hosts are given to AI and a third is not: the form says
    /// 2 of 2 and gives none over it; giving a host given already is fine.
    /// With Plus, the third is given.
    a_third_host_for_ai_needs_plus,
    |ui| {
        ui.config_file(
            "hosts.toml",
            &format!("{}{}{}", host("web"), host("db"), host("cache")),
        );
        ui.open();
        plan_read(ui);
        ui.ws(|ws, window, cx| ws.open_settings(Page::Ai, window, cx));
        ui.click("ai-add-client");
        ui.click("ai-kind:claude-code");
        give(ui, &["web", "db"]);
        assert!(given(ui, "web") && given(ui, "db"));
        assert!(ui.find("ai-hosts-count").is_some(), "n of 2 on Free");

        ui.click("ai-give");
        ui.click("ai-pick:cache");
        ui.click("ai-give-to:Claude Code");
        ui.draw();
        assert!(ui.find("ai-give-over").is_some(), "2 of 2 hosts on Free");
        ui.click("ai-give-ok");
        ui.draw();
        assert!(!given(ui, "cache"), "a third host given on Free");
        // web again, in its place: no host more.
        ui.click("ai-pick:cache");
        ui.click("ai-pick:web");
        ui.draw();
        assert!(ui.find("ai-give-over").is_none(), "giving web again is no more");
        ui.click("ai-give-cancel");

        plus(ui);
        ui.click("settings-page:Ai");
        give(ui, &["cache"]);
        assert!(given(ui, "cache"), "Plus gives AI as many as you like");
        assert!(ui.find("ai-hosts-count").is_none());
    }
);

scenario!(
    /// On Free, `[log] always` logs nothing, the pane's Start Logging opens
    /// Settings › License and logs nothing, and Settings › Terminal says
    /// why. With Plus, Start Logging logs.
    session_logs_need_plus,
    |ui| {
        let folder = ui.dir.join("session-logs");
        ui.config_file(
            "config.toml",
            &format!(
                "[log]\nalways = true\nfolder = '{}'\ntimestamps = false\n",
                folder.display()
            ),
        );
        let server = ui.server(Policy::password());
        ui.trust(&server);
        ui.open();
        plan_read(ui);
        ui.palette_new_tab(&server.spec());
        ui.login();
        ui.line("free and unlogged");
        ui.wait_for("you said: free and unlogged");
        let logs = || {
            std::fs::read_dir(&folder).map_or(0, |d| {
                d.flatten()
                    .filter(|e| e.path().extension().is_some_and(|x| x == "log"))
                    .count()
            })
        };
        assert_eq!(logs(), 0, "[log] always logged on Free");

        ui.right_click("terminal");
        ui.click("menu-log");
        ui.wait_until("the License page", |ui| {
            ui.settings_page() == Some(Page::License)
        });
        ui.wait_for_notice("Session logs need Plus");
        assert_eq!(logs(), 0, "Start Logging logged on Free");
        ui.click("settings-page:Terminal");
        ui.draw();
        assert!(ui.find("log-needs-plus").is_some(), "Settings › Terminal says why");

        plus(ui);
        ui.draw();
        assert!(ui.find("log-needs-plus").is_none());
        ui.click("settings-close");
        ui.right_click("terminal");
        ui.click("menu-log");
        ui.wait_for_notice("Logging to");
        assert_eq!(logs(), 1, "Start Logging on Plus");
    }
);
