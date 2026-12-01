import SwiftUI

struct SettingsRow<Trailing: View>: View {
    let title: String
    var subtitle: String?
    @ViewBuilder let trailing: () -> Trailing

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.mirSubhead)
                    .foregroundStyle(.mirPlum)
                if let subtitle {
                    Text(subtitle)
                        .font(.mirCaption)
                        .foregroundStyle(.mirPlum40)
                }
            }

            Spacer()

            trailing()
        }
        .padding(.vertical, Spacing.md)
    }
}
