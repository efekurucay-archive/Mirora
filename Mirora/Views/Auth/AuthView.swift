import SwiftUI

struct AuthView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var isLogin = true
    @State private var isLoading = false

    var body: some View {
        DreamBackground(timeOfDay: .morning) {
            ScrollView {
                VStack(spacing: 0) {
                    VStack(spacing: Spacing.sm) {
                        MiroraMark(size: 40, color: .mirViolet)
                        MiroraWordmark(size: 16)
                    }
                    .padding(.top, 70)

                    VStack(alignment: .leading, spacing: Spacing.sm) {
                        Text("Hoş geldin.")
                            .font(.mirTitle)
                            .foregroundStyle(.mirPlum)
                        Text("Rüyaların sadece senin. Sadece sen görürsün.")
                            .font(.mirSubhead)
                            .foregroundStyle(.mirPlum60)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 54)
                    .padding(.horizontal, Spacing.lg)

                    VStack(spacing: Spacing.md) {
                        ssoButton(
                            title: "Apple ile devam et",
                            icon: "apple.logo",
                            isPrimary: true
                        ) {
                            Task { try? await AuthService.shared.signIn(with: .apple) }
                        }

                        ssoButton(
                            title: "Google ile devam et",
                            icon: "g.circle.fill",
                            isPrimary: false
                        ) {
                            Task { try? await AuthService.shared.signIn(with: .google) }
                        }
                    }
                    .padding(.top, Spacing.xl)
                    .padding(.horizontal, Spacing.lg)

                    divider
                        .padding(.vertical, Spacing.lg)

                    VStack(spacing: Spacing.md) {
                        AuthInput(placeholder: "sen@mirora.app", label: "E-posta", text: $email)
                        AuthInput(placeholder: "•••••••••", label: "Şifre", text: $password, isSecure: true)

                        PrimaryButton(title: isLogin ? "Giriş yap" : "Kayıt ol") {
                            Task { try? await AuthService.shared.signIn(with: .email, email: email, password: password) }
                        }
                        .padding(.top, Spacing.sm)
                    }
                    .padding(.horizontal, Spacing.lg)

                    Button {
                        withAnimation { isLogin.toggle() }
                    } label: {
                        HStack(spacing: 4) {
                            Text(isLogin ? "Hesabın yok mu?" : "Zaten hesabın var mı?")
                                .foregroundStyle(.mirPlum60)
                            Text(isLogin ? "Kayıt ol" : "Giriş yap")
                                .foregroundStyle(.mirViolet)
                                .fontWeight(.medium)
                        }
                        .font(.mirSubhead)
                    }
                    .padding(.top, Spacing.lg)
                }
            }
        }
    }

    private func ssoButton(title: String, icon: String, isPrimary: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: Spacing.sm) {
                Image(systemName: icon)
                    .font(.system(size: 18))
                Text(title)
                    .font(.mirBody)
                    .fontWeight(.medium)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, Spacing.md)
            .foregroundStyle(isPrimary ? .mirParchment : .mirPlum)
            .background(isPrimary ? Color.mirPlum : Color.white.opacity(0.7), in: RoundedRectangle(cornerRadius: 14))
            .overlay(
                isPrimary ? nil : RoundedRectangle(cornerRadius: 14).stroke(Color.mirPlum08, lineWidth: 1)
            )
        }
    }

    private var divider: some View {
        HStack {
            Rectangle().fill(Color.mirPlum08).frame(height: 1)
            Text("veya e-posta")
                .font(.mirCaption)
                .foregroundStyle(.mirPlum40)
            Rectangle().fill(Color.mirPlum08).frame(height: 1)
        }
        .padding(.horizontal, Spacing.lg)
    }
}
