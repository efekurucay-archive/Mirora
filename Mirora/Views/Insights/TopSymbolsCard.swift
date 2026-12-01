import SwiftUI

struct TopSymbolsCard: View {
    let symbols: [(name: String, count: Int)]

    private var maxCount: Int { symbols.map(\.count).max() ?? 1 }

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            Text("EN SIK SEMBOLLER")
                .font(.mirCaption)
                .foregroundStyle(.mirPlum40)
                .tracking(0.6)

            VStack(spacing: Spacing.sm) {
                ForEach(symbols, id: \.name) { symbol in
                    HStack(spacing: Spacing.sm) {
                        Text(symbol.name)
                            .font(.mirSubhead)
                            .foregroundStyle(.mirPlum)
                            .frame(width: 74, alignment: .leading)

                        GeometryReader { geo in
                            RoundedRectangle(cornerRadius: 4)
                                .fill(Color.mirViolet)
                                .frame(width: geo.size.width * CGFloat(symbol.count) / CGFloat(maxCount))
                        }
                        .frame(height: 16)
                        .background(Color.mirPlum04, in: RoundedRectangle(cornerRadius: 4))

                        Text("\(symbol.count)")
                            .font(.mirFootnote)
                            .foregroundStyle(.mirPlum40)
                            .frame(width: 28, alignment: .trailing)
                    }
                }
            }
        }
        .padding(Spacing.lg)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }
}
