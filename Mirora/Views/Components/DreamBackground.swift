import SwiftUI

struct DreamBackground<Content: View>: View {
    let timeOfDay: TimeOfDay
    @ViewBuilder let content: () -> Content

    var body: some View {
        ZStack {
            backgroundGradient
            content()
        }
    }

    private var backgroundGradient: some View {
        let colors: [Color] = switch timeOfDay {
        case .morning: [.mirParchment, .mirParchment.opacity(0.95)]
        case .evening: [.mirParchment, .mirPlum.opacity(0.08)]
        }
        return LinearGradient(colors: colors, startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
    }
}
