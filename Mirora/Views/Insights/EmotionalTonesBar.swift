import SwiftUI

struct EmotionalTonesBar: View {
    let tones: [(tone: Tone, percentage: Double)]

    private let toneColors: [Tone: Color] = [
        .anxiety: .mirViolet,
        .curiosity: .mirTeal,
        .peace: .mirSand,
        .sadness: .mirPlum,
        .other: .mirPlum40,
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            Text("BASKIN DUYGUSAL TONLAR")
                .font(.mirCaption)
                .foregroundStyle(.mirPlum40)
                .tracking(0.6)

            GeometryReader { geo in
                HStack(spacing: 2) {
                    ForEach(tones, id: \.tone) { item in
                        RoundedRectangle(cornerRadius: 4)
                            .fill(toneColors[item.tone] ?? .mirPlum20)
                            .frame(width: max(4, geo.size.width * item.percentage / 100))
                    }
                }
            }
            .frame(height: 20)

            HStack(spacing: Spacing.lg) {
                ForEach(tones.prefix(4), id: \.tone) { item in
                    HStack(spacing: Spacing.xs) {
                        Circle()
                            .fill(toneColors[item.tone] ?? .mirPlum20)
                            .frame(width: 8, height: 8)
                        Text("\(item.tone.displayName) %\(Int(item.percentage))")
                            .font(.mirCaption)
                            .foregroundStyle(.mirPlum60)
                    }
                }
            }
        }
        .padding(Spacing.lg)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }
}
