import SwiftUI
import SwiftData

struct HomeView: View {
    @Query(sort: \Dream.createdAt, order: .reverse) private var dreams: [Dream]
    @State private var showDreamEntry = false

    private var greeting: String {
        Date().timeOfDay == .morning ? "Günaydın" : "İyi akşamlar"
    }

    private var subtitle: String {
        Date().timeOfDay == .morning ? "Bugün, dün gece konuşur." : "Ay yavaş ilerliyor."
    }

    var body: some View {
        DreamBackground(timeOfDay: Date().timeOfDay) {
            ZStack(alignment: .bottomTrailing) {
                ScrollView {
                    VStack(alignment: .leading, spacing: 0) {
                        BreathingOrb(size: 280, color: Date().timeOfDay == .morning ? .mirSand : .mirViolet, slow: true)
                            .offset(x: 100, y: -60)
                            .frame(height: 0)

                        Text(greeting.uppercased())
                            .font(.mirCaption)
                            .foregroundStyle(.mirPlum40)
                            .tracking(0.6)
                            .padding(.top, 62)

                        Text(subtitle)
                            .font(.custom("Fraunces9pt-Regular", size: 32))
                            .foregroundStyle(.mirPlum)
                            .tracking(-0.6)
                            .padding(.top, Spacing.xs)

                        if let lastDream = dreams.first {
                            lastDreamSection(lastDream)
                        } else {
                            emptyState
                        }

                        statsRow
                            .padding(.top, Spacing.lg)
                    }
                    .padding(.horizontal, Spacing.lg)
                    .padding(.bottom, 100)
                }

                DreamFAB { showDreamEntry = true }
                    .padding(.trailing, Spacing.lg)
                    .padding(.bottom, Spacing.lg)
            }
        }
        .sheet(isPresented: $showDreamEntry) {
            DreamEntrySheet()
        }
    }

    private func lastDreamSection(_ dream: Dream) -> some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("SON RÜYAN")
                .font(.mirCaption)
                .foregroundStyle(.mirPlum40)
                .tracking(0.6)
                .padding(.top, Spacing.lg)

            LastDreamCard(dream: dream)
        }
    }

    private var emptyState: some View {
        VStack(spacing: Spacing.md) {
            Text("Henüz bir rüya kaydetmedin.")
                .font(.mirBodySerif)
                .foregroundStyle(.mirPlum60)
            Text("Aşağıdaki butona dokunarak başlayabilirsin.")
                .font(.mirSubhead)
                .foregroundStyle(.mirPlum40)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, Spacing.xxl)
    }

    private var statsRow: some View {
        HStack(spacing: Spacing.sm) {
            StatCard(title: "Bu hafta", value: "\(weekDreamCount) rüya")
            StatCard(title: "Toplam", value: "\(dreams.count) kayıt")
            StatCard(title: "Süregelen", value: "\(streakDays) gün")
        }
    }

    private var weekDreamCount: Int {
        let weekAgo = Calendar.current.date(byAdding: .day, value: -7, to: Date()) ?? Date()
        return dreams.filter { $0.createdAt > weekAgo }.count
    }

    private var streakDays: Int {
        guard !dreams.isEmpty else { return 0 }
        var streak = 0
        var checkDate = Calendar.current.startOfDay(for: Date())
        let cal = Calendar.current
        for _ in 0..<365 {
            if dreams.contains(where: { cal.isDate($0.createdAt, inSameDayAs: checkDate) }) {
                streak += 1
                checkDate = cal.date(byAdding: .day, value: -1, to: checkDate)!
            } else {
                break
            }
        }
        return streak
    }
}
