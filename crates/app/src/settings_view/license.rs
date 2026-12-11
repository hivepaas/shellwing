//! The License page, before About (docs/design/license.md): the plan this
//! device's key gives, who it is issued to and until when, and Refresh,
//! Remove and Manage subscription; without a key, the plans and their prices,
//! Buy, and a field to paste a key into. The key is this device's own: it
//! never syncs, and each device takes it once.

use chrono::Utc;
use gpui::{
    Context, FontWeight, InteractiveElement, ParentElement, StatefulInteractiveElement, Styled,
    div, prelude::*, px, rgb,
};
use shellwing_core::license::{self, License, Plan, gives};
use shellwing_i18n::tr;

use super::{SettingValue, SettingsView, heading, label, page, small_button, toggle};
use crate::colors::colors;
use crate::look::ui;

impl SettingsView {
    pub(super) fn license_page(&self, cx: &mut Context<Self>) -> gpui::Div {
        let s = &self.snap.license;
        let held = s.license.clone();
        // The App Store's build sells Plus there (store.rs), and still takes
        // a key.
        let store = crate::store::there().then(|| crate::store::read(cx));
        let subscribed = store.as_ref().and_then(|s| s.held);
        page(&tr!("License"))
            .child(self.license_plan(cx))
            .when_some(subscribed, |d, h| d.child(self.store_held(h, cx)))
            .when_some(held, |d, l| d.child(self.license_held(&l, cx)))
            .when(s.license.is_none() && subscribed.is_none(), |d| {
                d.child(match &store {
                    Some(store) => self.store_plans(store, cx),
                    None => self.license_plans(cx),
                })
                .child(self.license_enter(cx))
            })
    }

    /// The App Store's subscription held: its plan, when it renews or ends,
    /// and the App Store's page to manage it.
    fn store_held(&self, h: crate::store::Held, cx: &mut Context<Self>) -> gpui::Div {
        use crate::store::Plan as StorePlan;
        let period = match h.plan {
            StorePlan::Monthly => tr!("Plus, monthly, from the App Store"),
            StorePlan::Yearly => tr!("Plus, yearly, from the App Store"),
        };
        let until = h.until.map(day_of);
        let valid = match (until, h.renews) {
            (Some(day), true) => tr!("Renews {day}", day = day),
            (Some(day), false) => tr!("Ends {day}", day = day),
            (None, _) => tr!("Current"),
        };
        div()
            .debug_selector(|| "store-held".into())
            .flex()
            .flex_col()
            .gap(px(10.))
            .child(heading(&tr!("Your subscription")))
            .child(label(&period))
            .child(div().debug_selector(|| "store-valid".into()).child(valid))
            .child(
                div().flex().child(
                    small_button("store-manage", &tr!("Manage Subscription"))
                        .on_click(cx.listener(|_, _, _, cx| cx.open_url(crate::store::MANAGE))),
                ),
            )
            .child(self.store_other_devices(cx))
    }

    /// Use Plus on your other devices: the subscription linked to a portal
    /// account, whose key works on Windows, Linux, Android and the build from
    /// shellwing.app.
    fn store_other_devices(&self, cx: &mut Context<Self>) -> gpui::Div {
        let store = crate::store::read(cx);
        div()
            .flex()
            .flex_col()
            .gap(px(6.))
            .pt(px(6.))
            .child(heading(&tr!("Your other devices")))
            .child(label(&tr!(
                "Link the subscription to an account on the portal, in your browser: its key then works in shellwing on your other devices, and renews with the subscription. Only the App Store's record of the subscription is sent."
            )))
            .child(
                div().flex().child(
                    small_button("store-other-devices", &tr!("Use Plus on your other devices"))
                        .when(store.linking, |d| d.opacity(0.5))
                        .on_click(cx.listener(|_, _, _, cx| crate::store::link_other_devices(cx))),
                ),
            )
            .when_some(store.link_failed, |d, why| {
                d.child(
                    div()
                        .debug_selector(|| "store-link-failed".into())
                        .text_size(ui(12.))
                        .text_color(rgb(colors().warn_text))
                        .child(tr!("Not linked: {why}", why = why)),
                )
            })
    }

    /// The plans with the App Store's prices, Subscribe and Restore
    /// Purchases: the App Store's build, where nothing is held.
    fn store_plans(&self, store: &crate::store::Store, cx: &mut Context<Self>) -> gpui::Div {
        use crate::store::{Plan as StorePlan, Said};
        let row = |name: &str, price: String, what: String, soon: bool| {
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
        let plus_price = match (&store.yearly, &store.monthly, store.sold) {
            (Some(y), Some(m), _) => tr!(
                "{yearly} a year, or {monthly} a month",
                yearly = y.clone(),
                monthly = m.clone()
            ),
            (_, _, Some(false)) => tr!("Not sold in your country's App Store"),
            _ => "…".to_string(),
        };
        let busy = store.busy;
        let subscribe = |plan: StorePlan, cx: &mut Context<Self>| {
            let (id, title) = match plan {
                StorePlan::Yearly => ("store-buy-yearly", tr!("Subscribe for a year")),
                StorePlan::Monthly => ("store-buy-monthly", tr!("Subscribe for a month")),
            };
            let there = store.price(plan).is_some();
            small_button(id, &title)
                .when(busy || !there, |d| d.opacity(0.5))
                .when(there, |d| {
                    d.on_click(cx.listener(move |_, _, _, cx| crate::store::buy(plan, cx)))
                })
        };
        let said = store.said.clone().map(|s| match s {
            Said::Pending => tr!("Waiting for approval: Plus is yours once it is given."),
            Said::NothingToRestore => {
                tr!("The App Store found no subscription of yours to restore.")
            }
            Said::Failed(why) => tr!("The App Store said: {why}", why = why),
        });
        div()
            .debug_selector(|| "store-plans".into())
            .flex()
            .flex_col()
            .gap(px(4.))
            .child(heading(&tr!("Plans")))
            .child(row("Free", String::new(), gives(Plan::Free), false))
            .child(row("Plus", plus_price, gives(Plan::Plus), false))
            .child(row("Pro", tr!("Coming soon"), gives(Plan::Pro), true))
            .child(row("Business", tr!("Coming soon"), gives(Plan::Business), true))
            .child(
                div()
                    .pt(px(8.))
                    .flex()
                    .flex_wrap()
                    .items_center()
                    .gap(px(10.))
                    .child(subscribe(StorePlan::Yearly, cx))
                    .child(subscribe(StorePlan::Monthly, cx))
                    .child(
                        small_button("store-restore", &tr!("Restore Purchases"))
                            .when(busy, |d| d.opacity(0.5))
                            .on_click(cx.listener(|_, _, _, cx| crate::store::restore(cx))),
                    ),
            )
            .child(label(&tr!(
                "Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your iPhone counts here too."
            )))
            .when_some(said, |d, said| {
                d.child(
                    div()
                        .debug_selector(|| "store-said".into())
                        .text_size(ui(12.))
                        .text_color(rgb(colors().warn_text))
                        .child(said),
                )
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
            .child(row(tr!("Valid"), l.standing_said(Utc::now()), "license-standing"))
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
                    // The portal's page sells and manages; not from the App
                    // Store's build (App Review Guideline 3.1.1).
                    .when(!crate::store::there(), |d| {
                        d.child(
                            small_button("license-manage", &tr!("Manage subscription"))
                                .on_click(cx.listener(|_, _, _, cx| {
                                    cx.open_url(&license::subscriptions_page())
                                })),
                        )
                    })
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

/// A day, as this device's clock writes it, from seconds since 1970.
fn day_of(secs: i64) -> String {
    chrono::DateTime::from_timestamp(secs, 0)
        .map(|t| {
            t.with_timezone(&chrono::Local)
                .format("%Y-%m-%d")
                .to_string()
        })
        .unwrap_or_default()
}
