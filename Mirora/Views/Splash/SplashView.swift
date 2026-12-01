import SwiftUI

struct SplashView: View {
    @State private var opacity = 0.0

    var body: some View {
        DreamBackground(timeOfDay: .morning) {
            VStack(spacing: Spacing.lg) {
                MiroraMark(size: 72, color: .mirPlum)
                MiroraWordmark(size: 24)
            }
            .opacity(opacity)
            .onAppear {
                withAnimation(.easeIn(duration: 0.6)) {
                    opacity = 1
                }
            }
        }
    }
}
