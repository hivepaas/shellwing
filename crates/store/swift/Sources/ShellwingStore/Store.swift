// StoreKit 2, which only Swift can call, as C functions for crates/store
// (src/macos.rs). Taken from packwing's. Each takes the product's id (for held,
// restore and watch, a set of them, separated by commas: the person holds Plus
// while any is theirs), a context and a function it calls once with the context
// and its answer, on a thread of its own; a text it passes lasts for that call
// alone. Only a transaction the App Store signed (StoreKit's `.verified`)
// counts.

import AppKit
import Foundation
import StoreKit

/// `done(context, status, text)`.
public typealias Done = @convention(c) (UnsafeMutableRawPointer?, Int32, UnsafePointer<CChar>?) -> Void

/// What `done` is told.
private enum Status: Int32 {
    case no = 0
    case yes = 1
    case pending = 2
    case cancelled = 3
    case failed = -1
}

private func tell(_ done: Done, _ context: UnsafeMutableRawPointer?, _ status: Status, _ text: String? = nil) {
    if let text {
        text.withCString { done(context, status.rawValue, $0) }
    } else {
        done(context, status.rawValue, nil)
    }
}

/// The ids in `ids`, separated by commas.
private func idsOf(_ ids: String) -> Set<String> {
    Set(ids.split(separator: ",").map(String.init))
}

/// The subscription to one of `ids` the person holds: current (renewed, or in
/// its billing grace period, as `currentEntitlements` has it) and not
/// refunded. As `product|expires|renews`: its product id, when it ends or
/// renews in seconds since 1970 (0: not said), and whether it renews.
private func held(_ ids: Set<String>) async -> String? {
    for await result in Transaction.currentEntitlements {
        guard case .verified(let transaction) = result,
              ids.contains(transaction.productID),
              transaction.revocationDate == nil
        else { continue }
        var renews = false
        if let group = transaction.subscriptionGroupID,
           let statuses = try? await Product.SubscriptionInfo.status(for: group)
        {
            for status in statuses {
                if case .verified(let info) = status.renewalInfo,
                   info.originalTransactionID == transaction.originalID
                {
                    renews = info.willAutoRenew
                }
            }
        }
        let ends = transaction.expirationDate.map { Int64($0.timeIntervalSince1970) } ?? 0
        return "\(transaction.productID)|\(ends)|\(renews ? 1 : 0)"
    }
    return nil
}

private func tellHeld(_ done: Done, _ context: UnsafeMutableRawPointer?, _ ids: Set<String>) async {
    if let held = await held(ids) {
        tell(done, context, .yes, held)
    } else {
        tell(done, context, .no)
    }
}

/// The subscription the person holds, as the App Store signed it: StoreKit 2's
/// jwsRepresentation of its transaction, for the portal to check.
private func signed(_ ids: Set<String>) async -> String? {
    for await result in Transaction.currentEntitlements {
        if case .verified(let transaction) = result,
           ids.contains(transaction.productID),
           transaction.revocationDate == nil
        {
            return result.jwsRepresentation
        }
    }
    return nil
}

private func product(_ id: String) async throws -> Product? {
    try await Product.products(for: [id]).first
}

/// The subscription the person holds: `yes` and it, or `no`.
@_cdecl("shellwing_store_held")
public func shellwingStoreHeld(_ ids: UnsafePointer<CChar>, _ context: UnsafeMutableRawPointer?, _ done: Done) {
    let ids = idsOf(String(cString: ids))
    Task.detached {
        await tellHeld(done, context, ids)
    }
}

/// The subscription the person holds as the App Store signed it: `yes` and its
/// JWS, or `no`.
@_cdecl("shellwing_store_signed")
public func shellwingStoreSigned(_ ids: UnsafePointer<CChar>, _ context: UnsafeMutableRawPointer?, _ done: Done) {
    let ids = idsOf(String(cString: ids))
    Task.detached {
        if let jws = await signed(ids) {
            tell(done, context, .yes, jws)
        } else {
            tell(done, context, .no)
        }
    }
}

/// The product's price, as the App Store shows it in the person's country:
/// `yes` and the price, `no` when the store has no such product, or `failed`
/// and why.
@_cdecl("shellwing_store_price")
public func shellwingStorePrice(_ id: UnsafePointer<CChar>, _ context: UnsafeMutableRawPointer?, _ done: Done) {
    let id = String(cString: id)
    Task.detached {
        do {
            if let product = try await product(id) {
                tell(done, context, .yes, product.displayPrice)
            } else {
                tell(done, context, .no)
            }
        } catch {
            tell(done, context, .failed, error.localizedDescription)
        }
    }
}

/// Buys the product, as the App Store asks the person: `yes` once it is
/// theirs, `pending` while someone must approve it (Ask to Buy),
/// `cancelled`, `no` when the store has no such product, or `failed` and why.
@_cdecl("shellwing_store_buy")
public func shellwingStoreBuy(_ id: UnsafePointer<CChar>, _ context: UnsafeMutableRawPointer?, _ done: Done) {
    let id = String(cString: id)
    Task.detached {
        do {
            guard let product = try await product(id) else {
                tell(done, context, .no)
                return
            }
            switch try await product.purchase() {
            case .success(.verified(let transaction)):
                await transaction.finish()
                tell(done, context, .yes)
            case .success(.unverified(_, let why)):
                tell(done, context, .failed, why.localizedDescription)
            case .pending:
                tell(done, context, .pending)
            case .userCancelled:
                tell(done, context, .cancelled)
            @unknown default:
                tell(done, context, .failed, "unknown")
            }
        } catch {
            tell(done, context, .failed, error.localizedDescription)
        }
    }
}

/// Asks the App Store for what the person bought, as Restore Purchases does
/// (it may ask them to sign in): then the subscription they hold, `yes` and
/// it, `no`, or `failed`.
@_cdecl("shellwing_store_restore")
public func shellwingStoreRestore(_ ids: UnsafePointer<CChar>, _ context: UnsafeMutableRawPointer?, _ done: Done) {
    let ids = idsOf(String(cString: ids))
    Task.detached {
        do {
            try await AppStore.sync()
            await tellHeld(done, context, ids)
        } catch {
            tell(done, context, .failed, error.localizedDescription)
        }
    }
}

/// From now on, for as long as shellwing runs, tells `done` the subscription
/// the person holds each time a transaction comes: bought on another Mac or
/// the iPhone, renewed, approved, refunded; and once an hour, as a
/// subscription that ends sends no transaction. `done` is called many times,
/// with the same context.
@_cdecl("shellwing_store_watch")
public func shellwingStoreWatch(_ ids: UnsafePointer<CChar>, _ context: UnsafeMutableRawPointer?, _ done: Done) {
    let ids = idsOf(String(cString: ids))
    Task.detached {
        while true {
            try? await Task.sleep(nanoseconds: 3_600_000_000_000)
            await tellHeld(done, context, ids)
        }
    }
    Task.detached {
        for await update in Transaction.updates {
            if case .verified(let transaction) = update {
                await transaction.finish()
            }
            await tellHeld(done, context, ids)
        }
    }
}

/// Asks the person to rate shellwing, with the App Store's own prompt: in the
/// key window's view controller when it has one, else in a window of its own
/// (shellwing's windows have none). The App Store may show nothing: it keeps
/// to a few times a year by itself, and says nothing back either way.
@_cdecl("shellwing_store_request_review")
public func shellwingStoreRequestReview() {
    DispatchQueue.main.async {
        if let controller = NSApp.keyWindow?.contentViewController {
            AppStore.requestReview(in: controller)
        } else {
            SKStoreReviewController.requestReview()
        }
    }
}
