import SwiftUI

struct KeyboardHelpView: View {
    private struct Shortcut: Identifiable {
        let keys: [String]
        let action: String
        var id: String { action }
    }

    @AppStorage(VimNavigation.key) private var vimNavigation = VimNavigation.defaultValue

    private func keys(_ key: String, vim: String) -> [String] {
        vimNavigation ? [key, vim] : [key]
    }

    private var sections: [(title: String, shortcuts: [Shortcut])] { [
        ("List", [
            Shortcut(keys: keys("↓", vim: "j"), action: "Next item"),
            Shortcut(keys: keys("↑", vim: "k"), action: "Previous item"),
            Shortcut(keys: keys("→", vim: "l") + ["↩"], action: "Open item"),
            Shortcut(keys: ["↵"], action: "Copy item"),
            Shortcut(keys: ["esc"], action: "Clear selection"),
            Shortcut(keys: ["/", "a–z", "0–9"], action: "Search"),
        ]),
        ("Search", [
            Shortcut(keys: ["⇥", "↓"], action: "Go to first result"),
            Shortcut(keys: ["⇧⇥", "↑"], action: "Back to search (↑ from the first item)"),
        ]),
        ("Detail", [
            Shortcut(keys: keys("←", vim: "h"), action: "Back to the list"),
            Shortcut(keys: ["↵"], action: "Copy item"),
        ]),
        ("App", [
            Shortcut(keys: ["⌘,"], action: "Settings"),
        ]),
    ] }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Keyboard Shortcuts")
                .font(.headline)

            Grid(alignment: .leading, horizontalSpacing: 16, verticalSpacing: 6) {
                ForEach(sections, id: \.title) { section in
                    GridRow {
                        Text(section.title)
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.secondary)
                            .gridCellColumns(2)
                            .padding(.top, 4)
                    }
                    ForEach(section.shortcuts) { shortcut in
                        GridRow {
                            HStack(spacing: 4) {
                                ForEach(shortcut.keys, id: \.self, content: KeyCap.init)
                            }
                            Text(shortcut.action)
                        }
                    }
                }
            }

            Text(vimNavigation
                 ? "j, k and l don't start a search; use / first.\nRight-click an item to mark it as secret."
                 : "Right-click an item to mark it as secret.")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
        .fixedSize()
    }
}

private struct KeyCap: View {
    let key: String

    init(_ key: String) {
        self.key = key
    }

    var body: some View {
        Text(key)
            .font(.callout.monospaced())
            .padding(.horizontal, 6)
            .padding(.vertical, 2)
            .frame(minWidth: 22)
            .background(.quaternary, in: .rect(cornerRadius: 4))
    }
}

#if DEBUG
#Preview {
    KeyboardHelpView()
}
#endif
