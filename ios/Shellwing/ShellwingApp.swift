import StoreKit
import SwiftUI

@main
struct ShellwingApp: App {
    /// iCloud's silent pushes come to it.
    @UIApplicationDelegateAdaptor(CloudNotices.self) private var notices
    @StateObject private var app = AppModel()
    @StateObject private var lock = AppLock()
    /// Plus as an App Store subscription (PlusStore.swift).
    @StateObject private var plus = PlusStore()
    @Environment(\.scenePhase) private var phase
    /// `-tab sessions` at launch (debug builds) starts on that tab.
    @State private var tab = UserDefaults.standard.string(forKey: "tab") ?? "hosts"

    init() {
        UITabBar.appearance().unselectedItemTintColor = UIColor(hex: 0xa0aab7)
    }

    var body: some Scene {
        WindowGroup {
            ZStack {
                TabView(selection: $tab) {
                    HostsView()
                        .tabItem { Label(tr("Hosts"), systemImage: "server.rack") }
                        .tag("hosts")
                    SessionsView()
                        .tabItem { Label(tr("Sessions"), systemImage: "terminal") }
                        .badge(app.sessions.count)
                        .tag("sessions")
                    LibraryView()
                        .tabItem { Label(tr("Library"), systemImage: "books.vertical") }
                        .tag("library")
                    SettingsView()
                        .tabItem { Label(tr("Settings"), systemImage: "gearshape") }
                        .tag("settings")
                }
                .tint(Dusk.accent)
                // Drawn again in a language chosen in Settings.
                .id(app.language)
                if lock.locked {
                    LockView(lock: lock, sessions: app.sessions.count)
                        .transition(.opacity)
                }
            }
            .modifier(AsksForReview())
            .environmentObject(app)
            .environmentObject(lock)
            .environmentObject(plus)
            .task { plus.start(core: app.core) }
            .environment(\.locale, Locale(identifier: app.language))
            #if DEBUG
            // `-open <host>` at launch: the session opens whichever tab shows.
            // `-landscape YES`: the phone held sideways.
            .task {
                if let spec = UserDefaults.standard.string(forKey: "open") {
                    _ = app.session(for: spec)
                }
                if UserDefaults.standard.bool(forKey: "landscape"),
                   let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
                    scene.requestGeometryUpdate(.iOS(interfaceOrientations: .landscapeRight))
                }
            }
            #endif
            .preferredColorScheme(.dark)
            .onChange(of: phase) { _, now in
                switch now {
                case .background:
                    lock.wentAway()
                    app.wentAway()
                case .active:
                    lock.cameBack()
                    app.cameBack()
                default: break
                }
            }
        }
    }
}

/// The App Store's prompt to rate shellwing, when the core says now is the
/// moment (AppModel.left, shellwing_core::review): a moment after the session's
/// screen went away, and not over the lock. The App Store may still show
/// nothing; it keeps to three times a year by itself.
private struct AsksForReview: ViewModifier {
    @EnvironmentObject private var app: AppModel
    @EnvironmentObject private var lock: AppLock
    @Environment(\.requestReview) private var requestReview

    func body(content: Content) -> some View {
        content.onChange(of: app.reviewDue) { _, due in
            guard due else { return }
            app.reviewDue = false
            Task { @MainActor in
                try? await Task.sleep(for: .seconds(1))
                if !lock.locked { requestReview() }
            }
        }
    }
}
