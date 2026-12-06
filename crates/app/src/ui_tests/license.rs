//! Settings › License: Free shows the plans and a field for a key; a key
//! pasted is taken, kept in the vault as this device's own, and shown; one
//! that is not shellwing's is refused; Remove forgets it; Refresh takes a
//! newer key of the same license from the portal, and nothing else.
//!
//! The keys are the portal's, signed by its own signer with its development
//! keys, which a debug build trusts (crates/core/testdata/license). No
//! scenario reaches the portal: the child's `SHELLWING_PORTAL` is a closed
//! port, and a refresh asks a server of the test's.

use gpui::ClipboardItem;
use shellwing_core::license::Plan;

use super::server::http_file;
use super::{Ui, scenario};
use crate::workspace::LICENSE_KEY;

const PLUS: &str = include_str!("../../../core/testdata/license/plus-2099.key");
const RENEWED: &str = include_str!("../../../core/testdata/license/plus-2099-renewed.key");
const TRIAL: &str = include_str!("../../../core/testdata/license/trial.key");
const TRIAL_ENDED: &str = include_str!("../../../core/testdata/license/trial-ended.key");
const OTHER_PRODUCT: &str = include_str!("../../../core/testdata/license/other-product.key");

/// The window open, on Settings › License.
fn license_page(ui: &mut Ui) {
    ui.open();
    ui.palette("Settings");
    ui.wait_until("Settings", |ui| ui.settings_page().is_some());
    ui.click("settings-page:License");
    ui.wait_until("the License page", |ui| ui.find("license-plan").is_some());
}

/// Pastes `text` in the key's field, over what it holds, and clicks
/// Activate.
fn paste(ui: &mut Ui, text: &str) {
    ui.click("license-input");
    ui.keys("secondary-a");
    ui.cx
        .write_to_clipboard(ClipboardItem::new_string(text.to_string()));
    ui.keys("secondary-v");
    ui.click("license-activate");
}

/// Waits for the vault to be read for the key: the plan is the key's from
/// then on, Free without one.
pub(super) fn plan_read(ui: &mut Ui) {
    ui.wait_until("the plan read", |ui| ui.ws(|ws, _, _| ws.license_loaded()));
}

/// Plus on this device, from a key of the portal's development pair that
/// lasts to 2099.
pub(super) fn plus(ui: &mut Ui) {
    plan_read(ui);
    ui.ws(|ws, _, cx| ws.activate_license(PLUS, cx))
        .expect("the key taken");
    assert_eq!(plan(ui), Plan::Plus);
}

fn plan(ui: &mut Ui) -> Plan {
    ui.ws(|ws, _, _| ws.plan_for_test())
}

/// The key the vault keeps as this device's.
fn kept(ui: &mut Ui) -> Option<String> {
    let vault = ui.vault().expect("the vault is open");
    vault
        .device_secret(LICENSE_KEY)
        .expect("the vault reads")
        .map(|s| s.to_string())
}

fn whole(text: &str) -> String {
    text.split_whitespace().collect()
}

scenario!(
    /// Free shows the plans and Buy; a key of another product is refused;
    /// a shellwing key is taken, kept as this device's, and shown; Remove
    /// forgets it.
    a_key_is_taken_kept_and_removed,
    |ui| {
        license_page(ui);
        assert_eq!(plan(ui), Plan::Free);
        assert!(ui.find("license-plans").is_some(), "no plans on Free");
        assert!(ui.find("license-buy").is_some(), "no Buy on Free");
        assert!(ui.find("license-holder").is_none());

        paste(ui, OTHER_PRODUCT);
        ui.wait_until("the key refused", |ui| ui.find("license-refused").is_some());
        assert_eq!(plan(ui), Plan::Free);
        assert_eq!(kept(ui), None);

        paste(ui, PLUS);
        ui.wait_until("Plus", |ui| plan(ui) == Plan::Plus);
        ui.draw();
        assert!(ui.find("license-holder").is_some(), "who it is issued to");
        assert!(ui.find("license-standing").is_some(), "until when");
        assert!(ui.find("license-refused").is_none());
        assert!(ui.find("license-plans").is_none(), "the plans, with a key");
        assert_eq!(kept(ui), Some(whole(PLUS)), "kept in the vault");

        ui.click("license-remove");
        ui.wait_until("Free again", |ui| plan(ui) == Plan::Free);
        assert_eq!(kept(ui), None, "forgotten");
        ui.draw();
        assert!(ui.find("license-plans").is_some());
    }
);

scenario!(
    /// An ended trial reads, and gives Free: its holder is shown, with the
    /// day it ended.
    an_ended_trial_is_free,
    |ui| {
        license_page(ui);
        paste(ui, TRIAL_ENDED);
        ui.wait_until("the key taken", |ui| kept(ui).is_some());
        assert_eq!(plan(ui), Plan::Free, "a trial that ended gives nothing");
        ui.draw();
        assert!(ui.find("license-standing").is_some());
    }
);

scenario!(
    /// Refresh asks the portal with the key, and takes the newer key of the
    /// same license it answers with; a key of another license is not taken.
    refresh_takes_a_newer_key_of_the_same_license,
    |ui| {
        license_page(ui);
        paste(ui, PLUS);
        ui.wait_until("Plus", |ui| plan(ui) == Plan::Plus);

        // Another license's key, answered as newer: not taken.
        let other = serde_json::json!({ "data": { "result": "newer", "key": TRIAL } });
        let port = http_file(&ui.rt, Some(other.to_string().into_bytes()));
        ui.ws(|ws, _, _| ws.set_portal_for_test(&format!("http://127.0.0.1:{port}")));
        ui.click("license-refresh");
        ui.wait_until("the answer", |ui| !ui.ws(|ws, _, _| ws.license_refreshing()));
        assert_eq!(kept(ui), Some(whole(PLUS)));

        let newer = serde_json::json!({ "data": { "result": "newer", "key": RENEWED } });
        let port = http_file(&ui.rt, Some(newer.to_string().into_bytes()));
        ui.ws(|ws, _, _| ws.set_portal_for_test(&format!("http://127.0.0.1:{port}")));
        ui.click("license-refresh");
        ui.wait_until("the newer key", |ui| kept(ui) == Some(whole(RENEWED)));
        assert_eq!(plan(ui), Plan::Plus);
        assert!(ui.find("license-problem").is_none());
    }
);
