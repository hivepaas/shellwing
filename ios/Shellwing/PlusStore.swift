import StoreKit
import SwiftUI

/// Plus as an App Store subscription, monthly or yearly (docs/design/app-store.md),
/// through StoreKit 2: the one the person holds, each plan's price, subscribing,
/// Restore Purchases, and the signed transaction the portal links to an account
/// for their other devices. One record with the Mac App Store's build
/// (Universal Purchase): a subscription bought on either is held on both.
///
/// What it holds is told to the core (`setAppStorePlus`), whose plan is then
/// the better of the key's and the subscription's.
@MainActor
final class PlusStore: ObservableObject {
    /// The subscriptions, of one group in App Store Connect: the year first,
    /// as the portal shows it.
    static let yearly = "com.hivepaas.shellwing.plus.yearly"
    static let monthly = "com.hivepaas.shellwing.plus.monthly"
    static let ids: Set<String> = [yearly, monthly]

    /// The subscription held: its period, when it renews or ends, and whether
    /// it renews.
    struct Held: Equatable {
        let yearly: Bool
        let until: Date?
        let renews: Bool
    }

    @Published private(set) var held: Held?
    /// The plans for sale in the person's country, the year first.
    @Published private(set) var products: [Product] = []
    /// Whether the App Store sells Plus here: nil until it answers.
    @Published private(set) var sold: Bool?
    /// A purchase or a restore is under way.
    @Published private(set) var busy = false
    /// What the last purchase or restore came to, when the person needs to know.
    @Published var said: String?
    /// The subscription is being given to the portal.
    @Published private(set) var linking = false
    @Published var linkFailed: String?

    private var core: Shellwing?
    private var updates: Task<Void, Never>?

    /// Asks the App Store what is held and what each plan costs, and hears
    /// from it from now on: bought on the Mac, renewed, approved, refunded.
    func start(core: Shellwing?) {
        guard updates == nil else { return }
        self.core = core
        updates = Task.detached { [weak self] in
            for await update in StoreKit.Transaction.updates {
                if case .verified(let transaction) = update {
                    await transaction.finish()
                }
                await self?.refresh()
            }
        }
        Task {
            await refresh()
            await loadProducts()
        }
    }

    deinit {
        updates?.cancel()
    }

    /// What is held now, told to the core.
    func refresh() async {
        held = await Self.currentHeld()
        core?.setAppStorePlus(held: held != nil)
    }

    private func loadProducts() async {
        let found = (try? await Product.products(for: Self.ids)) ?? []
        products = found.sorted { a, _ in a.id == Self.yearly }
        sold = !found.isEmpty
    }

    func product(_ id: String) -> Product? {
        products.first { $0.id == id }
    }

    /// The current, verified, unrefunded transaction of a plan, as
    /// `currentEntitlements` has it (renewed, or in its billing grace period).
    private static func current() async -> VerificationResult<StoreKit.Transaction>? {
        for await result in StoreKit.Transaction.currentEntitlements {
            if case .verified(let transaction) = result,
               ids.contains(transaction.productID),
               transaction.revocationDate == nil {
                return result
            }
        }
        return nil
    }

    private static func currentHeld() async -> Held? {
        guard case .verified(let transaction) = await current() else { return nil }
        var renews = false
        if let status = await transaction.subscriptionStatus,
           case .verified(let info) = status.renewalInfo {
            renews = info.willAutoRenew
        }
        return Held(yearly: transaction.productID == yearly, until: transaction.expirationDate, renews: renews)
    }

    /// Subscribes, as the App Store asks the person.
    func buy(_ product: Product) async {
        guard !busy else { return }
        busy = true
        said = nil
        defer { busy = false }
        do {
            switch try await product.purchase() {
            case .success(.verified(let transaction)):
                await transaction.finish()
                await refresh()
            case .success(.unverified(_, let why)):
                said = tr("The App Store said: {why}", ["why": why.localizedDescription])
            case .pending:
                said = tr("Waiting for approval: Plus is yours once it is given.")
            case .userCancelled:
                break
            @unknown default:
                break
            }
        } catch {
            said = tr("The App Store said: {why}", ["why": error.localizedDescription])
        }
    }

    /// Restore Purchases: the App Store asked for what the person bought (it
    /// may ask them to sign in).
    func restore() async {
        guard !busy else { return }
        busy = true
        said = nil
        defer { busy = false }
        do {
            try await AppStore.sync()
            await refresh()
            if held == nil {
                said = tr("The App Store found no subscription of yours to restore.")
            }
        } catch {
            said = tr("The App Store said: {why}", ["why": error.localizedDescription])
        }
    }

    /// Use Plus on your other devices: the subscription, as the App Store
    /// signed it, given to the portal, whose page opens in the browser, where
    /// the person signs in and links it to their account. Nothing but the
    /// signed transaction is sent, and only when they ask.
    func linkOtherDevices() async {
        guard !linking, let core else { return }
        linking = true
        linkFailed = nil
        defer { linking = false }
        guard let signed = await Self.current()?.jwsRepresentation else {
            linkFailed = tr("The App Store has no subscription of yours to link.")
            return
        }
        do {
            let page = try await Task.detached { try core.linkAppStore(signedTransaction: signed) }.value
            if let url = URL(string: page) {
                await UIApplication.shared.open(url)
            }
        } catch MobileError.Failed(let why) {
            linkFailed = why
        } catch {
            linkFailed = error.localizedDescription
        }
    }
}
