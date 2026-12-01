import SwiftUI

struct SettingsGroup<Content: View>: View {
    let title: String
    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(title.uppercased())
                .font(.mirCaption)
                .foregroundStyle(.mirPlum40)
                .tracking(0.6)
                .padding(.bottom, Spacing.sm)

            VStack(spacing: 0) {
                content()
            }
            .padding(.horizontal, Spacing.md)
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
        }
    }
}
