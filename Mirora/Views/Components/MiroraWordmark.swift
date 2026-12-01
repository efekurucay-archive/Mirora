import SwiftUI

struct MiroraWordmark: View {
    var size: CGFloat = 16

    var body: some View {
        Text("Mirora")
            .font(.custom("Fraunces9pt-Regular", size: size))
            .foregroundStyle(.mirPlum)
            .tracking(-0.4)
    }
}
