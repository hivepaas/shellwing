import SwiftUI

/// The app's host icons (`crates/core/src/host_icons.rs`), by id: drawn from
/// the desktop's SVGs (`scripts/host_icons_xcassets.sh`), their colors those
/// that read on a tile's dark ground.
enum HostIcons {
    /// A tile's ground, uncolored: Dusk.button.
    static let ground: UInt32 = 0x2f3641
    static let all: [HostIconRow] = hostIcons(ground: ground)
    static let byId: [String: HostIconRow] = Dictionary(all.map { ($0.id, $0) }, uniquingKeysWith: { a, _ in a })

    static func image(_ id: String) -> String { "hosticon-\(id)" }

    /// What a search finds: by id or by what it is called.
    static func matching(_ query: String) -> [HostIconRow] {
        let q = query.trimmingCharacters(in: .whitespaces).lowercased()
        guard !q.isEmpty else { return all }
        return all.filter { $0.id.contains(q) || $0.label.lowercased().contains(q) }
    }
}

/// A host's tile, as the desktop's host list draws it: its icon, else its
/// initials, on its color if it has one; a mark keeps its own color where
/// that reads.
struct HostTile: View {
    let name: String
    /// An id of [`HostIcons`]; nil: the initials.
    let icon: String?
    /// The host's color, else its group's: `0xrrggbb`.
    let color: UInt32?
    var size: CGFloat = 36
    /// Chosen, in a picker.
    var ring = false

    var body: some View {
        let scale = size / 36
        let shape = RoundedRectangle(cornerRadius: (10 * scale).rounded(), style: .continuous)
        shape
            .fill(color.map { Color(hex: $0).opacity(0.18) } ?? Dusk.button)
            .overlay { face(scale: scale) }
            .overlay { if ring { shape.stroke(Dusk.accent, lineWidth: 2) } }
            .frame(width: size, height: size)
    }

    private var fg: Color { color.map { Color(hex: $0) } ?? Dusk.soft }

    @ViewBuilder
    private func face(scale: CGFloat) -> some View {
        let row = icon.flatMap { HostIcons.byId[$0] }
        let own = row?.color.map { Color(hex: $0) } ?? fg
        if let row, let text = row.text {
            // A provider's name, set in bold: two letters as large as
            // initials, three a little smaller.
            Text(text)
                .font(.system(size: max((text.count > 2 ? 12.5 : 14) * scale, 7.5), weight: .bold))
                .foregroundStyle(own)
                .lineLimit(1)
        } else if let row, UIImage(named: HostIcons.image(row.id)) != nil {
            Image(HostIcons.image(row.id))
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: (24 * scale).rounded(), height: (24 * scale).rounded())
                .foregroundStyle(own)
        } else {
            Text(hostInitials(name: name))
                .font(.system(size: max(13 * scale, 9.5), weight: .semibold))
                .foregroundStyle(fg)
        }
    }
}

/// The host's icon in its editor: the one chosen, else the system it was
/// seen running; Change opens the app's set.
struct HostIconField: View {
    @EnvironmentObject private var app: AppModel
    @Binding var icon: String?
    let name: String
    /// What opens it: the system it was seen running is kept by this.
    let spec: String
    let color: UInt32?
    @State private var choosing = false

    var body: some View {
        let seen = app.core?.systemSeen(spec: spec)
        let seenIcon = seen?.system.flatMap { HostIcons.byId[$0] }
        let chosen = icon.flatMap { HostIcons.byId[$0] }
        let (title, note): (String, String) = {
            if let chosen {
                return (chosen.label, tr("Chosen here: the host is not asked which system it runs."))
            } else if let seenIcon {
                return (tr("Automatic: {system}", ["system": seenIcon.label]),
                        tr("Seen on the host, which is asked again at most once a day."))
            } else if seen != nil {
                return (tr("Automatic"),
                        tr("The host would not say which system it runs. It is asked again at most once a day."))
            } else {
                return (tr("Automatic"), tr("Shows the system the host runs, once it has connected."))
            }
        }()
        Button { choosing = true } label: {
            HStack(spacing: 12) {
                HostTile(name: name, icon: chosen?.id ?? seenIcon?.id, color: color)
                VStack(alignment: .leading, spacing: 2) {
                    Text(title).foregroundStyle(Dusk.text)
                    Text(note).font(.system(size: 12)).foregroundStyle(Dusk.muted)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer(minLength: 4)
                Text(tr("Change")).foregroundStyle(Dusk.accent)
            }
        }
        .sheet(isPresented: $choosing) {
            HostIconPicker(icon: $icon, name: name, color: color)
        }
    }
}

/// The app's icons, systems' then providers' then themes', narrowed by what
/// is typed; Automatic leaves the tile to the system the host runs.
struct HostIconPicker: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var icon: String?
    let name: String
    let color: UInt32?
    @State private var query = ""

    var body: some View {
        NavigationStack {
            ScrollView {
                let shown = HostIcons.matching(query)
                VStack(alignment: .leading, spacing: 14) {
                    Button {
                        icon = nil
                        dismiss()
                    } label: {
                        HStack {
                            Text(tr("Automatic")).foregroundStyle(Dusk.text)
                            Spacer()
                            if icon == nil { Image(systemName: "checkmark").foregroundStyle(Dusk.accent) }
                        }
                        .padding(.horizontal, 14)
                        .frame(height: 44)
                        .background(icon == nil ? Dusk.selected : Dusk.surface, in: RoundedRectangle(cornerRadius: 10))
                    }
                    ForEach([(IconSet.system, tr("Systems")), (.cloud, tr("Cloud")), (.theme, tr("Themes"))], id: \.0) { set, title in
                        let icons = shown.filter { $0.set == set }
                        if !icons.isEmpty {
                            Text(title)
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundStyle(Dusk.label)
                            LazyVGrid(columns: [GridItem(.adaptive(minimum: 72), spacing: 4)], spacing: 6) {
                                ForEach(icons, id: \.id) { i in cell(i) }
                            }
                        }
                    }
                    if shown.isEmpty {
                        Text(tr("No icon matches.")).foregroundStyle(Dusk.muted)
                    }
                }
                .padding(16)
            }
            .background(Dusk.page.ignoresSafeArea())
            .searchable(text: $query, placement: .navigationBarDrawer(displayMode: .always), prompt: tr("Search icons"))
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
            .navigationTitle(tr("Icon"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { Button(tr("Done")) { dismiss() } }
        }
        .presentationDetents([.medium, .large])
        .preferredColorScheme(.dark)
    }

    private func cell(_ i: HostIconRow) -> some View {
        let on = icon == i.id
        return Button {
            icon = i.id
            dismiss()
        } label: {
            VStack(spacing: 5) {
                HostTile(name: name, icon: i.id, color: color, ring: on)
                Text(i.label)
                    .font(.system(size: 11))
                    .foregroundStyle(Dusk.soft)
                    .lineLimit(1)
                    .truncationMode(.tail)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 6)
            .background(on ? Dusk.selected : .clear, in: RoundedRectangle(cornerRadius: 8))
        }
        .accessibilityLabel(i.label)
    }
}
