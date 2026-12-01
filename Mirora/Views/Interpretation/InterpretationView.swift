import SwiftUI

struct InterpretationView: View {
    let dreamText: String
    let result: InterpretationResult
    let framework: Framework

    @Environment(\.dismiss) private var dismiss
    @State private var showSymbolSheet: String?

    var body: some View {
        DreamBackground(timeOfDay: .evening) {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    header
                        .padding(.top, 58)

                    FrameworkBadge(framework: framework, size: .large)
                        .padding(.top, Spacing.md)

                    Text(dreamText.prefix(120) + (dreamText.count > 120 ? "…" : ""))
                        .font(.mirTitleSecondary)
                        .foregroundStyle(.mirPlum)
                        .padding(.top, Spacing.md)

                    Rectangle()
                        .fill(
                            LinearGradient(
                                colors: [framework.color, framework.color.opacity(0)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(height: 1.5)
                        .padding(.vertical, Spacing.lg)

                    Text(result.interpretation)
                        .font(.mirBodySerif)
                        .foregroundStyle(.mirPlum)
                        .lineSpacing(8)

                    if let quote = result.pullQuote {
                        Text(quote)
                            .font(.mirBodySerifItalic)
                            .foregroundStyle(.mirPlum60)
                            .padding(.top, Spacing.md)
                    }

                    if !result.symbols.isEmpty {
                        symbolsSection
                    }

                    GhostButton(title: "Diğer okullarla oku") {
                        // Premium feature
                    }
                    .padding(.top, Spacing.xl)
                }
                .padding(.horizontal, Spacing.lg)
                .padding(.bottom, Spacing.xxl)
            }
        }
        .sheet(item: $showSymbolSheet) { symbol in
            SymbolDetailSheet(symbolName: symbol)
        }
    }

    private var header: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                Image(systemName: "chevron.left")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(.mirPlum)
                    .frame(width: 36, height: 36)
                    .background(.ultraThinMaterial, in: Circle())
            }

            Spacer()

            Text(Date().shortDisplay)
                .font(.mirFootnote)
                .foregroundStyle(.mirPlum60)

            Spacer()

            Button {
                // bookmark
            } label: {
                Image(systemName: "bookmark")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(.mirPlum)
                    .frame(width: 36, height: 36)
                    .background(.ultraThinMaterial, in: Circle())
            }
        }
    }

    private var symbolsSection: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            Text("BELİRGİN SEMBOLLER")
                .font(.mirCaption)
                .foregroundStyle(.mirPlum40)
                .tracking(0.6)
                .padding(.top, Spacing.xl)

            LazyVGrid(columns: [
                GridItem(.flexible(), spacing: Spacing.sm),
                GridItem(.flexible(), spacing: Spacing.sm),
            ], spacing: Spacing.sm) {
                ForEach(result.symbols, id: \.symbol) { sym in
                    Button {
                        showSymbolSheet = sym.symbol
                    } label: {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(sym.symbol)
                                .font(.mirBody)
                                .fontWeight(.medium)
                                .foregroundStyle(.mirPlum)
                            Text(sym.meaning)
                                .font(.mirFootnote)
                                .foregroundStyle(.mirPlum60)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(Spacing.md)
                        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 14))
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

extension String: @retroactive Identifiable {
    public var id: String { self }
}
