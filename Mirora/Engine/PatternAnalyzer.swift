import Foundation

struct Insights {
    let topSymbols: [(name: String, count: Int)]
    let emotionalTones: [(tone: Tone, percentage: Double)]
    let frameworkSplit: [(framework: Framework, percentage: Int)]
    let insightQuote: String
}

final class PatternAnalyzer {
    func analyze(dreams: [Dream], daysBack: Int = 30) -> Insights {
        let cutoff = Calendar.current.date(byAdding: .day, value: -daysBack, to: Date()) ?? Date()
        let filtered = dreams.filter { $0.createdAt > cutoff }

        return Insights(
            topSymbols: topSymbols(in: filtered, limit: 6),
            emotionalTones: toneDistribution(in: filtered),
            frameworkSplit: frameworkUsage(in: filtered),
            insightQuote: generateInsightQuote(from: filtered)
        )
    }

    private func topSymbols(in dreams: [Dream], limit: Int) -> [(name: String, count: Int)] {
        var counts: [String: Int] = [:]
        for dream in dreams {
            for symbol in dream.detectedSymbols {
                counts[symbol, default: 0] += 1
            }
        }
        return counts
            .sorted { $0.value > $1.value }
            .prefix(limit)
            .map { (name: $0.key, count: $0.value) }
    }

    private func toneDistribution(in dreams: [Dream]) -> [(tone: Tone, percentage: Double)] {
        guard !dreams.isEmpty else {
            return Tone.allCases.map { (tone: $0, percentage: 0) }
        }
        var counts: [Tone: Int] = [:]
        for dream in dreams {
            let tone = Tone(rawValue: dream.dominantTone ?? "diger") ?? .other
            counts[tone, default: 0] += 1
        }
        let total = Double(dreams.count)
        return Tone.allCases.map { tone in
            (tone: tone, percentage: (Double(counts[tone] ?? 0) / total) * 100)
        }
    }

    private func frameworkUsage(in dreams: [Dream]) -> [(framework: Framework, percentage: Int)] {
        guard !dreams.isEmpty else {
            return Framework.allCases.map { (framework: $0, percentage: 0) }
        }
        var counts: [Framework: Int] = [:]
        for dream in dreams {
            let fw = Framework(rawValue: dream.primaryFramework) ?? .jung
            counts[fw, default: 0] += 1
        }
        let total = Double(dreams.count)
        return Framework.allCases.map { fw in
            (framework: fw, percentage: Int((Double(counts[fw] ?? 0) / total) * 100))
        }
    }

    private func generateInsightQuote(from dreams: [Dream]) -> String {
        guard dreams.count >= 3 else {
            return "İçgörü için biraz daha rüya gerekli."
        }

        let twoWeeksAgo = Calendar.current.date(byAdding: .day, value: -14, to: Date()) ?? Date()
        let recent = dreams.filter { $0.createdAt > twoWeeksAgo }

        var symbolCounts: [String: Int] = [:]
        for dream in recent {
            for symbol in dream.detectedSymbols {
                symbolCounts[symbol, default: 0] += 1
            }
        }

        if let (symbol, count) = symbolCounts.max(by: { $0.value < $1.value }), count >= 3 {
            return "Son iki haftadır rüyalarında \(symbol) tekrar ediyor. Bir geçiş dönemi olabilir mi?"
        }

        let recentTones = recent.compactMap { Tone(rawValue: $0.dominantTone ?? "") }
        let oldTones = dreams.filter { $0.createdAt <= twoWeeksAgo }.compactMap { Tone(rawValue: $0.dominantTone ?? "") }

        if let dominantRecent = mostFrequent(recentTones),
           let dominantOld = mostFrequent(oldTones),
           dominantRecent != dominantOld {
            return "Geçen dönem \(dominantOld.displayName.lowercased()) ağırlıkken, bu hafta \(dominantRecent.displayName.lowercased()) baskın çıkıyor."
        }

        return "Rüyaların birbirine dokunmaya başlıyor. Biraz daha zaman, biraz daha örüntü."
    }

    private func mostFrequent(_ tones: [Tone]) -> Tone? {
        var counts: [Tone: Int] = [:]
        for tone in tones { counts[tone, default: 0] += 1 }
        return counts.max(by: { $0.value < $1.value })?.key
    }
}
