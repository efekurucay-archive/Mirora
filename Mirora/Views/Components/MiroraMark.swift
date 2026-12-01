import SwiftUI

struct MiroraMark: View {
    var size: CGFloat = 56
    var color: Color = .mirPlum

    @State private var breathing = false

    var body: some View {
        Image(systemName: "moon.haze.circle.fill")
            .font(.system(size: size))
            .foregroundStyle(color)
            .scaleEffect(breathing ? 1.05 : 0.98)
            .onAppear {
                withAnimation(.easeInOut(duration: 3.5).repeatForever(autoreverses: true)) {
                    breathing = true
                }
            }
    }
}
