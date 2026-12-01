import SwiftUI
import SwiftData

struct DreamEntrySheet: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @State private var dreamText = ""
    @State private var speechRecognizer = SpeechRecognizer()
    @State private var showLoading = false
    @AppStorage("primaryFramework") private var primaryFramework = "jung"

    var body: some View {
        DreamBackground(timeOfDay: .evening) {
            VStack(spacing: 0) {
                header
                    .padding(.top, 58)

                ScrollView {
                    VStack(alignment: .leading, spacing: 0) {
                        Text("Bu gece ne gördün?")
                            .font(.mirBodySerifItalic)
                            .foregroundStyle(.mirPlum40)
                            .padding(.top, 30)

                        TextEditor(text: $dreamText)
                            .font(.custom("Fraunces9pt-Regular", size: 20))
                            .foregroundStyle(.mirPlum)
                            .scrollContentBackground(.hidden)
                            .frame(minHeight: 300)
                            .overlay(alignment: .topLeading) {
                                if dreamText.isEmpty {
                                    Text("Rüyayı hatırladığın gibi, akışla yaz. Mantık ya da sıra aramaya gerek yok…")
                                        .font(.custom("Fraunces9pt-Regular", size: 20))
                                        .foregroundStyle(.mirPlum20)
                                        .allowsHitTesting(false)
                                        .padding(.top, 8)
                                }
                            }
                    }
                    .padding(.horizontal, Spacing.xl)
                }

                bottomBar
            }
        }
        .onChange(of: speechRecognizer.transcript) { _, newValue in
            if !newValue.isEmpty {
                dreamText = newValue
            }
        }
        .fullScreenCover(isPresented: $showLoading) {
            InterpretationLoadingView(
                dreamText: dreamText,
                framework: Framework(rawValue: primaryFramework) ?? .jung
            )
        }
    }

    private var header: some View {
        HStack {
            Button("Kapat") { dismiss() }
                .font(.mirBody)
                .foregroundStyle(.mirPlum)

            Spacer()

            Text("BU GECE")
                .font(.mirCaption)
                .foregroundStyle(.mirPlum40)
                .tracking(0.6)

            Spacer()

            MicButton(isListening: speechRecognizer.isListening) {
                toggleSpeech()
            }
        }
        .padding(.horizontal, Spacing.lg)
    }

    private var bottomBar: some View {
        HStack {
            Text("\(wordCount) kelime")
                .font(.mirFootnote)
                .foregroundStyle(.mirPlum40)

            Spacer()

            Button {
                showLoading = true
            } label: {
                Text("Yorumla →")
                    .font(.mirBody)
                    .fontWeight(.medium)
                    .foregroundStyle(dreamText.isEmpty ? .mirPlum20 : .mirParchment)
                    .padding(.horizontal, Spacing.lg)
                    .padding(.vertical, Spacing.sm)
                    .background(
                        dreamText.isEmpty ? Color.mirPlum08 : Color.mirViolet,
                        in: .capsule
                    )
            }
            .disabled(dreamText.isEmpty)
        }
        .padding(.horizontal, Spacing.lg)
        .padding(.vertical, Spacing.md)
        .background(
            LinearGradient(
                colors: [.mirParchment.opacity(0), .mirParchment],
                startPoint: .top,
                endPoint: .bottom
            )
        )
    }

    private var wordCount: Int {
        dreamText.split(separator: " ").count
    }

    private func toggleSpeech() {
        if speechRecognizer.isListening {
            speechRecognizer.stopListening()
        } else {
            Task { @MainActor in
                guard await speechRecognizer.requestAuthorization() else { return }
                try? speechRecognizer.startListening()
            }
        }
    }
}
