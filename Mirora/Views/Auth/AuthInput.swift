import SwiftUI

struct AuthInput: View {
    let placeholder: String
    let label: String
    @Binding var text: String
    var isSecure: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            Text(label)
                .font(.mirCaption)
                .foregroundStyle(.mirPlum40)
                .textCase(.uppercase)
                .tracking(0.6)

            Group {
                if isSecure {
                    SecureField(placeholder, text: $text)
                } else {
                    TextField(placeholder, text: $text)
                        .textInputAutocapitalization(.never)
                        .keyboardType(.emailAddress)
                }
            }
            .font(.mirBody)
            .foregroundStyle(.mirPlum)
            .padding(.vertical, Spacing.md)
            .padding(.horizontal, Spacing.md)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white.opacity(0.7))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.mirPlum08, lineWidth: 1)
            )
        }
    }
}
