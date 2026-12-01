import SwiftUI

struct InsightPullQuote: View {
    let text: String

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("\u{201C}")
                .font(.system(size: 40))
                .foregroundStyle(.mirViolet.opacity(0.3))

            Text(text)
                .font(.mirBodySerif)
                .foregroundStyle(.mirPlum)
                .lineSpacing(6)
        }
        .padding(Spacing.lg)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.mirViolet.opacity(0.06))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.mirViolet.opacity(0.15), lineWidth: 1)
        )
    }
}
