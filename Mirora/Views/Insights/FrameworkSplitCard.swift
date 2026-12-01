import SwiftUI

struct FrameworkSplitCard: View {
    let split: [(framework: Framework, percentage: Int)]

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            Text("OKULLARIN GETİRİSİ")
                .font(.mirCaption)
                .foregroundStyle(.mirPlum40)
                .tracking(0.6)

            HStack(spacing: Spacing.sm) {
                ForEach(split, id: \.framework) { item in
                    VStack(spacing: Spacing.sm) {
                        FrameworkBadge(framework: item.framework, size: .small)
                        Text("\(item.percentage)%")
                            .font(.custom("Fraunces9pt-Regular", size: 28))
                            .foregroundStyle(.mirPlum)
                        Text("örüntü uyumu")
                            .font(.mirCaption)
                            .foregroundStyle(.mirPlum40)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, Spacing.md)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 14))
                }
            }
        }
    }
}
