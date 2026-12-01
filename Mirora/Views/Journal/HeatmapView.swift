import SwiftUI

struct HeatmapView: View {
    let dreams: [Dream]

    private let columns = 12
    private let rows = 7

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 2), count: columns), spacing: 2) {
                ForEach(0..<(columns * rows), id: \.self) { index in
                    let count = dreamCount(for: index)
                    RoundedRectangle(cornerRadius: 2)
                        .fill(heatColor(count: count))
                        .aspectRatio(1, contentMode: .fit)
                }
            }
        }
        .padding(Spacing.md)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }

    private func dreamCount(for index: Int) -> Int {
        let cal = Calendar.current
        let today = cal.startOfDay(for: Date())
        guard let date = cal.date(byAdding: .day, value: -(columns * rows - 1 - index), to: today) else { return 0 }
        return dreams.filter { cal.isDate($0.createdAt, inSameDayAs: date) }.count
    }

    private func heatColor(count: Int) -> Color {
        switch count {
        case 0: return .mirPlum04
        case 1: return .mirViolet.opacity(0.3)
        case 2: return .mirViolet.opacity(0.6)
        default: return .mirViolet
        }
    }
}
