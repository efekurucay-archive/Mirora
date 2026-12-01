import SwiftUI

#if DEBUG
struct DesignSystemPreview: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.xl) {
                typographySection
                colorsSection
                componentsSection
                orbsSection
            }
            .padding(Spacing.lg)
        }
        .background(Color.mirParchment.ignoresSafeArea())
    }

    // MARK: - Typography

    private var typographySection: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            sectionHeader("TİPOGRAFİ")

            Text("Display 48pt")
                .font(.mirDisplay)
                .foregroundStyle(.mirPlum)
                .tracking(-0.8)

            Text("Large Title 34pt")
                .font(.mirLargeTitle)
                .foregroundStyle(.mirPlum)
                .tracking(-0.6)

            Text("Title 30pt — Hoş geldin.")
                .font(.mirTitle)
                .foregroundStyle(.mirPlum)
                .tracking(-0.4)

            Text("Title Secondary 26pt — Su dolu bir evden çıkıyorum…")
                .font(.mirTitleSecondary)
                .foregroundStyle(.mirPlum)

            Text("Headline 22pt")
                .font(.mirHeadline)
                .foregroundStyle(.mirPlum)

            Text("Body Serif 17pt — Rüyaları bilinçdışı arzuların dili olarak okur.")
                .font(.mirBodySerif)
                .foregroundStyle(.mirPlum)

            Text("Body Serif Italic 15pt — akışkan, kuşatan, hem anne hem bilinçdışı")
                .font(.mirBodySerifItalic)
                .foregroundStyle(.mirPlum60)

            Divider()

            Text("Body SF Pro 17pt — UI metinleri, butonlar")
                .font(.mirBody)
                .foregroundStyle(.mirPlum)

            Text("Callout 16pt")
                .font(.mirCallout)
                .foregroundStyle(.mirPlum60)

            Text("Subhead 15pt")
                .font(.mirSubhead)
                .foregroundStyle(.mirPlum60)

            Text("Footnote 13pt — 3 Mart · 06:42")
                .font(.mirFootnote)
                .foregroundStyle(.mirPlum40)

            Text("CAPTION 11PT · SECTION LABEL")
                .font(.mirCaption)
                .foregroundStyle(.mirPlum40)
                .tracking(0.6)

            Text("CAPTION MEDIUM 11PT")
                .font(.mirCaptionMedium)
                .foregroundStyle(.mirPlum40)
                .tracking(1.0)
        }
    }

    // MARK: - Colors

    private var colorsSection: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            sectionHeader("RENKLER")

            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible()),
                GridItem(.flexible()),
            ], spacing: Spacing.sm) {
                colorSwatch("Parchment", .mirParchment)
                colorSwatch("Plum", .mirPlum)
                colorSwatch("Violet", .mirViolet)
                colorSwatch("Teal", .mirTeal)
                colorSwatch("Sand", .mirSand)
                colorSwatch("Plum60", .mirPlum60)
                colorSwatch("Plum40", .mirPlum40)
                colorSwatch("Plum20", .mirPlum20)
                colorSwatch("Plum08", .mirPlum08)
                colorSwatch("Plum04", .mirPlum04)
            }
        }
    }

    private func colorSwatch(_ name: String, _ color: Color) -> some View {
        VStack(spacing: 4) {
            RoundedRectangle(cornerRadius: 10)
                .fill(color)
                .frame(height: 50)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.mirPlum08, lineWidth: 1)
                )
            Text(name)
                .font(.mirCaption)
                .foregroundStyle(.mirPlum40)
        }
    }

    // MARK: - Components

    private var componentsSection: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            sectionHeader("BİLEŞENLER")

            HStack(spacing: Spacing.sm) {
                MiroraMark(size: 40, color: .mirPlum)
                MiroraWordmark(size: 20)
            }

            HStack(spacing: Spacing.sm) {
                FrameworkBadge(framework: .freud)
                FrameworkBadge(framework: .jung)
                FrameworkBadge(framework: .gestalt)
            }

            HStack(spacing: Spacing.sm) {
                FrameworkBadge(framework: .freud, size: .large)
                FrameworkBadge(framework: .jung, size: .small)
            }

            HStack(spacing: Spacing.xs) {
                SymbolChip(symbol: "su")
                SymbolChip(symbol: "ev")
                SymbolChip(symbol: "anahtar")
                SymbolChip(symbol: "ayna")
            }

            PrimaryButton(title: "Yorumla →") { }

            PrimaryButton(title: "Disabled", isEnabled: false) { }

            GhostButton(title: "Diğer okullarla oku") { }

            DreamFAB { }

            StatCard(title: "Bu hafta", value: "4 rüya")
                .frame(width: 120)
        }
    }

    // MARK: - Breathing Orbs

    private var orbsSection: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            sectionHeader("BREATHING ORBS")

            ZStack {
                Color.mirParchment
                BreathingOrb(size: 200, color: .mirViolet, slow: true)
                BreathingOrb(size: 120, color: .mirTeal)
                    .offset(x: 80, y: -40)
                BreathingOrb(size: 90, color: .mirSand)
                    .offset(x: -60, y: 30)
            }
            .frame(height: 220)
            .clipShape(RoundedRectangle(cornerRadius: 20))
        }
    }

    // MARK: - Helpers

    private func sectionHeader(_ title: String) -> some View {
        Text(title)
            .font(.mirCaptionMedium)
            .foregroundStyle(.mirViolet)
            .tracking(1.0)
    }
}

#Preview("Design System") {
    DesignSystemPreview()
}

#Preview("DreamBackground Morning") {
    DreamBackground(timeOfDay: .morning) {
        VStack(spacing: Spacing.lg) {
            MiroraMark(size: 56)
            MiroraWordmark(size: 20)
            Text("Bugün, dün gece konuşur.")
                .font(.mirTitle)
                .foregroundStyle(.mirPlum)
        }
    }
}

#Preview("DreamBackground Evening") {
    DreamBackground(timeOfDay: .evening) {
        ZStack {
            BreathingOrb(size: 280, color: .mirViolet, slow: true)
                .offset(x: 80, y: -100)
            VStack(spacing: Spacing.lg) {
                Text("Rüyan okunuyor")
                    .font(.mirHeadline)
                    .foregroundStyle(.mirPlum)
                FrameworkBadge(framework: .jung, size: .large)
            }
        }
    }
}
#endif
