import SwiftUI
import UIKit

/// Keeping the shell on the host, suggested from the session's bar (as the
/// Android app does): why, tmux turned on for the host in a tap, how to
/// install it on the host's system (copied, or typed into the shell to
/// run), the other programs that do it, and not suggesting it for the host
/// again.
struct KeepShellSheet: View {
    @ObservedObject var model: SessionModel
    @EnvironmentObject private var app: AppModel
    /// As it was suggested when the sheet opened: marked lost or not.
    let hint: KeepShell
    /// What happened, said; nil when there is nothing to say.
    let done: (String?) -> Void
    @State private var problem: String?
    /// The command just copied, ticked for a moment: iOS says nothing of a copy.
    @State private var copied: String?

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    if hint.lost {
                        Text(tr("The connection was lost: the shell it opened again is a new one, and what ran in the old one has stopped."))
                            .foregroundStyle(Dusk.amber)
                    }
                    Text(tr("In tmux, a connection made again finds the same shell, its programs still running: the phone may lose it in the background. tmux has to be on the host; without it, the shell is as usual."))
                        .foregroundStyle(Dusk.muted)
                    if hint.canTurnOn {
                        Button(tr("Turn it on for this host")) { turnOn() }
                    } else if hint.runsACommand {
                        Text(tr("This host runs a command after connecting: add tmux to it in the host's settings."))
                            .foregroundStyle(Dusk.muted)
                    }
                }
                .listRowBackground(Dusk.surface)
                if let problem {
                    Text(problem).foregroundStyle(Dusk.badText).listRowBackground(Dusk.badBg)
                }
                Section {
                    // Said before the lines it leads to, as Android does.
                    Text(hint.systemKnown
                        ? tr("On {host}, with its package manager:", ["host": model.spec])
                        : tr("On the host, as its system installs it:"))
                        .font(.system(size: 14))
                        .foregroundStyle(Dusk.muted)
                    ForEach(hint.installs, id: \.command) { line in
                        command(line.systems, line.command)
                    }
                    if model.status == .connected, let first = hint.installs.first {
                        // Typed, not run: the person reads it (and its sudo) first.
                        Button(hint.systemKnown ? tr("Type it into the shell") : tr("Type the first one into the shell")) {
                            model.paste(first.command)
                            done(tr("Typed into the shell: press Enter to run it."))
                        }
                    }
                } header: {
                    SectionHeading(text: tr("Install tmux"))
                }
                .listRowBackground(Dusk.surface)
                Section {
                    ForEach(hint.others, id: \.name) { other in
                        command(other.name, other.command)
                    }
                } header: {
                    SectionHeading(text: tr("Or another program"))
                } footer: {
                    Text(tr("Put its command in the host's Run after connecting.")).foregroundStyle(Dusk.muted)
                }
                .listRowBackground(Dusk.surface)
                Section {
                    Button(tr("Don't suggest it for this host")) {
                        do {
                            try model.hideKeepShell()
                            done(nil)
                        } catch {
                            problem = "\(error)"
                        }
                    }
                    .foregroundStyle(Dusk.muted)
                }
                .listRowBackground(Dusk.surface)
            }
            .scrollContentBackground(.hidden)
            .background(Dusk.page.ignoresSafeArea())
            .navigationTitle(tr("Keep the shell on the host (tmux)"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(tr("Cancel")) { done(nil) }
                }
            }
        }
        .preferredColorScheme(.dark)
    }

    /// A command to copy, under what it is for.
    private func command(_ label: String, _ text: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label).font(.system(size: 12)).foregroundStyle(Dusk.muted)
            HStack {
                Text(text).font(.system(size: 14, design: .monospaced)).foregroundStyle(Dusk.text)
                    .textSelection(.enabled)
                Spacer()
                Button {
                    UIPasteboard.general.string = text
                    copied = text
                    Task {
                        try? await Task.sleep(for: .seconds(2))
                        if copied == text { copied = nil }
                    }
                } label: {
                    Image(systemName: copied == text ? "checkmark" : "doc.on.doc")
                }
                .buttonStyle(.borderless)
                .accessibilityLabel(copied == text ? tr("Copied") : tr("Copy"))
            }
        }
    }

    private func turnOn() {
        guard let core = app.core else { return }
        do {
            try model.keepShellOn(core)
            done(tr("From the next connection, {host} opens in tmux.", ["host": model.spec]))
        } catch {
            problem = "\(error)"
        }
    }
}
