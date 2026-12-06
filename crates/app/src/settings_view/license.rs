//! The License page, before About (docs/design/license.md): the plan this
//! device's key gives, who it is issued to and until when, and Refresh,
//! Remove and Manage subscription; without a key, the plans and their prices,
//! Buy, and a field to paste a key into. The key is this device's own: it
//! never syncs, and each device takes it once.

use chrono::{DateTime, Local, Utc};
use gpui::{
    Context, FontWeight, InteractiveElement, ParentElement, StatefulInteractiveElement, Styled,
    div, prelude::*, px, rgb,
};
use shellwing_core::license::{self, License, Plan, Standing};
use shellwing_i18n::tr;

use super::{SettingValue, SettingsView, heading, label, page, small_button, toggle};
use crate::colors::colors;
use crate::look::ui;

/// A day as this computer's clock writes it.
fn day(t: DateTime<Utc>) -> String {
    t.with_timezone(&Local).format("%Y-%m-%d").to_string()
}

/// What a plan gives, in a line.
fn gives(plan: Plan) -> String {
    match plan {
        Plan::Free => tr!(
            "Sync through a folder, WebDAV, S3, Git or a shellwing server; up to {count} hosts given to AI.",
            count = license::FREE_AI_HOSTS.to_string()
        ),
        Plan::Plus => tr!(
            "Sync through Google Drive, OneDrive, iCloud and Dropbox too, and AI and session logs without limits."
        ),
        Plan::Pro => tr!("Plus, with shellwing cloud."),
        Plan::Business => tr!("Pro for an organization, by the person."),
    }
}

/// Where the key stands: until when, or since when it ended.
fn standing(l: &License) -> String {
    let now = Utc::now();
    match l.standing(now) {
        Standing::Current if l.trial => tr!("Trial, until {day}", day = day(l.expires)),
        Standing::Current => tr!("Until {day}", day = day(l.expires)),
        Standing::InGrace(_) => tr!(
            "Ended {day}: it keeps working until {until}.",
            day = day(l.expires),
            until = day(l.expires + chrono::Duration::days(l.grace_days))
        ),
        Standing::Over => tr!(
            "Ended {day}: Free since {since}.",
            day = day(l.expires),
            since = day(l.expires + chrono::Duration::days(l.grace_days))
        ),
    }
}

impl SettingsView {
    pub(super) fn license_page(&self, cx: &mut Context<Self>) -> gpui::Div {
        let s = &self.snap.license;
        let held = s.license.clone();
        page(&tr!("License"))
            .child(self.license_plan(cx))
            .when_some(held, |d, l| d.child(self.license_held(&l, cx)))
            .when(s.license.is_none(), |d| {
                d.child(self.license_plans(cx))
                    .child(self.license_enter(cx))
            })
    }

    /// The plan this device's key gives now.
    fn license_plan(&self, _cx: &mut Context<Self>) -> gpui::Div {
        let s = &self.snap.license;
        let trial = s
            .license
            .as_ref()
            .is_some_and(|l| l.trial && s.plan != Plan::Free);
        let name = if trial {
            tr!("shellwing {plan}, a trial", plan = s.plan.name())
        } else {
            tr!("shellwing {plan}", plan = s.plan.name())
        };
        div()
            .debug_selector(|| "license-plan".into())
            .flex()
            .flex_col()
            .gap(px(4.))
            .p(px(14.))
            .rounded(px(8.))
            .border_1()
            .border_color(rgb(colors().line))
            .bg(rgb(colors().field))
            .child(
                div()
                    .text_size(ui(16.))
                    .font_weight(FontWeight::SEMIBOLD)
                    .child(name),
            )
            .child(label(&gives(s.plan)))
    }

    /// The key held: who it is issued to, until when, and what can be done.
    fn license_held(&self, l: &License, cx: &mut Context<Self>) -> gpui::Div {
        let s = &self.snap.license;
        let refresh = s.refresh;
        let row = |title: String, value: String, selector: &'static str| {
            div()
                .flex()
                .gap(px(12.))
                .child(
                    div()
                        .w(px(120.))
                        .text_color(rgb(colors().muted))
                        .child(title),
                )
                .child(div().debug_selector(move || selector.into()).child(value))
        };
        div()
            .flex()
            .flex_col()
            .gap(px(10.))
            .child(heading(&tr!("Your key")))
            .child(row(tr!("Issued to"), l.holder.clone(), "license-holder"))
            .child(row(tr!("Valid"), standing(l), "license-standing"))
            .when_some(l.seats, |d, seats| {
                d.child(row(tr!("Seats"), seats.to_string(), "license-seats"))
            })
            .child(
                div()
                    .flex()
                    .flex_wrap()
                    .gap(px(8.))
                    .child(
                        small_button("license-refresh", &tr!("Refresh"))
                            .when(s.refreshing, |d| d.opacity(0.5))
                            .on_click(cx.listener(|v, _, _, cx| {
                                let _ = v.workspace.update(cx, |ws, cx| ws.refresh_license(cx));
                            })),
                    )
                    .child(
                        small_button("license-manage", &tr!("Manage subscription"))
                            .on_click(cx.listener(|_, _, _, cx| {
                                cx.open_url(&license::subscriptions_page())
                            })),
                    )
                    .child(
                        small_button("license-remove", &tr!("Remove"))
                            .on_click(cx.listener(|v, _, _, cx| {
                                let _ = v.workspace.update(cx, |ws, cx| ws.remove_license(cx));
                            })),
                    ),
            )
            .when(s.refreshing, |d| d.child(label(&tr!("Asking for a newer key…"))))
            .when_some(s.problem.clone(), |d, why| {
                d.child(
                    div()
                        .debug_selector(|| "license-problem".into())
                        .text_size(ui(12.))
                        .text_color(rgb(colors().warn_text))
                        .child(tr!("The last refresh failed: {why}", why = why)),
                )
            })
            .child(toggle(
                "license-auto-refresh",
                refresh,
                &tr!("Ask for a newer key once a day"),
                &tr!(
                    "It sends the key alone to the portal it came from, so that a renewal, a change of plan or a cancel reaches this device within a day. Off, the key lasts to its end."
                ),
                cx.listener(move |v, _, _, cx| {
                    v.change(&["license", "refresh"], Some(SettingValue::Bool(!refresh)), cx)
                }),
            ))
    }

    /// The plans and their prices, and Buy.
    fn license_plans(&self, cx: &mut Context<Self>) -> gpui::Div {
        let plan = |name: &str, price: String, what: String, soon: bool| {
            div()
                .flex()
                .flex_col()
                .gap(px(3.))
                .py(px(8.))
                .border_b_1()
                .border_color(rgb(colors().line))
                .child(
                    div()
                        .flex()
                        .gap(px(8.))
                        .items_baseline()
                        .child(
                            div()
                                .font_weight(FontWeight::SEMIBOLD)
                                .child(name.to_string()),
                        )
                        .child(
                            div()
                                .text_size(ui(12.))
                                .text_color(rgb(if soon { colors().muted } else { colors().soft }))
                                .child(price),
                        ),
                )
                .child(label(&what))
        };
        div()
            .debug_selector(|| "license-plans".into())
            .flex()
            .flex_col()
            .gap(px(4.))
            .child(heading(&tr!("Plans")))
            .child(plan("Free", String::new(), gives(Plan::Free), false))
            .child(plan(
                "Plus",
                tr!("$1.99 a month, or $19.99 a year"),
                gives(Plan::Plus),
                false,
            ))
            .child(plan("Pro", tr!("Coming soon"), gives(Plan::Pro), true))
            .child(plan(
                "Business",
                tr!("Coming soon"),
                gives(Plan::Business),
                true,
            ))
            .child(
                div()
                    .pt(px(8.))
                    .flex()
                    .flex_wrap()
                    .items_center()
                    .gap(px(10.))
                    .child(
                        small_button("license-buy", &tr!("Buy Plus")).on_click(
                            cx.listener(|_, _, _, cx| cx.open_url(&license::pricing_page())),
                        ),
                    )
                    .child(label(&tr!(
                        "Or try it free for 14 days, once, from the same page."
                    ))),
            )
    }

    /// A field to paste a key into, and Activate.
    fn license_enter(&self, cx: &mut Context<Self>) -> gpui::Div {
        let closed = self.snap.license.vault_closed;
        div()
            .flex()
            .flex_col()
            .gap(px(8.))
            .child(heading(&tr!("Enter a key")))
            .child(label(&tr!(
                "The key was emailed to you, and is on your account's page. Paste it whole: line breaks do not matter. It stays on this device: each of yours takes it once."
            )))
            .child(
                div()
                    .flex()
                    .gap(px(8.))
                    .items_center()
                    .child(
                        div()
                            .debug_selector(|| "license-input".into())
                            .flex_1()
                            .min_w(px(200.))
                            .h(px(30.))
                            .px(px(10.))
                            .flex()
                            .items_center()
                            .rounded(px(6.))
                            .border_1()
                            .border_color(rgb(colors().field_edge))
                            .bg(rgb(colors().page))
                            .text_size(ui(13.))
                            .overflow_hidden()
                            .child(self.license_input.clone()),
                    )
                    .child(
                        small_button("license-activate", &tr!("Activate"))
                            .when(closed, |d| d.opacity(0.5))
                            .on_click(cx.listener(|v, _, _, cx| v.activate_license(cx))),
                    ),
            )
            .when(closed, |d| {
                d.child(label(&tr!("Open the vault to keep a key on this device.")))
            })
            .when_some(self.license_problem.clone(), |d, why| {
                d.child(
                    div()
                        .debug_selector(|| "license-refused".into())
                        .text_size(ui(12.))
                        .text_color(rgb(colors().warn_text))
                        .child(why),
                )
            })
    }

    /// Takes the key pasted, if it is one.
    pub(super) fn activate_license(&mut self, cx: &mut Context<Self>) {
        let text = self.license_input.read(cx).text().to_string();
        if text.trim().is_empty() {
            self.license_problem = Some(tr!("Paste your license key first."));
            return cx.notify();
        }
        let done = self
            .workspace
            .update(cx, |ws, cx| ws.activate_license(&text, cx))
            .unwrap_or_else(|_| Err(String::new()));
        match done {
            Ok(()) => {
                self.license_problem = None;
                self.license_input
                    .update(cx, |i, cx| i.set_text("", 0..0, cx));
            }
            Err(why) => self.license_problem = Some(why),
        }
        cx.notify();
    }
}
