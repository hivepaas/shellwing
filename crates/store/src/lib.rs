//! Plus for the Mac App Store's shellwing (docs/design/app-store.md), as a
//! subscription of the App Store, a month or a year ([`Plan`]), through
//! StoreKit 2 (swift/, which only Swift can call). Only what the App Store
//! signed counts; StoreKit checks it on this Mac and asks no server of ours.
//! Taken from packwing's `packwing-store`.
//!
//! Elsewhere (another system, or a build without the `storekit` feature) every
//! call says there is no App Store.

#[cfg(storekit)]
mod macos;

/// The subscriptions to shellwing Plus, of one subscription group in App Store
/// Connect, *Shellwing Plus*.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub enum Plan {
    Monthly,
    Yearly,
}

impl Plan {
    /// As the License page offers them: the year first, as the portal's.
    pub const ALL: [Plan; 2] = [Plan::Yearly, Plan::Monthly];

    /// Its product id in App Store Connect.
    pub fn id(self) -> &'static str {
        match self {
            Plan::Monthly => "com.hivepaas.shellwing.plus.monthly",
            Plan::Yearly => "com.hivepaas.shellwing.plus.yearly",
        }
    }

    fn of_id(id: &str) -> Option<Plan> {
        Plan::ALL.into_iter().find(|p| p.id() == id)
    }
}

/// Every plan's id, comma-separated, as the Swift code takes a set of them.
#[cfg_attr(not(storekit), allow(dead_code))]
fn every_id() -> String {
    Plan::ALL.map(Plan::id).join(",")
}

/// The subscription the person holds: current, and not refunded.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Held {
    pub plan: Plan,
    /// When it renews or ends, in seconds since 1970; none if not said.
    pub until: Option<i64>,
    /// It renews at `until`; else it ends then (cancelled).
    pub renews: bool,
}

impl Held {
    /// What the Swift code says: `product|until|renews`.
    #[cfg_attr(not(storekit), allow(dead_code))]
    fn parse(text: &str) -> Option<Held> {
        let mut parts = text.split('|');
        let plan = Plan::of_id(parts.next()?)?;
        let until = parts.next()?.parse::<i64>().ok().filter(|&t| t > 0);
        let renews = parts.next()? == "1";
        Some(Held {
            plan,
            until,
            renews,
        })
    }
}

/// How a purchase went.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Bought {
    /// It is the person's.
    Yes,
    /// Someone must approve it first (Ask to Buy): [`watch`] tells when they do.
    Pending,
    /// The person said no.
    Cancelled,
}

#[cfg(not(storekit))]
fn none<T>() -> Result<T, String> {
    Err("no App Store here".to_owned())
}

/// The subscription the person holds, if any.
pub async fn held() -> Result<Option<Held>, String> {
    #[cfg(storekit)]
    {
        macos::held(&every_id()).await
    }
    #[cfg(not(storekit))]
    {
        none()
    }
}

/// The subscription the person holds, as the App Store signed it: StoreKit 2's
/// signed transaction (a JWS), which the portal checks to link it to an
/// account for the person's other devices (docs/design/app-store.md). None
/// when no subscription is held.
pub async fn signed_transaction() -> Result<Option<String>, String> {
    #[cfg(storekit)]
    {
        macos::signed(&every_id()).await
    }
    #[cfg(not(storekit))]
    {
        none()
    }
}

/// `plan`'s price for its period, as the App Store shows it in the person's
/// country; none when it has no such product there.
pub async fn price(plan: Plan) -> Result<Option<String>, String> {
    #[cfg(storekit)]
    {
        macos::price(plan.id()).await
    }
    #[cfg(not(storekit))]
    {
        let _ = plan;
        none()
    }
}

/// Subscribes to `plan`, as the App Store asks the person. From the other
/// plan, the App Store moves the subscription; it is never held twice.
pub async fn buy(plan: Plan) -> Result<Bought, String> {
    #[cfg(storekit)]
    {
        macos::buy(plan.id()).await
    }
    #[cfg(not(storekit))]
    {
        let _ = plan;
        none()
    }
}

/// Restore Purchases: asks the App Store for what the person bought (it may
/// ask them to sign in), then the subscription they hold.
pub async fn restore() -> Result<Option<Held>, String> {
    #[cfg(storekit)]
    {
        macos::restore(&every_id()).await
    }
    #[cfg(not(storekit))]
    {
        none()
    }
}

/// Calls `changed` with the subscription the person holds each time a
/// transaction comes, for as long as shellwing runs: bought on another Mac or
/// the iPhone, renewed, approved, ended, refunded. Call it once.
pub fn watch(changed: impl Fn(Option<Held>) + Send + Sync + 'static) {
    #[cfg(storekit)]
    macos::watch(&every_id(), changed);
    #[cfg(not(storekit))]
    let _ = changed;
}

/// Where the person writes a review of shellwing in the Mac App Store, when
/// they choose to.
pub const WRITE_REVIEW: &str = "macappstore://apps.apple.com/app/id6845932866?action=write-review";

/// Asks the person to rate shellwing, with the App Store's own prompt, which
/// may show nothing (it keeps to a few times a year) and says nothing back.
/// Elsewhere, nothing happens.
pub fn request_review() {
    #[cfg(storekit)]
    macos::request_review();
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_plans_are_two_products() {
        assert_eq!(
            every_id(),
            "com.hivepaas.shellwing.plus.yearly,com.hivepaas.shellwing.plus.monthly"
        );
    }

    #[test]
    fn what_the_swift_code_says_is_read() {
        assert_eq!(
            Held::parse("com.hivepaas.shellwing.plus.monthly|1767225600|1"),
            Some(Held {
                plan: Plan::Monthly,
                until: Some(1_767_225_600),
                renews: true
            })
        );
        assert_eq!(
            Held::parse("com.hivepaas.shellwing.plus.yearly|0|0"),
            Some(Held {
                plan: Plan::Yearly,
                until: None,
                renews: false
            })
        );
        assert_eq!(Held::parse("com.hivepaas.packwing.pro.yearly|0|0"), None);
        assert_eq!(Held::parse("nonsense"), None);
    }

    /// The Swift library is built and linked, and answers: outside the App
    /// Store (a test is not an app it sold), the product is not there, or
    /// StoreKit says why.
    #[test]
    fn the_app_store_answers_or_says_why_not() {
        let (tx, rx) = std::sync::mpsc::channel();
        std::thread::spawn(move || {
            let _ = tx.send(futures::executor::block_on(async {
                (price(Plan::Yearly).await, held().await)
            }));
        });
        let (price, held) = rx
            .recv_timeout(std::time::Duration::from_secs(60))
            .expect("StoreKit answers within a minute");
        if cfg!(storekit) {
            assert!(matches!(price, Ok(None) | Err(_)), "{price:?}");
            assert!(matches!(held, Ok(None) | Err(_)), "{held:?}");
        } else {
            assert!(price.is_err() && held.is_err());
        }
    }
}
