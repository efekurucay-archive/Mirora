import SwiftUI

struct GhostButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.mirBody)
                .foregroundStyle(.mirViolet)
                .frame(maxWidth: .infinity)
                .padding(.vertical, Spacing.md)
                .background(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color.mirPlum08, lineWidth: 1)
                )
        }
    }
}
