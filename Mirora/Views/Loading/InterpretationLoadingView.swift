import SwiftUI
import SwiftData

struct InterpretationLoadingView: View {
    let dreamText: String
    let framework: Framework

    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @State private var currentStep = 0
    @State private var interpretationResult: InterpretationResult?
    @State private var error: String?

    private let steps = [
        "Metin ayrıştırılıyor",
        "Semboller kütüphaneyle eşleşiyor",
        "", // framework name injected
        "Yorum dokunuyor",
    ]

    var body: some View {
        DreamBackground(timeOfDay: .evening) {
            VStack(spacing: Spacing.xxl) {
                Spacer()

                ZStack {
                    BreathingOrb(size: 280, color: framework.color, slow: true)

                    Circle()
                        .stroke(framework.color.opacity(0.2), lineWidth: 1)
                        .frame(width: 160, height: 160)
                        .scaleEffect(currentStep > 1 ? 1.1 : 0.9)

                    Circle()
                        .stroke(framework.color.opacity(0.15), lineWidth: 1)
                        .frame(width: 100, height: 100)
                        .scaleEffect(currentStep > 2 ? 1.1 : 0.9)
                }

                VStack(spacing: Spacing.lg) {
                    Text("Rüyan okunuyor")
                        .font(.mirHeadline)
                        .foregroundStyle(.mirPlum)

                    VStack(alignment: .leading, spacing: Spacing.sm) {
                        ForEach(0..<4) { i in
                            HStack(spacing: Spacing.sm) {
                                Circle()
                                    .fill(i <= currentStep ? framework.color : Color.mirPlum20)
                                    .frame(width: 5, height: 5)

                                Text(stepText(i))
                                    .font(.mirFootnote)
                                    .foregroundStyle(i <= currentStep ? .mirPlum : .mirPlum40)
                            }
                            .opacity(i <= currentStep ? 1 : 0.5)
                        }
                    }

                    FrameworkBadge(framework: framework)
                }

                Spacer()

                if let error {
                    VStack(spacing: Spacing.md) {
                        Text(error)
                            .font(.mirSubhead)
                            .foregroundStyle(.mirPlum60)
                        GhostButton(title: "Tekrar dene") {
                            self.error = nil
                            Task { await interpret() }
                        }
                    }
                }
            }
        }
        .task { await interpret() }
        .fullScreenCover(item: $interpretationResult) { result in
            InterpretationView(
                dreamText: dreamText,
                result: result,
                framework: framework
            )
        }
    }

    private func stepText(_ index: Int) -> String {
        if index == 2 {
            return "\(framework.displayName) çerçevesinde okunuyor"
        }
        return steps[index]
    }

    private func interpret() async {
        let startTime = Date()

        // Animate steps
        for i in 0..<4 {
            try? await Task.sleep(for: .seconds(1.4))
            withAnimation(.easeInOut(duration: 0.6)) {
                currentStep = i
            }
        }

        do {
            let result = try await LLMService.shared.interpret(
                dreamText: dreamText,
                framework: framework
            )

            // Minimum 4 seconds display
            let elapsed = Date().timeIntervalSince(startTime)
            if elapsed < 4.0 {
                try? await Task.sleep(for: .seconds(4.0 - elapsed))
            }

            saveDream(result: result)
            interpretationResult = result
        } catch let err as LLMError {
            switch err {
            case .rateLimit(let upgrade):
                error = upgrade
                    ? "Bu ayki ücretsiz hakkın doldu."
                    : "Bu ayki limitine ulaştın."
            case .serviceUnavailable:
                error = "Aynamız şu an pus altında. Birkaç dakika sonra tekrar dene."
            default:
                error = "Bağlantı kesildi. Tekrar dene."
            }
        } catch {
            self.error = "Bağlantı kesildi. Tekrar dene."
        }
    }

    private func saveDream(result: InterpretationResult) {
        let dream = Dream(text: dreamText, primaryFramework: framework.rawValue)
        dream.detectedSymbols = result.symbols.map(\.symbol)

        if let encrypted = try? EncryptionService.shared.encrypt(dreamText) {
            dream.encryptedText = encrypted.ciphertext
            dream.wrappedDataKey = encrypted.wrappedKey
        }

        let interp = Interpretation(framework: framework.rawValue)
        interp.symbols = result.symbols.enumerated().map { i, s in
            InterpretationSymbol(symbol: s.symbol, meaning: s.meaning, position: i)
        }
        interp.pullQuote = result.pullQuote

        if let encrypted = try? EncryptionService.shared.encrypt(result.interpretation) {
            interp.encryptedBody = encrypted.ciphertext
            interp.wrappedDataKey = encrypted.wrappedKey
        }

        dream.interpretations.append(interp)
        modelContext.insert(dream)
    }
}
