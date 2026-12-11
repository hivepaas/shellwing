import SwiftUI

/// Settings › About, as the desktop has it (crates/app/src/settings_view/about.rs):
/// what shellwing is and which build this is, that the App Store keeps it up to
/// date (and where to rate it there), where its code is, and the other apps from the same author.
struct AboutView: View {
    @State private var copied = false

    private static let site = URL(string: "https://shellwing.app")!
    private static let source = URL(string: "https://github.com/hivepaas/shellwing")!
    private static let issues = URL(string: "https://github.com/hivepaas/shellwing/issues/new")!
    private static let releases = URL(string: "https://github.com/hivepaas/shellwing/releases")!
    /// Where the person writes a review in the App Store, when they choose to.
    private static let writeReview = URL(string: "https://apps.apple.com/app/id6845932866?action=write-review")!
    /// The year in the copyright line, as the desktop's.
    private static let year = "2026"
    /// shellwing's own blue, as the desktop's button has it.
    static let blue = Color(hex: 0x0f87c9)

    private var version: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? ""
    }

    private var system: String { "iOS \(UIDevice.current.systemVersion)" }

    /// What a problem report needs to say about this build, as the desktop says it.
    private var versionInfo: String { "shellwing \(version) (\(system) arm64)" }

    var body: some View {
        Form {
            Section {
                identity
            }
            .listRowBackground(Dusk.surface)

            Section {
                VStack(alignment: .leading, spacing: 12) {
                    Text(tr("The App Store keeps shellwing up to date."))
                        .font(.system(size: 15))
                        .foregroundStyle(Dusk.muted)
                    Link(tr("Rate shellwing"), destination: Self.writeReview)
                        .buttonStyle(.bordered)
                        .font(.system(size: 14, weight: .semibold))
                        .accessibilityIdentifier("about-rate")
                }
                .padding(.vertical, 6)
            } header: {
                SectionHeading(text: tr("Updates"))
            }
            .listRowBackground(Dusk.surface)

            Section {
                VStack(alignment: .leading, spacing: 12) {
                    Text(tr("shellwing is free and open source, under the GPL-3.0-or-later license. Read the code, build it yourself, report a problem or send a fix."))
                        .font(.system(size: 15))
                        .foregroundStyle(Dusk.soft)
                        .fixedSize(horizontal: false, vertical: true)
                    FlowLayout(spacing: 8) {
                        Link(tr("Visit shellwing.app"), destination: Self.site)
                            .buttonStyle(.borderedProminent)
                            .tint(Self.blue)
                            .accessibilityIdentifier("about-site")
                        Link("GitHub", destination: Self.source)
                            .buttonStyle(.bordered)
                        Link(tr("Report a problem"), destination: Self.issues)
                            .buttonStyle(.bordered)
                        Link(tr("Release notes"), destination: Self.releases)
                            .buttonStyle(.bordered)
                    }
                    .font(.system(size: 14, weight: .semibold))
                }
                .padding(.vertical, 6)
            } header: {
                SectionHeading(text: tr("Open source"))
            }
            .listRowBackground(Dusk.surface)

            Section {
                ForEach(OtherApp.all) { app in
                    OtherAppCard(app: app)
                }
                HivePaaSCard()
            } header: {
                SectionHeading(text: tr("From the same author"))
            }
            .listRowBackground(Dusk.surface)

            Section {
            } footer: {
                Text(tr("© {year} HivePaaS. The shellwing name and logo are trademarks of HivePaaS.",
                        ["year": Self.year]))
                    .foregroundStyle(Dusk.muted)
            }
        }
        .scrollContentBackground(.hidden)
        .background(Dusk.panel.ignoresSafeArea())
        .navigationTitle(tr("About"))
        .navigationBarTitleDisplayMode(.inline)
    }

    /// The logo, the name, what it is and which build this is.
    private var identity: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 16) {
                ShellwingLogo(size: 64)
                VStack(alignment: .leading, spacing: 2) {
                    Text("shellwing")
                        .font(.system(size: 26, weight: .bold))
                        .foregroundStyle(Dusk.text)
                    Text(tr("Version {version} · {os} {arch}",
                            ["version": version, "os": system, "arch": "arm64"]))
                        .font(.system(size: 13))
                        .foregroundStyle(Dusk.muted)
                        .accessibilityIdentifier("about-version")
                }
            }
            Text(tr("A native SSH client for iPhone, iPad, Android, Linux, macOS and Windows."))
                .font(.system(size: 15))
                .foregroundStyle(Dusk.soft)
                .fixedSize(horizontal: false, vertical: true)
            Button(copied ? tr("Copied") : tr("Copy version info"), systemImage: "doc.on.doc") {
                UIPasteboard.general.string = versionInfo
                copied = true
                Task {
                    try? await Task.sleep(for: .seconds(2))
                    copied = false
                }
            }
            .buttonStyle(.bordered)
            .accessibilityIdentifier("about-copy-version")
        }
        .padding(.vertical, 8)
    }
}

/// shellwing's logo on its pale tile, as the desktop's About draws it.
struct ShellwingLogo: View {
    let size: CGFloat

    var body: some View {
        Image("ShellwingMark").resizable()
            .foregroundStyle(Color(hex: 0x0284c7))
            .frame(width: size * 0.69, height: size * 0.69)
            .frame(width: size, height: size)
            .background(Color(hex: 0xeef1f5), in: .rect(cornerRadius: size * 0.23))
            .overlay(RoundedRectangle(cornerRadius: size * 0.23).stroke(Color(hex: 0xb9c3cf), lineWidth: 2))
            .accessibilityHidden(true)
    }
}

/// Another app from the same author: its icon, name, what it is and does,
/// and where to see it.
private struct OtherApp: Identifiable {
    let id: String
    /// Its icon, in its own colors (the desktop's brands/*.svg).
    let logo: String
    /// How much bigger the icon is drawn than its frame: packwing's has a
    /// margin round its tile (224 of 256), tracewing's none.
    var bleed: CGFloat = 1
    let what: String
    let more: String
    let visit: String
    let site: URL
    let source: URL
    /// Its button's color, as the desktop's.
    let tint: Color

    // Said again each time: in the language in use.
    static var all: [OtherApp] {
        [
            OtherApp(
                id: "tracewing",
                logo: "TracewingLogo",
                what: tr("A native HTTP(S) debugging proxy that keeps up with big sessions."),
                more: tr("See, pause and change every request your apps make: mobile and desktop apps, servers and AI agents."),
                visit: tr("Visit tracewing.app"),
                site: URL(string: "https://tracewing.app")!,
                source: URL(string: "https://github.com/hivepaas/tracewing")!,
                tint: Color(hex: 0x2f55b4)),
            OtherApp(
                id: "packwing",
                logo: "PackwingLogo",
                bleed: 256 / 224,
                what: tr("A file archiver that puts every core to work and opens archives safely."),
                more: tr("ZIP, 7z, RAR, tar and more, on macOS, Windows and Linux."),
                visit: tr("Visit packwing.app"),
                site: URL(string: "https://packwing.app")!,
                source: URL(string: "https://github.com/hivepaas/packwing")!,
                tint: Color(hex: 0x185b42)),
        ]
    }
}

private struct OtherAppCard: View {
    let app: OtherApp

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top, spacing: 14) {
                Image(app.logo).resizable()
                    .frame(width: 52 * app.bleed, height: 52 * app.bleed)
                    .frame(width: 52, height: 52)
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 3) {
                    Text(app.id)
                        .font(.system(size: 18, weight: .bold))
                        .foregroundStyle(Dusk.text)
                    Text(app.what)
                        .font(.system(size: 14))
                        .foregroundStyle(Dusk.soft)
                        .fixedSize(horizontal: false, vertical: true)
                    Text(app.more)
                        .font(.system(size: 13))
                        .foregroundStyle(Dusk.muted)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            HStack(spacing: 8) {
                Link(app.visit, destination: app.site)
                    .buttonStyle(.borderedProminent)
                    .tint(app.tint)
                    .accessibilityIdentifier("about-\(app.id)")
                Link("GitHub", destination: app.source)
                    .buttonStyle(.bordered)
            }
            .font(.system(size: 14, weight: .semibold))
        }
        .padding(.vertical, 8)
        .accessibilityElement(children: .contain)
    }
}

/// HivePaaS, told as the desktop tells it: what it is, where it runs, what it
/// does, and where to see it.
private struct HivePaaSCard: View {
    private static let site = URL(string: "https://hivepaas.com")!
    private static let source = URL(string: "https://github.com/hivepaas/hivepaas")!

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 14) {
                HiveMark()
                    .frame(width: 36, height: 36)
                    .frame(width: 52, height: 52)
                    .background(Color(hex: 0xfbf7f0), in: .rect(cornerRadius: 14))
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 8) {
                        Text("HivePaaS")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundStyle(Dusk.text)
                        Text(tr("Open source · Apache-2.0"))
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundStyle(Dusk.amber)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 2)
                            .overlay(Capsule().stroke(Dusk.amber.opacity(0.6)))
                    }
                    Text(tr("A self-hosted platform for your apps, built on Docker Swarm"))
                        .font(.system(size: 13))
                        .foregroundStyle(Dusk.muted)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            Text(tr("You might also like HivePaaS, from the same author: an open-source, self-hosted alternative to Heroku, Render and Coolify."))
                .font(.system(size: 14))
                .foregroundStyle(Dusk.soft)
                .fixedSize(horizontal: false, vertical: true)
            place("server.rack", tr("On your servers"),
                  tr("Deploy from Git or a Docker image, with domains and automatic TLS, logs, metrics and scaling across a cluster."))
            place("laptopcomputer", tr("On your own computer"),
                  tr("Install it on your own computer in place of Docker Desktop or Portainer, and still get full app management on top."))
            FlowLayout(spacing: 6) {
                ForEach(features, id: \.self) { feature in
                    Text(feature)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(Dusk.soft)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Dusk.chip, in: .capsule)
                }
            }
            HStack(spacing: 8) {
                Link(tr("Visit hivepaas.com"), destination: Self.site)
                    .buttonStyle(.borderedProminent)
                    .tint(Color(hex: 0xf49a12))
                    .foregroundStyle(Color(hex: 0x0b0c10))
                    .accessibilityIdentifier("about-hivepaas")
                Link("GitHub", destination: Self.source)
                    .buttonStyle(.bordered)
            }
            .font(.system(size: 14, weight: .semibold))
        }
        .padding(.vertical, 8)
        .accessibilityElement(children: .contain)
    }

    // Said again each time: in the language in use.
    private var features: [String] {
        [tr("300+ one-click apps"), tr("Deploy on push"), tr("Pull request previews"),
         tr("Automatic TLS"), tr("Live logs and metrics"), tr("Functions")]
    }

    /// Where HivePaaS runs: an icon, a name and what it does there.
    private func place(_ icon: String, _ name: String, _ what: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Label(name, systemImage: icon)
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(Dusk.text)
                .labelStyle(TintedIcon())
            Text(what)
                .font(.system(size: 13))
                .foregroundStyle(Dusk.soft)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.vertical, 10)
        .padding(.horizontal, 12)
        .background(Dusk.page, in: .rect(cornerRadius: 8))
        .overlay(RoundedRectangle(cornerRadius: 8).stroke(Dusk.line))
    }

    /// A label whose icon is in HivePaaS's amber.
    private struct TintedIcon: LabelStyle {
        func makeBody(configuration: Configuration) -> some View {
            HStack(spacing: 8) {
                configuration.icon.foregroundStyle(Dusk.amber)
                configuration.title
            }
        }
    }
}

/// HivePaaS's mark: seven cells of a hive in its brown and amber, as the
/// desktop draws it.
private struct HiveMark: View {
    private static let brown = Color(hex: 0x543d2b)
    private static let amber = Color(hex: 0xf59e0b)
    /// Centers in the mark's 36-unit box.
    private static let cells: [(CGFloat, CGFloat, Bool)] = [
        (12.98, 9.30, true), (23.02, 9.30, false),
        (7.95, 18.0, true), (18.0, 18.0, false), (28.05, 18.0, false),
        (12.98, 26.70, true), (23.02, 26.70, false),
    ]

    var body: some View {
        Canvas { context, size in
            let unit = size.width / 36
            for (x, y, brown) in Self.cells {
                let r = 4.3 * unit
                let rect = CGRect(x: x * unit - r, y: y * unit - r, width: 2 * r, height: 2 * r)
                context.fill(Path(ellipseIn: rect), with: .color(brown ? Self.brown : Self.amber))
            }
        }
    }
}

/// Views side by side, wrapped onto the next line where they do not fit.
struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let width = proposal.width ?? .infinity
        let rows = arrange(subviews, width: width)
        let height = rows.last.map { $0.y + $0.height } ?? 0
        let used = rows.map(\.width).max() ?? 0
        return CGSize(width: proposal.width ?? used, height: height)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        for row in arrange(subviews, width: bounds.width) {
            var x = bounds.minX
            for index in row.items {
                let size = subviews[index].sizeThatFits(.unspecified)
                subviews[index].place(at: CGPoint(x: x, y: bounds.minY + row.y), proposal: ProposedViewSize(size))
                x += size.width + spacing
            }
        }
    }

    private struct Row {
        var items: [Int] = []
        var y: CGFloat = 0
        var width: CGFloat = 0
        var height: CGFloat = 0
    }

    private func arrange(_ subviews: Subviews, width: CGFloat) -> [Row] {
        var rows: [Row] = []
        var row = Row()
        for index in subviews.indices {
            let size = subviews[index].sizeThatFits(.unspecified)
            let needed = row.items.isEmpty ? size.width : row.width + spacing + size.width
            if needed > width, !row.items.isEmpty {
                let next = row.y + row.height + spacing
                rows.append(row)
                row = Row(y: next)
            }
            row.width = row.items.isEmpty ? size.width : row.width + spacing + size.width
            row.height = max(row.height, size.height)
            row.items.append(index)
        }
        if !row.items.isEmpty { rows.append(row) }
        return rows
    }
}
