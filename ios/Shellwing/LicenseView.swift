import StoreKit
import SwiftUI

/// Settings › License (docs/design/license.md, docs/design/app-store.md): the
/// plan this phone has, Plus as an App Store subscription (subscribe, restore,
/// manage, and its use on the person's other devices), and a key bought on the
/// portal, which still counts. No link to buy on the portal: the App Store
/// sells it here (App Review Guideline 3.1.1).
struct LicenseView: View {
    @EnvironmentObject private var app: AppModel
    @EnvironmentObject private var plus: PlusStore
    @State private var status: LicenseStatus?
    @State private var keyText = ""
    @State private var refused: String?
    @State private var manage = false

    var body: some View {
        List {
            if let status {
                Section {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(status.title)
                            .font(.headline)
                            .accessibilityIdentifier("license-plan")
                        Text(status.gives)
                            .font(.footnote)
                            .foregroundStyle(Dusk.muted)
                    }
                }
                .listRowBackground(Dusk.surface)

                if let held = plus.held {
                    subscription(held)
                    otherDevices
                } else if status.key == nil {
                    plans
                }
                if let key = status.key {
                    heldKey(key, status: status)
                } else {
                    enterKey(status)
                }
            }
        }
        .scrollContentBackground(.hidden)
        .background(Dusk.panel.ignoresSafeArea())
        .navigationTitle(tr("License"))
        .manageSubscriptionsSheet(isPresented: $manage)
        .task { reload() }
        .onChange(of: plus.held) { _, _ in reload() }
    }

    private func reload() {
        status = app.core?.licenseStatus()
    }

    /// The App Store's subscription held: its plan, when it renews or ends,
    /// and the App Store's page to manage it.
    private func subscription(_ held: PlusStore.Held) -> some View {
        Section {
            Text(held.yearly ? tr("Plus, yearly, from the App Store") : tr("Plus, monthly, from the App Store"))
            Group {
                if let until = held.until {
                    let day = until.formatted(date: .abbreviated, time: .omitted)
                    Text(held.renews ? tr("Renews {day}", ["day": day]) : tr("Ends {day}", ["day": day]))
                } else {
                    Text(tr("Current"))
                }
            }
            .foregroundStyle(Dusk.muted)
            .accessibilityIdentifier("store-valid")
            Button(tr("Manage Subscription")) { manage = true }
        } header: {
            SectionHeading(text: tr("Your subscription"))
        }
        .listRowBackground(Dusk.surface)
    }

    /// Use Plus on your other devices: the subscription linked to an account
    /// on the portal, whose key works on Windows, Linux, Android and the
    /// desktop build from shellwing.app.
    private var otherDevices: some View {
        Section {
            Text(tr("Link the subscription to an account on the portal, in your browser: its key then works in shellwing on your other devices, and renews with the subscription. Only the App Store's record of the subscription is sent."))
                .font(.footnote)
                .foregroundStyle(Dusk.muted)
            Button(tr("Use Plus on your other devices")) {
                Task { await plus.linkOtherDevices() }
            }
            .disabled(plus.linking)
            .accessibilityIdentifier("store-other-devices")
            if let why = plus.linkFailed {
                Text(tr("Not linked: {why}", ["why": why]))
                    .font(.footnote)
                    .foregroundStyle(Dusk.amber)
            }
        } header: {
            SectionHeading(text: tr("Your other devices"))
        }
        .listRowBackground(Dusk.surface)
    }

    /// The plans with the App Store's prices, Subscribe and Restore Purchases.
    private var plans: some View {
        Section {
            VStack(alignment: .leading, spacing: 4) {
                Text("Plus").font(.headline)
                Text(price).font(.footnote).foregroundStyle(Dusk.soft)
                Text(planGives(plan: .plus)).font(.footnote).foregroundStyle(Dusk.muted)
            }
            if let yearly = plus.product(PlusStore.yearly) {
                Button(tr("Subscribe for a year")) { Task { await plus.buy(yearly) } }
                    .disabled(plus.busy)
                    .accessibilityIdentifier("store-buy-yearly")
            }
            if let monthly = plus.product(PlusStore.monthly) {
                Button(tr("Subscribe for a month")) { Task { await plus.buy(monthly) } }
                    .disabled(plus.busy)
                    .accessibilityIdentifier("store-buy-monthly")
            }
            Button(tr("Restore Purchases")) { Task { await plus.restore() } }
                .disabled(plus.busy)
                .accessibilityIdentifier("store-restore")
            Text(tr("Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your Mac counts here too."))
                .font(.footnote)
                .foregroundStyle(Dusk.muted)
            if let said = plus.said {
                Text(said).font(.footnote).foregroundStyle(Dusk.amber)
            }
        } header: {
            SectionHeading(text: tr("Plans"))
        }
        .listRowBackground(Dusk.surface)
    }

    private var price: String {
        switch (plus.product(PlusStore.yearly), plus.product(PlusStore.monthly), plus.sold) {
        case let (yearly?, monthly?, _):
            return tr("{yearly} a year, or {monthly} a month",
                      ["yearly": yearly.displayPrice, "monthly": monthly.displayPrice])
        case (_, _, false?):
            return tr("Not sold in your country's App Store")
        default:
            return "…"
        }
    }

    /// The key held: who it is issued to, until when, Refresh and Remove.
    private func heldKey(_ key: LicenseKey, status: LicenseStatus) -> some View {
        Section {
            LabeledContent(tr("Issued to"), value: key.holder)
            LabeledContent(tr("Valid"), value: key.standing)
            if let seats = key.seats {
                LabeledContent(tr("Seats"), value: String(seats))
            }
            Button(tr("Refresh")) {
                guard let core = app.core else { return }
                Task {
                    _ = try? await Task.detached { try core.refreshLicense() }.value
                    reload()
                }
            }
            Toggle(tr("Ask for a newer key once a day"), isOn: Binding(
                get: { status.refresh },
                set: { on in
                    try? app.core?.setLicenseRefresh(on: on)
                    reload()
                }
            ))
            Text(tr("It sends the key alone to the portal it came from, so that a renewal, a change of plan or a cancel reaches this device within a day. Off, the key lasts to its end."))
                .font(.footnote)
                .foregroundStyle(Dusk.muted)
            if let problem = status.problem {
                Text(problem).font(.footnote).foregroundStyle(Dusk.amber)
            }
            Button(tr("Remove"), role: .destructive) {
                try? app.core?.removeLicense()
                reload()
            }
        } header: {
            SectionHeading(text: tr("Your key"))
        }
        .listRowBackground(Dusk.surface)
    }

    /// A field to paste a key into, and Activate.
    private func enterKey(_ status: LicenseStatus) -> some View {
        Section {
            Text(tr("The key was emailed to you, and is on your account's page. Paste it whole: line breaks do not matter. It stays on this device: each of yours takes it once."))
                .font(.footnote)
                .foregroundStyle(Dusk.muted)
            TextField(tr("Paste your license key"), text: $keyText, axis: .vertical)
                .lineLimit(1...4)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .font(.system(.footnote, design: .monospaced))
                .accessibilityIdentifier("license-input")
            Button(tr("Activate")) { activate() }
                .disabled(status.vaultClosed)
            if status.vaultClosed {
                Text(tr("Open the vault to keep a key on this device."))
                    .font(.footnote)
                    .foregroundStyle(Dusk.muted)
            }
            if let refused {
                Text(refused).font(.footnote).foregroundStyle(Dusk.amber)
            }
        } header: {
            SectionHeading(text: tr("Enter a key"))
        }
        .listRowBackground(Dusk.surface)
    }

    private func activate() {
        guard !keyText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            refused = tr("Paste your license key first.")
            return
        }
        do {
            _ = try app.core?.activateLicense(text: keyText)
            refused = nil
            keyText = ""
        } catch MobileError.Failed(let why) {
            refused = why
        } catch {
            refused = error.localizedDescription
        }
        reload()
    }
}
