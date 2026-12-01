import SwiftUI

struct OnboardingView: View {
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    @State private var currentStep = 0

    private let steps: [(title: String, body: String)] = [
        ("Rüyalarında kendini gör.", "Mirora, rüyalarını Freud, Jung ve Gestalt gibi okullarla okuyarak sana tutulan bir ayna sunar."),
        ("Her sabah, bir yorum.", "Gördüğün rüyayı yaz; seçtiğin psikoloji okuluna göre sembolleri açımlayalım."),
        ("Zamanla, örüntüler.", "Tekrar eden semboller ve duygular, bilinçdışının sessizce söylediklerini gösterir."),
    ]

    var body: some View {
        DreamBackground(timeOfDay: .morning) {
            ZStack {
                BreathingOrb(size: 320, color: .mirViolet, slow: true)
                    .offset(x: 0, y: -120)
                BreathingOrb(size: 180, color: .mirTeal)
                    .offset(x: 100, y: -160)

                VStack {
                    Spacer()

                    VStack(spacing: Spacing.lg) {
                        MiroraMark(size: 56, color: .mirPlum)
                        MiroraWordmark(size: 16)
                    }
                    .padding(.top, 90)

                    Spacer()

                    VStack(spacing: Spacing.lg) {
                        Text(steps[currentStep].title)
                            .font(.mirLargeTitle)
                            .foregroundStyle(.mirPlum)
                            .multilineTextAlignment(.center)
                            .tracking(-0.6)

                        Text(steps[currentStep].body)
                            .font(.mirCallout)
                            .foregroundStyle(.mirPlum60)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, Spacing.xl)

                        HStack(spacing: Spacing.sm) {
                            ForEach(0..<3) { i in
                                Circle()
                                    .fill(i == currentStep ? Color.mirViolet : Color.mirPlum20)
                                    .frame(width: 8, height: 8)
                            }
                        }
                        .padding(.top, Spacing.sm)

                        PrimaryButton(title: currentStep < 2 ? "Devam" : "Başla") {
                            if currentStep < 2 {
                                withAnimation(.easeInOut(duration: 1.4)) {
                                    currentStep += 1
                                }
                            } else {
                                hasCompletedOnboarding = true
                            }
                        }
                        .padding(.horizontal, Spacing.lg)
                    }
                    .padding(.bottom, Spacing.xxxl)
                }
            }
        }
    }
}
