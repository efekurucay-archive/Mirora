import SwiftUI

struct DreamFilterChips: View {
    let dreams: [Dream]
    @Binding var selected: String?

    private var filters: [String] {
        var items = ["Tümü"]
        for fw in Framework.allCases {
            items.append(fw.displayName)
        }
        let symbols = Set(dreams.flatMap(\.detectedSymbols))
        for s in symbols.sorted().prefix(5) {
            items.append("#\(s)")
        }
        return items
    }

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Spacing.sm) {
                ForEach(filters, id: \.self) { filter in
                    let isActive = (filter == "Tümü" && selected == nil) || selected == filter
                    Button {
                        selected = filter == "Tümü" ? nil : filter
                    } label: {
                        Text(filter)
                            .font(.mirFootnote)
                            .foregroundStyle(isActive ? .mirParchment : .mirPlum)
                            .padding(.horizontal, Spacing.md)
                            .padding(.vertical, Spacing.sm)
                            .background(
                                isActive ? Color.mirPlum : Color.white.opacity(0.6),
                                in: .capsule
                            )
                    }
                }
            }
        }
    }
}
