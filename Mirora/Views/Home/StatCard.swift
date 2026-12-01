import SwiftUI

struct StatCard: View {
    let title: String
    let value: String

    var body: some View {
        VStack(spacing: Spacing.xs) {
            Text(title)
                .font(.mirCaption)
                .foregroundStyle(.mirPlum40)
            Text(value)
                .font(.mirFootnote)
                .fontWeight(.medium)
                .foregroundStyle(.mirPlum)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, Spacing.md)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 14))
    }
}
