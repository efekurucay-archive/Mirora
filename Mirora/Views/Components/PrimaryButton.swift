import SwiftUI

struct PrimaryButton: View {
    let title: String
    var isEnabled: Bool = true
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.mirBody)
                .fontWeight(.medium)
                .foregroundStyle(.mirParchment)
                .frame(maxWidth: .infinity)
                .padding(.vertical, Spacing.md)
                .background(
                    isEnabled ? Color.mirViolet : Color.mirPlum20,
                    in: .capsule
                )
        }
        .disabled(!isEnabled)
    }
}
