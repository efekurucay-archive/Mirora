import SwiftUI

struct DreamRowCard: View {
    let dream: Dream

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            HStack {
                Text(dream.createdAt.dayMonth.uppercased())
                    .font(.mirCaption)
                    .foregroundStyle(.mirPlum40)
                    .tracking(0.4)

                Spacer()

                if let fw = Framework(rawValue: dream.primaryFramework) {
                    FrameworkBadge(framework: fw, size: .small)
                }
            }

            Text(dream.preview)
                .font(.custom("Fraunces9pt-Regular", size: 16))
                .foregroundStyle(.mirPlum)
                .lineLimit(2)

            if !dream.detectedSymbols.isEmpty {
                HStack(spacing: Spacing.xs) {
                    ForEach(dream.detectedSymbols.prefix(3), id: \.self) { symbol in
                        SymbolChip(symbol: symbol)
                    }
                }
            }
        }
        .padding(Spacing.md)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }
}
