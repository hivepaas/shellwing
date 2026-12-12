//! Plus by subscription in the Mac App Store, in its build (the `app-store`
//! feature, docs/design/app-store.md), through shellwing-store: the
//! subscription the person holds, each plan's price, subscribing and Restore
//! Purchases. It is Plus while the subscription is current, and Free once it
//! ends; a key bought elsewhere still counts (workspace/license.rs), as the
//! App Store's rules let an app take what was bought for it on other systems.
//! Taken from packwing's `store.rs`.
//!
//! In any other build the store is not there: [`there`] is false, and nothing
//! is asked.

use gpui::{App, AsyncApp, Global};
pub use shellwing_store::{Held, Plan};

/// Where the person manages or cancels their subscriptions: the App Store's
/// account page.
pub const MANAGE: &str = "https://apps.apple.com/account/subscriptions";

/// Where the person writes a review of shellwing, when they choose to
/// (Settings › About).
pub const WRITE_REVIEW: &str = shellwing_store::WRITE_REVIEW;

/// A session ended well (shellwing_core::review): the App Store's prompt to
/// rate shellwing, when the person has used it a while and was not asked in
/// this version. Only the App Store's build asks.
pub fn session_ended_well(store: Option<&shellwing_config::Store>) {
    if let Some(store) = store.filter(|_| there())
        && shellwing_core::review::ended_well(store, true)
    {
        shellwing_store::request_review();
    }
}

/// What the App Store said.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Store {
    /// The subscription the person holds, if any.
    pub held: Option<Held>,
    /// The monthly and yearly plans' prices in the person's country; none
    /// until the App Store answers, or if it has no such plan there.
    pub monthly: Option<String>,
    pub yearly: Option<String>,
    /// Whether the App Store sells Plus in the person's country: none until
    /// it answers.
    pub sold: Option<bool>,
    /// A purchase or a restore is under way.
    pub busy: bool,
    /// What the last purchase or restore came to, when the person needs to
    /// know.
    pub said: Option<Said>,
    /// The subscription is being given to the portal, for the person's other
    /// devices (link_other_devices).
    pub linking: bool,
    /// Why the last of those did not open the portal's page.
    pub link_failed: Option<String>,
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Said {
    /// Someone must approve it first (Ask to Buy).
    Pending,
    /// Restore found nothing bought.
    NothingToRestore,
    Failed(String),
}

impl Global for Store {}

/// This build sells Plus in the App Store.
pub fn there() -> bool {
    crate::app_store::BUILD
}

pub fn read(cx: &App) -> Store {
    cx.try_global::<Store>().cloned().unwrap_or_default()
}

impl Store {
    /// `plan`'s price, as the App Store said it.
    pub fn price(&self, plan: Plan) -> Option<&String> {
        match plan {
            Plan::Monthly => self.monthly.as_ref(),
            Plan::Yearly => self.yearly.as_ref(),
        }
    }
}

fn change(cx: &mut App, f: impl FnOnce(&mut Store)) {
    f(cx.default_global::<Store>());
    cx.refresh_windows();
}

fn change_async(cx: &mut AsyncApp, f: impl FnOnce(&mut Store)) {
    cx.update(|cx| change(cx, f));
}

/// How many times the prices are asked for, at most, and how long apart.
const PRICE_ATTEMPTS: usize = 5;
const PRICE_AGAIN: std::time::Duration = std::time::Duration::from_secs(3);

/// Asks the App Store for the subscription the person holds and what each
/// plan costs, and hears from it from now on: bought on another Mac or the
/// iPhone, renewed, approved, ended, refunded.
pub fn start(cx: &mut App) {
    if !there() {
        return;
    }
    cx.set_global(Store::default());
    let (changed_tx, changed_rx) = async_channel::unbounded::<Option<Held>>();
    shellwing_store::watch(move |held| {
        let _ = changed_tx.try_send(held);
    });
    // The prices: the App Store may leave one out at first (the sandbox does,
    // a moment after launch), so what is missing is asked again a few times;
    // a country where Plus is not sold has neither, every time.
    cx.spawn(async move |cx| {
        for attempt in 0..PRICE_ATTEMPTS {
            if attempt > 0 {
                cx.background_executor().timer(PRICE_AGAIN).await;
            }
            let (Ok(monthly), Ok(yearly)) = (
                shellwing_store::price(Plan::Monthly).await,
                shellwing_store::price(Plan::Yearly).await,
            ) else {
                continue;
            };
            let whole = monthly.is_some() && yearly.is_some();
            change_async(cx, |s| {
                s.sold = Some(monthly.is_some() || yearly.is_some());
                s.monthly = monthly.or(s.monthly.take());
                s.yearly = yearly.or(s.yearly.take());
            });
            if whole {
                break;
            }
        }
    })
    .detach();
    cx.spawn(async move |cx| {
        if let Ok(held) = shellwing_store::held().await {
            change_async(cx, |s| s.held = held);
        }
        while let Ok(held) = changed_rx.recv().await {
            change_async(cx, |s| {
                s.held = held;
                if held.is_some() {
                    s.said = None;
                }
            });
        }
    })
    .detach();
}

/// Subscribes to `plan`, as the App Store asks the person.
pub fn buy(plan: Plan, cx: &mut App) {
    if read(cx).busy {
        return;
    }
    change(cx, |s| {
        s.busy = true;
        s.said = None;
    });
    cx.spawn(async move |cx| {
        let bought = shellwing_store::buy(plan).await;
        let held = match bought {
            Ok(shellwing_store::Bought::Yes) => shellwing_store::held().await.ok().flatten(),
            _ => None,
        };
        change_async(cx, |s| {
            s.busy = false;
            match bought {
                Ok(shellwing_store::Bought::Yes) => {
                    s.held = held.or(Some(Held {
                        plan,
                        until: None,
                        renews: true,
                    }))
                }
                Ok(shellwing_store::Bought::Pending) => s.said = Some(Said::Pending),
                Ok(shellwing_store::Bought::Cancelled) => {}
                Err(why) => s.said = Some(Said::Failed(why)),
            }
        });
    })
    .detach();
}

/// Restore Purchases.
pub fn restore(cx: &mut App) {
    if read(cx).busy {
        return;
    }
    change(cx, |s| {
        s.busy = true;
        s.said = None;
    });
    cx.spawn(async move |cx| {
        let restored = shellwing_store::restore().await;
        change_async(cx, |s| {
            s.busy = false;
            match restored {
                Ok(Some(held)) => s.held = Some(held),
                Ok(None) => s.said = Some(Said::NothingToRestore),
                Err(why) => s.said = Some(Said::Failed(why)),
            }
        });
    })
    .detach();
}

/// Use Plus on your other devices (docs/design/app-store.md): the
/// subscription the person holds, as the App Store signed it, given to the
/// portal, whose page then opens in the browser, where they sign in and link
/// it to their account. Its key then works on their other devices, and renews
/// with the subscription. Nothing is sent unless the person asks, and nothing
/// but the signed transaction.
pub fn link_other_devices(cx: &mut App) {
    if read(cx).linking {
        return;
    }
    change(cx, |s| {
        s.linking = true;
        s.link_failed = None;
    });
    cx.spawn(async move |cx| {
        let opened = match shellwing_store::signed_transaction().await {
            Ok(Some(signed)) => {
                let portal = shellwing_core::license::portal();
                cx.background_executor()
                    .spawn(async move {
                        shellwing_core::license::link_app_store_blocking(&portal, &signed)
                    })
                    .await
            }
            Ok(None) => Err(shellwing_i18n::tr!(
                "The App Store has no subscription of yours to link."
            )),
            Err(why) => Err(why),
        };
        cx.update(|cx| {
            if let Ok(page) = &opened {
                cx.open_url(page);
            }
            change(cx, |s| {
                s.linking = false;
                s.link_failed = opened.err();
            });
        });
    })
    .detach();
}
