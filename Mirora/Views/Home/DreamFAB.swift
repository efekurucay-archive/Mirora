import SwiftUI

struct DreamFAB: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: "plus")
                .font(.system(size: 24, weight: .medium))
                .foregroundStyle(.mirParchment)
                .frame(width: 56, height: 56)
                .background(Color.mirViolet, in: Circle())
                .shadow(color: .mirViolet.opacity(0.3), radius: 12, y: 6)
                .accessibilityLabel("Yeni rüya ekle")
        }
    }
}
