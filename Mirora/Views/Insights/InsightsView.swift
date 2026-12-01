import SwiftUI
import SwiftData

struct InsightsView: View {
    @Query(sort: \Dream.createdAt, order: .reverse) private var dreams: [Dream]

    private var insights: Insights {
        PatternAnalyzer().analyze(dreams: dreams)
    }

    var body: some View {
        DreamBackground(timeOfDay: .morning) {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    Text("İçgörüler")
                        .font(.mirTitle)
                        .foregroundStyle(.mirPlum)
                        .padding(.top, 58)

                    Text("Son 30 gün")
                        .font(.mirSubhead)
                        .foregroundStyle(.mirPlum60)
                        .padding(.top, Spacing.xs)

                    InsightPullQuote(text: insights.insightQuote)
                        .padding(.top, Spacing.lg)

                    TopSymbolsCard(symbols: insights.topSymbols)
                        .padding(.top, Spacing.lg)

                    EmotionalTonesBar(tones: insights.emotionalTones)
                        .padding(.top, Spacing.lg)

                    FrameworkSplitCard(split: insights.frameworkSplit)
                        .padding(.top, Spacing.lg)
                }
                .padding(.horizontal, Spacing.lg)
                .padding(.bottom, 100)
            }
        }
    }
}
