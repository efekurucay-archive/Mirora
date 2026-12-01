import SwiftUI

struct BreathingOrb: View {
    let size: CGFloat
    let color: Color
    var slow: Bool = false

    @State private var scale: CGFloat = 0.95
    @State private var opacity: Double = 0.55

    var body: some View {
        Circle()
            .fill(
                RadialGradient(
                    gradient: Gradient(colors: [color.opacity(0.9), color.opacity(0)]),
                    center: .center,
                    startRadius: 0,
                    endRadius: size / 2
                )
            )
            .frame(width: size, height: size)
            .scaleEffect(scale)
            .opacity(opacity)
            .blur(radius: 12)
            .onAppear {
                let duration = slow ? 5.0 : 3.5
                withAnimation(.easeInOut(duration: duration).repeatForever(autoreverses: true)) {
                    scale = slow ? 1.15 : 1.08
                    opacity = slow ? 0.8 : 0.9
                }
            }
            .allowsHitTesting(false)
            .accessibilityHidden(true)
    }
}
