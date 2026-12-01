import SwiftUI

struct RootView: View {
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    @AppStorage("hasPickedFramework") private var hasPickedFramework = false
    @AppStorage("biometricLock") private var biometricLock = false
    @State private var authService = AuthService.shared
    @State private var isUnlocked = false
    @State private var biometricFailed = false

    var body: some View {
        Group {
            if biometricLock && !isUnlocked {
                biometricLockScreen
            } else if !hasCompletedOnboarding {
                OnboardingView()
            } else {
                switch authService.state {
                case .loading:
                    SplashLoadingView()
                case .loggedOut:
                    AuthView()
                case .loggedIn:
                    if !hasPickedFramework {
                        SchoolPickerView { framework in
                            UserDefaults.standard.set(framework.rawValue, forKey: "primaryFramework")
                            withAnimation(.easeInOut(duration: 0.6)) {
                                hasPickedFramework = true
                            }
                        }
                    } else {
                        MainTabView()
                    }
                }
            }
        }
        .animation(.easeInOut(duration: 0.6), value: hasCompletedOnboarding)
        .animation(.easeInOut(duration: 0.6), value: authService.state)
        .animation(.easeInOut(duration: 0.4), value: isUnlocked)
        .task {
            if biometricLock {
                isUnlocked = await BiometricService.authenticate()
                biometricFailed = !isUnlocked
            } else {
                isUnlocked = true
            }
        }
    }

    private var biometricLockScreen: some View {
        DreamBackground(timeOfDay: .evening) {
            VStack(spacing: Spacing.xxl) {
                Spacer()

                BreathingOrb(size: 200, color: .mirViolet, slow: true)

                VStack(spacing: Spacing.md) {
                    MiroraMark(size: 56)
                    MiroraWordmark(size: 20)

                    if biometricFailed {
                        Text("Doğrulama başarısız")
                            .font(.mirSubhead)
                            .foregroundStyle(.mirPlum60)
                            .padding(.top, Spacing.sm)
                    }
                }

                Spacer()

                if biometricFailed {
                    PrimaryButton(title: "Tekrar dene") {
                        Task {
                            isUnlocked = await BiometricService.authenticate()
                            biometricFailed = !isUnlocked
                        }
                    }
                    .padding(.horizontal, Spacing.xxl)
                    .padding(.bottom, Spacing.xxxl)
                }
            }
        }
    }
}

private struct SplashLoadingView: View {
    var body: some View {
        DreamBackground(timeOfDay: .morning) {
            VStack(spacing: Spacing.lg) {
                BreathingOrb(size: 200, color: .mirViolet, slow: true)
                MiroraMark(size: 48)
            }
        }
    }
}
