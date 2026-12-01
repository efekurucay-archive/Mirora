import SwiftUI
import SwiftData

struct JournalView: View {
    @Query(sort: \Dream.createdAt, order: .reverse) private var dreams: [Dream]
    @State private var selectedFilter: String?

    var body: some View {
        DreamBackground(timeOfDay: .morning) {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    Text("Günlük")
                        .font(.mirTitle)
                        .foregroundStyle(.mirPlum)
                        .padding(.top, 58)

                    Text("\(dreams.count) rüya · \(Calendar.current.component(.year, from: Date()))")
                        .font(.mirSubhead)
                        .foregroundStyle(.mirPlum60)
                        .padding(.top, Spacing.xs)

                    HeatmapView(dreams: dreams)
                        .padding(.top, Spacing.lg)

                    DreamFilterChips(
                        dreams: dreams,
                        selected: $selectedFilter
                    )
                    .padding(.top, Spacing.lg)

                    LazyVStack(spacing: Spacing.md) {
                        ForEach(filteredDreams) { dream in
                            DreamRowCard(dream: dream)
                        }
                    }
                    .padding(.top, Spacing.lg)
                }
                .padding(.horizontal, Spacing.lg)
                .padding(.bottom, 100)
            }
        }
    }

    private var filteredDreams: [Dream] {
        guard let filter = selectedFilter else { return dreams }
        if filter.hasPrefix("#") {
            let symbol = String(filter.dropFirst())
            return dreams.filter { $0.detectedSymbols.contains(symbol) }
        }
        return dreams.filter { $0.primaryFramework == filter.lowercased() }
    }
}
