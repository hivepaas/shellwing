import AuthenticationServices
import SwiftUI
import UniformTypeIdentifiers

/// A folder the user gave the app to sync in (one in iCloud Drive, chosen in
/// Files): kept as a security-scoped bookmark, opened again at each start.
enum SyncFolder {
    private static let key = "sync.folder.bookmark"

    /// Keeps `url` (from the folder picker) for the next starts; its path.
    static func keep(_ url: URL) throws -> String {
        guard url.startAccessingSecurityScopedResource() else {
            throw MobileError.Failed(tr("shellwing may not use that folder."))
        }
        let data = try url.bookmarkData(options: [], includingResourceValuesForKeys: nil, relativeTo: nil)
        UserDefaults.standard.set(data, forKey: key)
        return url.path
    }

    /// Opens the kept folder to the app again, if there is one.
    static func resume() {
        guard let data = UserDefaults.standard.data(forKey: key) else { return }
        var stale = false
        guard let url = try? URL(resolvingBookmarkData: data, bookmarkDataIsStale: &stale) else { return }
        _ = url.startAccessingSecurityScopedResource()
        if stale, let fresh = try? url.bookmarkData() {
            UserDefaults.standard.set(fresh, forKey: key)
        }
    }

    static func forget() {
        UserDefaults.standard.removeObject(forKey: key)
    }
}

/// Settings › Sync: where the vault syncs, and joining one another device
/// set up, as the desktop's Settings › Sync.
struct SyncView: View {
    @EnvironmentObject private var app: AppModel
    /// The recovery key of a vault this phone just put at the place, shown
    /// until Done: the place is set by then, which would show Syncing.
    @State private var started: String?

    var body: some View {
        Group {
            if let lock = app.vaultState().lock {
                // Sync keeps its place's secret in the vault: opened first.
                Form { VaultUnlockSection(lock: lock) }
                    .scrollContentBackground(.hidden)
                    .background(Dusk.panel.ignoresSafeArea())
            } else if let started {
                StartedView(key: started) { self.started = nil }
            } else if let status = app.sync, status.place != nil, status.pairing == nil {
                SyncingView(status: status)
            } else {
                // The pairing shows in it, so a cancel finds the place still typed.
                SetUpSyncView(pairing: app.sync?.pairing, onStarted: { started = $0 })
            }
        }
        .navigationTitle(tr("Sync"))
        .navigationBarTitleDisplayMode(.inline)
        // A pairing that ended (joined, refused, expired) is said until Done;
        // leaving says it was seen.
        .onDisappear {
            switch app.sync?.pairing {
            case .joined?, .refused?, .expired?:
                app.core?.cancelJoin()
                app.refreshSync()
            default:
                break
            }
        }
    }
}

/// The recovery key of the vault this phone put at the place.
private struct StartedView: View {
    let key: String
    let done: () -> Void

    var body: some View {
        Form {
            Section {
                Text(tr("This phone syncs there now. The recovery key opens the vault on your other devices: write it down."))
                    .foregroundStyle(Dusk.label)
                Text(key)
                    .font(.system(size: 15, design: .monospaced))
                    .textSelection(.enabled)
                Button(tr("Copy")) { UIPasteboard.general.string = key }
            } header: {
                SectionHeading(text: tr("Recovery key"))
            }
            .listRowBackground(Dusk.surface)
            Section {
                Button(tr("Done"), action: done)
                    .font(.system(size: 16, weight: .semibold))
            }
            .listRowBackground(Dusk.surface)
        }
        .scrollContentBackground(.hidden)
        .background(Dusk.panel.ignoresSafeArea())
    }
}

/// Where it syncs, how it went, and the devices asking to join.
private struct SyncingView: View {
    @EnvironmentObject private var app: AppModel
    let status: SyncStatus
    @State private var stopping = false

    var body: some View {
        Form {
            Section {
                LabeledContent(tr("Place")) { Text(status.said ?? "").foregroundStyle(Dusk.soft) }
                LabeledContent(tr("Last synced")) {
                    if status.syncing {
                        ProgressView()
                    } else if let last = status.last {
                        Text(Date(timeIntervalSince1970: TimeInterval(last)), style: .relative)
                            .foregroundStyle(Dusk.soft)
                    } else {
                        Text(tr("not yet")).foregroundStyle(Dusk.muted)
                    }
                }
                if let error = status.error {
                    Text(error).foregroundStyle(Dusk.badText).font(.system(size: 14))
                }
                Button(tr("Sync now")) { app.core?.syncNow() }
                    .disabled(status.syncing)
            } footer: {
                Text(tr("End-to-end encrypted: the place holds only what the vault's key opens. It syncs every minute while shellwing is open, and when something changes."))
                    .foregroundStyle(Dusk.muted)
            }
            .listRowBackground(Dusk.surface)

            if !status.requests.isEmpty {
                Section {
                    ForEach(status.requests, id: \.id) { r in
                        VStack(alignment: .leading, spacing: 8) {
                            Text(tr("{device} asks to join", ["device": "\(r.device)"])).font(.system(size: 15, weight: .semibold))
                            Text(tr("Approve only if it shows {code}. It gets everything the vault holds: passwords, keys, snippets and hosts.", ["code": "\(r.code)"]))
                                .font(.system(size: 13))
                                .foregroundStyle(Dusk.label)
                            HStack {
                                Button(tr("Refuse"), role: .destructive) {
                                    app.core?.refuse(id: r.id)
                                    app.refreshSync()
                                }
                                Spacer()
                                Button(tr("Approve")) {
                                    app.core?.approve(id: r.id)
                                    app.refreshSync()
                                }
                                .buttonStyle(.borderedProminent)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                } header: {
                    SectionHeading(text: tr("Devices asking"))
                }
                .listRowBackground(Dusk.surface)
            }

            Section {
                Button(tr("Stop syncing"), role: .destructive) { stopping = true }
                .confirmationDialog(tr("Stop syncing on this phone?"), isPresented: $stopping, titleVisibility: .visible) {
                    Button(tr("Stop syncing"), role: .destructive) {
                        do {
                            try app.core?.stopSync()
                            SyncFolder.forget()
                        } catch {
                            app.error = "\(error)"
                        }
                        app.refreshSync()
                    }
                } message: {
                    Text(tr("The vault stays here, and the copy at the place stays for your other devices."))
                }
            }
            .listRowBackground(Dusk.surface)
        }
        .scrollContentBackground(.hidden)
        .background(Dusk.panel.ignoresSafeArea())
    }
}

/// This phone's request to join, while another device answers.
private struct PairingView: View {
    @EnvironmentObject private var app: AppModel
    let pairing: Pairing

    var body: some View {
        VStack(spacing: 18) {
            switch pairing {
            case .waiting:
                ProgressView()
                Text(tr("Waiting for a device that syncs there…")).font(.headline)
                Text(tr("Open shellwing on it: it asks whether to let this phone in."))
                    .foregroundStyle(Dusk.label)
            case .compare(let device, let code):
                Text(tr("{device} answered", ["device": "\(device)"])).font(.headline)
                Text(code)
                    .font(.system(size: 34, weight: .semibold, design: .monospaced))
                    .padding(.horizontal, 18)
                    .padding(.vertical, 10)
                    .background(Dusk.field, in: RoundedRectangle(cornerRadius: 12))
                Text(tr("Approve on {device} if it shows the same code.", ["device": "\(device)"]))
                    .foregroundStyle(Dusk.label)
            case .joined:
                Image(systemName: "checkmark.circle.fill").font(.system(size: 44)).foregroundStyle(Dusk.ok)
                Text(tr("Joined: this phone syncs there now.")).font(.headline)
            case .refused:
                Text(tr("The other device refused to let this one in.")).foregroundStyle(Dusk.badText)
            case .expired:
                Text(tr("No device let this one in within 10 minutes. Ask again, or use the recovery key."))
                    .foregroundStyle(Dusk.badText)
            }
            Button(pairing == .waiting || isCompare ? tr("Cancel") : tr("Done")) {
                app.core?.cancelJoin()
                app.refreshSync()
            }
            .buttonStyle(.bordered)
            Spacer()
        }
        .multilineTextAlignment(.center)
        .padding(24)
        .foregroundStyle(Dusk.text)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Dusk.page.ignoresSafeArea())
    }

    private var isCompare: Bool {
        if case .compare = pairing { return true }
        return false
    }
}

/// Choosing a place, connecting, and joining what is there; while this
/// phone asks to join, how that goes.
private struct SetUpSyncView: View {
    @EnvironmentObject private var app: AppModel
    let pairing: Pairing?
    /// Told the new vault's recovery key, once it is at the place.
    let onStarted: (String) -> Void

    enum Kind: String, CaseIterable, Identifiable {
        case icloud = "iCloud", googleDrive = "Drive", oneDrive = "OneDrive", dropbox = "Dropbox", server = "Server", webdav = "WebDAV", s3 = "S3", git = "Git", folder = "Folder"
        var id: String { rawValue }
    }

    // `-syncKind Git` at launch (debug builds) starts on that kind.
    @State private var kind: Kind = Kind(rawValue: UserDefaults.standard.string(forKey: "syncKind") ?? "") ?? .icloud
    @Environment(\.webAuthenticationSession) private var webAuthenticationSession
    /// Signed in to another Google account than this vault's before: to confirm.
    @State private var anotherAccount: GoogleSignedIn?
    /// Signed in to another Microsoft account than this vault's before: to confirm.
    @State private var anotherMicrosoft: MicrosoftSignedIn?
    /// Signed in to another Dropbox account than this vault's before: to confirm.
    @State private var anotherDropbox: DropboxSignedIn?
    @State private var url = ""
    /// A shellwing server's address.
    @State private var server = ""
    @State private var user = ""
    @State private var password = ""
    @State private var endpoint = ""
    @State private var region = ""
    @State private var bucket = ""
    @State private var prefix = ""
    @State private var accessKey = ""
    @State private var secretKey = ""
    @State private var folder: String?
    @State private var repository = ""
    @State private var branch = ""
    @State private var token = ""
    @State private var tokenUser = ""
    @State private var picking = false
    @State private var busy = false
    @State private var problem: String?
    /// Another device's vault was there: how to join it.
    @State private var other: (place: Place, passphrase: Bool)?
    @State private var joinKey = ""
    @State private var joinPassphrase = ""
    /// Starting over where another device's vault is: to confirm.
    @State private var startingOver: Place?

    var body: some View {
        if let pairing {
            PairingView(pairing: pairing)
        } else {
            form
        }
    }

    private var form: some View {
        Form {
            if let other {
                joinSection(other.place, passphrase: other.passphrase)
            } else {
                placeSection
            }
            if let problem {
                Text(problem).foregroundStyle(Dusk.badText).listRowBackground(Dusk.badBg)
            }
        }
        .scrollContentBackground(.hidden)
        .background(Dusk.panel.ignoresSafeArea())
        .textInputAutocapitalization(.never)
        .autocorrectionDisabled()
        .disabled(busy)
        .overlay { if busy { ProgressView() } }
        .confirmationDialog(
            tr("Delete the vault at {place}?", ["place": startingOver.map(Self.placeName) ?? ""]),
            isPresented: Binding(
                get: { startingOver != nil },
                set: { if !$0 { startingOver = nil } }
            ),
            titleVisibility: .visible,
            presenting: startingOver
        ) { place in
            Button(tr("Delete and start over"), role: .destructive) { startOver(place) }
            Button(tr("Cancel"), role: .cancel) {}
        } message: { _ in
            Text(tr("It is deleted for every device. The devices that sync there stop syncing, and join the vault from here again. What each device holds stays on it."))
        }
        .confirmationDialog(
            tr("This vault synced with another Google account here"),
            isPresented: Binding(
                get: { anotherAccount != nil },
                set: { if !$0 { anotherAccount = nil } }
            ),
            titleVisibility: .visible,
            presenting: anotherAccount
        ) { signed in
            Button(tr("Use {account}", ["account": signed.account.email])) { connect(signed) }
            Button(tr("Cancel"), role: .cancel) {}
        } message: { signed in
            Text(tr(
                "Your devices sync through one Google account's Drive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.",
                ["account": signed.account.email]
            ))
        }
        .confirmationDialog(
            tr("This vault synced with another Microsoft account here"),
            isPresented: Binding(
                get: { anotherMicrosoft != nil },
                set: { if !$0 { anotherMicrosoft = nil } }
            ),
            titleVisibility: .visible,
            presenting: anotherMicrosoft
        ) { signed in
            Button(tr("Use {account}", ["account": signed.account.email])) { connect(signed) }
            Button(tr("Cancel"), role: .cancel) {}
        } message: { signed in
            Text(tr(
                "Your devices sync through one Microsoft account's OneDrive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.",
                ["account": signed.account.email]
            ))
        }
        .confirmationDialog(
            tr("This vault synced with another Dropbox account here"),
            isPresented: Binding(
                get: { anotherDropbox != nil },
                set: { if !$0 { anotherDropbox = nil } }
            ),
            titleVisibility: .visible,
            presenting: anotherDropbox
        ) { signed in
            Button(tr("Use {account}", ["account": signed.account.email])) { connect(signed) }
            Button(tr("Cancel"), role: .cancel) {}
        } message: { signed in
            Text(tr(
                "Your devices sync through one Dropbox account. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.",
                ["account": signed.account.email]
            ))
        }
        .fileImporter(isPresented: $picking, allowedContentTypes: [.folder]) { result in
            switch result {
            case .success(let url):
                do { folder = try SyncFolder.keep(url) } catch { problem = "\(error)" }
            case .failure(let e):
                problem = e.localizedDescription
            }
        }
    }

    @ViewBuilder
    private var placeSection: some View {
        Section {
            // A menu: eight places do not fit a phone's width side by side.
            Picker(tr("Where"), selection: $kind) {
                ForEach(Kind.allCases) { Text(Self.label($0)).tag($0) }
            }
            .pickerStyle(.menu)
            switch kind {
            case .server:
                TextField("https://shellwing.example.com", text: $server)
                    .keyboardType(.URL)
            case .webdav:
                TextField("https://cloud.example.com/remote.php/dav/files/me/shellwing", text: $url)
                    .keyboardType(.URL)
                TextField(tr("User"), text: $user)
                SecureField(tr("Password or app password"), text: $password)
            case .s3:
                TextField(tr("Endpoint: https://s3.eu-west-1.amazonaws.com"), text: $endpoint).keyboardType(.URL)
                TextField(tr("Region (empty: auto)"), text: $region)
                TextField(tr("Bucket"), text: $bucket)
                TextField(tr("Folder in the bucket (optional)"), text: $prefix)
                TextField(tr("Access key"), text: $accessKey)
                SecureField(tr("Secret key"), text: $secretKey)
            case .git:
                TextField("https://github.com/you/vault.git", text: $repository)
                    .keyboardType(.URL)
                TextField(tr("Branch"), text: $branch)
                SecureField(tr("Token"), text: $token)
                TextField(tr("The token's user"), text: $tokenUser)
            case .folder:
                Button(folder == nil ? tr("Choose a folder…") : tr("Choose another folder…")) { picking = true }
                if let folder {
                    Text(folder).font(.system(size: 12, design: .monospaced)).foregroundStyle(Dusk.muted)
                }
            case .googleDrive, .oneDrive, .dropbox, .icloud:
                EmptyView()
            }
            if kind == .icloud {
                Button(tr("Use iCloud")) { useICloud() }
            } else if kind == .googleDrive {
                Button(tr("Sign in with Google")) { signInWithGoogle() }
            } else if kind == .oneDrive {
                Button(tr("Sign in with Microsoft")) { signInWithMicrosoft() }
            } else if kind == .dropbox {
                Button(tr("Sign in with Dropbox")) { signInWithDropbox() }
            } else if kind == .server {
                Button(tr("Sign in")) { signInToServer() }
                    .disabled(!ready)
            } else {
                Button(tr("Connect")) { connect() }
                    .disabled(!ready)
            }
        } header: {
            SectionHeading(text: tr("Sync the vault"))
        } footer: {
            Text(footer).foregroundStyle(Dusk.muted)
        }
        .listRowBackground(Dusk.surface)
    }

    @ViewBuilder
    private func joinSection(_ place: Place, passphrase: Bool) -> some View {
        Section {
            Text(tr("Another device's vault is there. Join it to get its hosts, keys, passwords and snippets on this phone."))
                .foregroundStyle(Dusk.label)
            Button(tr("Pair with a device that syncs there")) {
                app.core?.askToJoin(place: place)
                app.refreshSync()
            }
        } header: {
            SectionHeading(text: tr("Join"))
        }
        .listRowBackground(Dusk.surface)
        Section {
            TextField(tr("XXXX-XXXX-…, 13 groups of 4"), text: $joinKey)
                .font(.system(.body, design: .monospaced))
            Button(tr("Join with the recovery key")) {
                run { try $0.joinWithRecoveryKey(place: place, key: joinKey) }
            }
            .disabled(joinKey.count < 20)
        } header: {
            SectionHeading(text: tr("Recovery key"))
        }
        .listRowBackground(Dusk.surface)
        if passphrase {
            Section {
                SecureField(tr("The passphrase set on the other device"), text: $joinPassphrase)
                Button(tr("Join with the passphrase")) {
                    run { try $0.joinWithPassphrase(place: place, passphrase: joinPassphrase) }
                }
                .disabled(joinPassphrase.isEmpty)
            } header: {
                SectionHeading(text: tr("Passphrase"))
            }
            .listRowBackground(Dusk.surface)
        }
        // Not wanted: what is there removed, for every device. Drive's
        // folder and iCloud's zone are hidden, OneDrive's and Dropbox's
        // folders are the app's own, and a server's files are reached only
        // through the app, so the app does it; elsewhere it is said how.
        Section {
            if Self.hidden(place) {
                Text(tr("Delete the vault there, for every device, and sync this one instead."))
                    .foregroundStyle(Dusk.label)
                Button(tr("Start over here"), role: .destructive) { startingOver = place }
            } else {
                Text(tr("Stop syncing on the devices that sync there, delete the shellwing folder there, then connect again."))
                    .foregroundStyle(Dusk.label)
            }
        } header: {
            SectionHeading(text: tr("To start over instead"))
        }
        .listRowBackground(Dusk.surface)
    }

    /// A place the person cannot open themselves: the app removes what is
    /// there.
    private static func hidden(_ place: Place) -> Bool {
        switch place {
        // A server's files are reached only through the app.
        case .googleDrive, .iCloud, .oneDrive, .dropbox, .server: return true
        default: return false
        }
    }

    /// A kind's name in the picker, as the desktop names it.
    private static func label(_ kind: Kind) -> String {
        switch kind {
        case .icloud: return "iCloud"
        case .googleDrive: return "Google Drive"
        case .oneDrive: return "OneDrive"
        case .dropbox: return "Dropbox"
        case .server: return tr("shellwing server")
        case .webdav: return "WebDAV"
        case .s3: return tr("S3-compatible")
        case .git: return "Git"
        case .folder: return tr("A folder")
        }
    }

    /// How a place is named in a question: the Google account, or its address.
    private static func placeName(_ place: Place) -> String {
        switch place {
        case .iCloud: return "iCloud"
        case .googleDrive(let account, _): return "\(account) (Google Drive)"
        case .oneDrive(let account, _): return "\(account) (OneDrive)"
        case .dropbox(let account, _): return "\(account) (Dropbox)"
        case .webDav(let url, _): return url
        case .s3(_, _, let bucket, _, _): return bucket
        case .git(let url, _, _): return url
        case .folder(let path): return path
        case .server(let url): return url
        }
    }

    /// Removes another device's vault at `place`, for every device, and
    /// starts this one there.
    private func startOver(_ place: Place) {
        busy = true
        problem = nil
        let core = app.core
        Task.detached {
            do {
                guard let core else { throw MobileError.Failed(tr("shellwing did not start.")) }
                let key = try core.startOver(place: place)
                await MainActor.run {
                    busy = false
                    other = nil
                    onStarted(key)
                    app.refreshSync()
                }
            } catch {
                await MainActor.run {
                    busy = false
                    problem = "\(error)"
                }
            }
        }
    }

    private var footer: String {
        switch kind {
        case .icloud:
            return tr("shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. On Windows, Linux and Android, use Google Drive.")
        case .googleDrive:
            return tr("A hidden folder of shellwing's own in your Google account's Drive: every device signs in with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.")
        case .server:
            return tr("A shellwing server your company or you run: you sign in in the browser. It keeps your data encrypted and never has your keys.")
        case .oneDrive:
            return tr("A folder of shellwing's own in your OneDrive, Apps › shellwing: you sign in in the browser, on each device with the same Microsoft account. shellwing sees nothing else in your OneDrive, and what it keeps there is encrypted.")
                + "\n\n" + tr("A personal Microsoft account; work and school accounts are not supported yet.")
        case .dropbox:
            return tr("A folder of shellwing's own in your Dropbox, Apps › shellwing: you sign in in the browser, on each device with the same Dropbox account. shellwing sees nothing else in your Dropbox, and what it keeps there is encrypted.")
        case .folder: return tr("A folder another device syncs in too, such as shellwing's in iCloud Drive.")
        case .git:
            return tr("A private repository on GitHub, GitLab, Gitea or your own server, by its https:// address, with a token that may push there (on GitHub, a fine-grained token with Contents: read and write). Each change is a commit. The token is kept in this phone's vault.")
        default: return tr("The password is kept in this phone's vault, never in the place.")
        }
    }

    private var ready: Bool {
        switch kind {
        case .googleDrive, .oneDrive, .dropbox, .icloud: return true
        case .server: return !server.trimmingCharacters(in: .whitespaces).isEmpty
        case .webdav: return !url.isEmpty
        case .git: return repository.hasPrefix("https://") && !token.isEmpty
        case .s3: return !endpoint.isEmpty && !bucket.isEmpty && !accessKey.isEmpty && !secretKey.isEmpty
        case .folder: return folder != nil
        }
    }

    private var place: (Place, String?) {
        switch kind {
        case .webdav:
            return (.webDav(url: url.trimmingCharacters(in: .whitespaces), user: user), password.isEmpty ? nil : password)
        case .s3:
            return (.s3(endpoint: endpoint, region: region, bucket: bucket, prefix: prefix, accessKey: accessKey), secretKey)
        case .git:
            let trim = { (s: String) in s.trimmingCharacters(in: .whitespaces) }
            return (.git(url: trim(repository), branch: trim(branch), user: trim(tokenUser)), token)
        case .folder:
            return (.folder(path: folder ?? ""), nil)
        case .googleDrive:
            // Whose Drive is known once signed in.
            return (.googleDrive(account: "", accountId: ""), nil)
        case .oneDrive:
            // Whose OneDrive is known once signed in.
            return (.oneDrive(account: "", accountId: ""), nil)
        case .dropbox:
            // Whose Dropbox is known once signed in.
            return (.dropbox(account: "", accountId: ""), nil)
        case .icloud:
            // Whose iCloud is asked when connecting.
            return (.iCloud(accountId: ""), nil)
        case .server:
            // Signed in to first: the address as checked, and the token.
            return (.server(url: server.trimmingCharacters(in: .whitespaces)), nil)
        }
    }

    /// Connects to the app's zone in the iCloud this device is signed in
    /// to: whose it is, asked first, is the place.
    private func useICloud() {
        problem = nil
        busy = true
        let core = app.core
        Task {
            do {
                guard let core else { throw MobileError.Failed(tr("shellwing did not start.")) }
                let account = try await Task.detached { try core.icloudAccount() }.value
                busy = false
                connect(.iCloud(accountId: account), secret: nil)
            } catch {
                busy = false
                problem = "\(error)"
            }
        }
    }

    /// Signs in to Google in the browser sheet, then connects to the
    /// account's Drive (asked first if it is not this vault's of before).
    private func signInWithGoogle() {
        problem = nil
        let signIn: GoogleSignIn
        do {
            signIn = try GoogleSignIn()
        } catch {
            problem = "\(error)"
            return
        }
        guard let url = URL(string: signIn.url()) else { return }
        busy = true
        let core = app.core
        Task {
            do {
                let back = try await webAuthenticationSession.authenticate(
                    using: url,
                    callbackURLScheme: signIn.scheme(),
                    preferredBrowserSession: .shared
                )
                let signed = try await Task.detached { try signIn.finish(callback: back.absoluteString) }.value
                let before = core?.googleAccountBefore()
                busy = false
                if let before, before != signed.account.id {
                    anotherAccount = signed
                } else {
                    connect(signed)
                }
            } catch let e as ASWebAuthenticationSessionError where e.code == .canceledLogin {
                busy = false
            } catch {
                busy = false
                problem = "\(error)"
            }
        }
    }

    /// Signs in to Microsoft in the browser sheet, then connects to the
    /// account's OneDrive (asked first if it is not this vault's of before).
    private func signInWithMicrosoft() {
        problem = nil
        let signIn: MicrosoftSignIn
        do {
            signIn = try MicrosoftSignIn()
        } catch {
            problem = "\(error)"
            return
        }
        guard let url = URL(string: signIn.url()) else { return }
        busy = true
        let core = app.core
        Task {
            do {
                let back = try await webAuthenticationSession.authenticate(
                    using: url,
                    callbackURLScheme: signIn.scheme(),
                    preferredBrowserSession: .shared
                )
                let signed = try await Task.detached { try signIn.finish(address: back.absoluteString) }.value
                let before = core?.microsoftAccountBefore()
                busy = false
                if let before, before != signed.account.id {
                    anotherMicrosoft = signed
                } else {
                    connect(signed)
                }
            } catch let e as ASWebAuthenticationSessionError where e.code == .canceledLogin {
                busy = false
            } catch {
                busy = false
                problem = "\(error)"
            }
        }
    }

    /// Signs in to a shellwing server in the browser sheet, where the server
    /// signs the person in its own way and they allow this phone; then
    /// syncs there, the phone's token the place's secret.
    private func signInToServer() {
        problem = nil
        let signIn: ServerSignIn
        do {
            signIn = try ServerSignIn(address: server, device: UIDevice.current.name)
        } catch {
            problem = "\(error)"
            return
        }
        guard let url = URL(string: signIn.url()) else { return }
        busy = true
        Task {
            do {
                let back = try await webAuthenticationSession.authenticate(
                    using: url,
                    callbackURLScheme: signIn.scheme(),
                    preferredBrowserSession: .shared
                )
                let signed = try await Task.detached { try signIn.finish(address: back.absoluteString) }.value
                busy = false
                connect(.server(url: signed.url), secret: signed.refreshToken)
            } catch let e as ASWebAuthenticationSessionError where e.code == .canceledLogin {
                busy = false
            } catch {
                busy = false
                problem = "\(error)"
            }
        }
    }

    /// Signs in to Dropbox in the browser sheet, then connects to the
    /// account's app folder (asked first if it is not this vault's of
    /// before). Dropbox asks to allow the app at every sign-in.
    private func signInWithDropbox() {
        problem = nil
        let signIn: DropboxSignIn
        do {
            signIn = try DropboxSignIn()
        } catch {
            problem = "\(error)"
            return
        }
        guard let url = URL(string: signIn.url()) else { return }
        busy = true
        let core = app.core
        Task {
            do {
                let back = try await webAuthenticationSession.authenticate(
                    using: url,
                    callbackURLScheme: signIn.scheme(),
                    preferredBrowserSession: .shared
                )
                let signed = try await Task.detached { try signIn.finish(address: back.absoluteString) }.value
                let before = core?.dropboxAccountBefore()
                busy = false
                if let before, before != signed.account.id {
                    anotherDropbox = signed
                } else {
                    connect(signed)
                }
            } catch let e as ASWebAuthenticationSessionError where e.code == .canceledLogin {
                busy = false
            } catch {
                busy = false
                problem = "\(error)"
            }
        }
    }

    private func connect(_ signed: DropboxSignedIn) {
        connect(.dropbox(account: signed.account.email, accountId: signed.account.id), secret: signed.refreshToken)
    }

    private func connect(_ signed: MicrosoftSignedIn) {
        connect(.oneDrive(account: signed.account.email, accountId: signed.account.id), secret: signed.refreshToken)
    }

    private func connect(_ signed: GoogleSignedIn) {
        connect(.googleDrive(account: signed.account.email, accountId: signed.account.id), secret: signed.refreshToken)
    }

    private func connect() {
        let (p, secret) = place
        connect(p, secret: secret)
    }

    private func connect(_ p: Place, secret: String?) {
        busy = true
        problem = nil
        let core = app.core
        Task.detached {
            do {
                guard let core else { throw MobileError.Failed(tr("shellwing did not start.")) }
                let found = try core.connectSync(place: p, secret: secret)
                await MainActor.run {
                    busy = false
                    switch found {
                    case .started(let key): onStarted(key)
                    case .other(let passphrase): other = (p, passphrase)
                    }
                    app.refreshSync()
                }
            } catch {
                await MainActor.run {
                    busy = false
                    problem = "\(error)"
                }
            }
        }
    }

    /// A join that reaches the place: off the main thread.
    private func run(_ join: @escaping @Sendable (Shellwing) throws -> Void) {
        busy = true
        problem = nil
        let core = app.core
        Task.detached {
            do {
                guard let core else { throw MobileError.Failed(tr("shellwing did not start.")) }
                try join(core)
                await MainActor.run {
                    busy = false
                    app.refreshSync()
                }
            } catch {
                await MainActor.run {
                    busy = false
                    problem = "\(error)"
                }
            }
        }
    }
}

/// The sync at a glance, in the host list's toolbar as the design has it:
/// a cloud green when synced, turning while it syncs, amber when a device
/// asks to join, red when it cannot sync, crossed out when off. A tap opens
/// Sync; held, Sync now.
struct SyncButton: View {
    @EnvironmentObject private var app: AppModel
    @State private var open = false

    var body: some View {
        Button { open = true } label: {
            Image(systemName: look.symbol)
                .foregroundStyle(look.color)
                .symbolEffect(.pulse, isActive: app.sync?.syncing == true)
        }
        .accessibilityLabel(look.said)
        .contextMenu {
            if app.sync?.place != nil {
                Button(tr("Sync now"), systemImage: "arrow.triangle.2.circlepath") { app.core?.syncNow() }
            }
            Button(tr("Sync"), systemImage: "icloud") { open = true }
        }
        .sheet(isPresented: $open) {
            NavigationStack {
                SyncView()
                    .toolbar {
                        ToolbarItem(placement: .confirmationAction) { Button(tr("Done")) { open = false } }
                    }
            }
            .environmentObject(app)
            .preferredColorScheme(.dark)
        }
    }

    private var look: (symbol: String, color: Color, said: String) {
        guard let s = app.sync, s.place != nil else {
            return ("icloud.slash", Dusk.muted, tr("Not synced"))
        }
        if let r = s.requests.first {
            return ("person.crop.circle.badge.plus", Dusk.amber, tr("{device} asks to join", ["device": r.device]))
        }
        if let e = s.error {
            return ("exclamationmark.icloud", Dusk.bad, tr("Cannot sync: {e}", ["e": e]))
        }
        if s.syncing {
            return ("arrow.triangle.2.circlepath.icloud", Dusk.accent, tr("Syncing…"))
        }
        guard let last = s.last else {
            return ("icloud", Dusk.soft, tr("Not synced"))
        }
        let when = RelativeDateTimeFormatter()
        when.locale = Locale(identifier: app.language)
        let ago = when.localizedString(for: Date(timeIntervalSince1970: TimeInterval(last)), relativeTo: Date())
        return ("checkmark.icloud", Dusk.ok, tr("Synced · {when}", ["when": ago]))
    }
}
