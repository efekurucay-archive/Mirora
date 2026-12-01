import SwiftUI
import SwiftData

struct SymbolDetailSheet: View {
    let symbolName: String
    @State private var selectedFramework: Framework = .jung
    @Environment(\.dismiss) private var dismiss
    @Query(sort: \Dream.createdAt, order: .reverse) private var dreams: [Dream]

    private let db = SymbolDatabase.shared

    var body: some View {
        VStack(spacing: 0) {
            grabber
            header
            symbolTitle
            frameworkPicker

            ScrollView {
                VStack(alignment: .leading, spacing: Spacing.lg) {
                    interpretationCard
                    gestaltQuestions
                    relatedSymbols
                    dreamOccurrences
                }
                .padding(.horizontal, Spacing.lg)
                .padding(.top, Spacing.md)
                .padding(.bottom, Spacing.xxl)
            }

            Spacer()
        }
        .background(Color.mirParchment)
    }

    // MARK: - Header

    private var grabber: some View {
        RoundedRectangle(cornerRadius: 3)
            .fill(Color.mirPlum20)
            .frame(width: 36, height: 5)
            .padding(.top, Spacing.sm)
    }

    private var header: some View {
        HStack {
            Text("SEMBOL")
                .font(.mirCaption)
                .foregroundStyle(.mirPlum40)
                .tracking(0.6)
            Spacer()
            Button { dismiss() } label: {
                Image(systemName: "xmark")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(.mirPlum40)
                    .frame(width: 28, height: 28)
                    .background(Color.mirPlum04, in: Circle())
            }
        }
        .padding(.horizontal, Spacing.lg)
        .padding(.top, Spacing.sm)
    }

    private var symbolTitle: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            Text(symbolName)
                .font(.mirDisplay)
                .foregroundStyle(.mirPlum)

            Text(subtitleText)
                .font(.mirBodySerifItalic)
                .foregroundStyle(.mirPlum60)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, Spacing.lg)
        .padding(.top, Spacing.md)
    }

    private var frameworkPicker: some View {
        Picker("Okul", selection: $selectedFramework) {
            ForEach(Framework.allCases) { fw in
                Text(fw.displayName).tag(fw)
            }
        }
        .pickerStyle(.segmented)
        .padding(.horizontal, Spacing.lg)
        .padding(.top, Spacing.lg)
    }

    // MARK: - Content

    private var interpretationCard: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            Text(sectionTitle)
                .font(.mirCaption)
                .foregroundStyle(.mirPlum40)
                .tracking(0.6)

            Text(sectionContent)
                .font(.mirSubhead)
                .foregroundStyle(.mirPlum)
                .lineSpacing(6)
        }
        .padding(Spacing.lg)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            selectedFramework.color.opacity(0.06),
            in: RoundedRectangle(cornerRadius: 16)
        )
    }

    @ViewBuilder
    private var gestaltQuestions: some View {
        if selectedFramework == .gestalt,
           let entry = db.symbol(named: symbolName, framework: .gestalt),
           case .gestalt(let g) = entry, !g.explorationQuestions.isEmpty {
            VStack(alignment: .leading, spacing: Spacing.sm) {
                Text("KEŞIF SORULARI")
                    .font(.mirCaption)
                    .foregroundStyle(.mirPlum40)
                    .tracking(0.6)

                ForEach(g.explorationQuestions, id: \.self) { q in
                    HStack(alignment: .top, spacing: Spacing.sm) {
                        Text("·")
                            .foregroundStyle(.mirViolet)
                        Text(q)
                            .font(.mirBodySerifItalic)
                            .foregroundStyle(.mirPlum)
                    }
                }
            }
            .padding(Spacing.lg)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.mirPlum04, in: RoundedRectangle(cornerRadius: 16))
        }
    }

    @ViewBuilder
    private var relatedSymbols: some View {
        let related = relatedSymbolNames
        if !related.isEmpty {
            VStack(alignment: .leading, spacing: Spacing.sm) {
                Text("İLİŞKİLİ SEMBOLLER")
                    .font(.mirCaption)
                    .foregroundStyle(.mirPlum40)
                    .tracking(0.6)

                HStack(spacing: Spacing.xs) {
                    ForEach(related.prefix(6), id: \.self) { sym in
                        SymbolChip(symbol: sym)
                    }
                }
            }
        }
    }

    @ViewBuilder
    private var dreamOccurrences: some View {
        let matching = dreams.filter { $0.detectedSymbols.contains(symbolName) }
        if !matching.isEmpty {
            VStack(alignment: .leading, spacing: Spacing.sm) {
                Text("SENİN RÜYALARINDA (\(matching.count) KEZ)")
                    .font(.mirCaption)
                    .foregroundStyle(.mirPlum40)
                    .tracking(0.6)

                ForEach(matching.prefix(5)) { dream in
                    HStack {
                        Text(dream.createdAt.dayMonth)
                            .font(.mirCaption)
                            .foregroundStyle(.mirPlum40)
                        Text(dream.preview)
                            .font(.mirBodySerifItalic)
                            .foregroundStyle(.mirPlum60)
                            .lineLimit(1)
                    }
                }
            }
        }
    }

    // MARK: - Data

    private var subtitleText: String {
        if let entry = db.symbol(named: symbolName, framework: selectedFramework) {
            return entry.coreMeaning
        }
        return ""
    }

    private var sectionTitle: String {
        switch selectedFramework {
        case .freud: "PSİKANALİTİK YORUM"
        case .jung: "ARKETİPSEL ANLAM"
        case .gestalt: "SEN O \(symbolName.uppercased())SUN"
        }
    }

    private var sectionContent: String {
        if let entry = db.symbol(named: symbolName, framework: selectedFramework) {
            return entry.sampleInterpretation
        }
        switch selectedFramework {
        case .freud: return "Freud'a göre \(symbolName), bilinçdışının derin katmanlarından yükselen bir arzu ya da bastırılmış duygunun sembolik dışavurumudur."
        case .jung: return "Jung geleneğinde \(symbolName), kolektif bilinçdışının arketipsel imgelerinden biridir."
        case .gestalt: return "Gestalt yaklaşımında \(symbolName), rüyayı görenin kendi benliğinin bir parçasıdır."
        }
    }

    private var relatedSymbolNames: [String] {
        guard let entry = db.symbol(named: symbolName, framework: selectedFramework) else { return [] }
        switch entry {
        case .freud(let s): return s.coOccurringSymbols
        case .jung(let s): return s.coOccurringSymbols
        case .gestalt(let s): return s.coOccurringSymbols
        }
    }
}
