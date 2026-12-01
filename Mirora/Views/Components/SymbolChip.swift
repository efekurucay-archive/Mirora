import SwiftUI

struct SymbolChip: View {
    let symbol: String
    var onTap: (() -> Void)?

    var body: some View {
        Button {
            onTap?()
        } label: {
            Text("#\(symbol)")
                .font(.mirFootnote)
                .foregroundStyle(.mirPlum)
                .padding(.horizontal, Spacing.sm)
                .padding(.vertical, Spacing.xs)
                .background(Color.mirPlum04, in: .capsule)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Sembol: \(symbol)")
    }
}
