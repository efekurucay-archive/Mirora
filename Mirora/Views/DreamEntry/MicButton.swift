import SwiftUI

struct MicButton: View {
    let isListening: Bool
    let action: () -> Void

    @State private var pulse = false

    var body: some View {
        Button(action: action) {
            ZStack {
                if isListening {
                    Circle()
                        .fill(Color.mirViolet.opacity(0.2))
                        .frame(width: 44, height: 44)
                        .scaleEffect(pulse ? 1.3 : 1.0)
                        .onAppear {
                            withAnimation(.easeInOut(duration: 1.0).repeatForever()) {
                                pulse = true
                            }
                        }
                }

                Image(systemName: isListening ? "mic.fill" : "mic")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(isListening ? .mirViolet : .mirPlum)
                    .frame(width: 36, height: 36)
                    .background(.ultraThinMaterial, in: Circle())
            }
        }
        .accessibilityLabel(isListening ? "Dinlemeyi durdur" : "Sesle dikte et")
    }
}
