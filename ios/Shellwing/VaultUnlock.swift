import SwiftUI

/// What the core says went wrong, as it says it: not `Failed("…")`.
extension MobileError: CustomStringConvertible, CustomDebugStringConvertible {
    public var description: String {
        switch self {
        case .Failed(let said): said
        }
    }

    public var debugDescription: String { description }
}

/// The locked vault, opened here as on the desktop: with its passphrase or
/// its recovery key, or the recovery key alone where the Keychain lost its
/// key (which it puts back).
struct VaultUnlockSection: View {
    @EnvironmentObject private var app: AppModel
    let lock: VaultLock
    @State private var text = ""
    @State private var busy = false
    @State private var problem: String?

    var body: some View {
        Section {
            VStack(alignment: .leading, spacing: 4) {
                Text(lock == .passphrase
                     ? tr("The vault is locked")
                     : tr("The system keychain lost the vault's key"))
                    .foregroundStyle(Dusk.text)
                Text(lock == .passphrase
                     ? tr("Its passphrase opens it, or its recovery key (13 groups of four).")
                     : tr("Its recovery key (13 groups of four) opens it, and puts the key back in the keychain."))
                    .font(.system(size: 13))
                    .foregroundStyle(Dusk.muted)
                    .fixedSize(horizontal: false, vertical: true)
            }
            SecureField(
                lock == .passphrase ? tr("The vault's passphrase, or its recovery key") : tr("The recovery key"),
                text: $text
            )
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
            .submitLabel(.go)
            .onSubmit(unlock)
            Button(action: unlock) {
                HStack {
                    Text(tr("Unlock"))
                    if busy {
                        Spacer()
                        ProgressView()
                    }
                }
            }
            .disabled(text.isEmpty || busy)
            if let problem {
                Text(problem).foregroundStyle(Dusk.badText)
            }
        } header: {
            SectionHeading(text: tr("Vault"))
        }
        .listRowBackground(Dusk.surface)
    }

    private func unlock() {
        guard !text.isEmpty, !busy else { return }
        busy = true
        problem = nil
        let typed = text
        Task {
            do {
                try await app.unlockVault(typed)
                text = ""
            } catch {
                problem = "\(error)"
            }
            busy = false
        }
    }
}
