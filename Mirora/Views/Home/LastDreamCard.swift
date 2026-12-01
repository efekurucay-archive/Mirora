import SwiftUI

struct LastDreamCard: View {
    let dream: Dream

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            HStack {
                if let fw = Framework(rawValue: dream.primaryFramework) {
                    FrameworkBadge(framework: fw, size: .small)
                }
                Spacer()
                Text(dream.createdAt.dayMonth)
                    .font(.mirFootnote)
                    .foregroundStyle(.mirPlum40)
            }

            Text(dream.preview)
                .font(.custom("Fraunces9pt-Italic", size: 19))
                .foregroundStyle(.mirPlum)
                .lineLimit(3)

            if let interpretation = dream.interpretations.first {
                if let quote = interpretation.pullQuote {
                    Text(quote)
                        .font(.mirFootnote)
                        .foregroundStyle(.mirPlum60)
                        .lineLimit(2)
                }
            }

            if !dream.detectedSymbols.isEmpty {
                HStack(spacing: Spacing.xs) {
                    ForEach(dream.detectedSymbols.prefix(4), id: \.self) { symbol in
                        SymbolChip(symbol: symbol)
                    }
                }
            }
        }
        .padding(Spacing.lg)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 20))
        .shadow(color: .mirPlum08, radius: 10, y: 4)
    }
}
