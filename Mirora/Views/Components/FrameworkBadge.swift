import SwiftUI

struct FrameworkBadge: View {
    let framework: Framework
    var size: BadgeSize = .regular

    enum BadgeSize {
        case small, regular, large

        var font: Font {
            switch self {
            case .small: .mirCaption
            case .regular: .mirCaptionMedium
            case .large: .mirFootnote
            }
        }

        var padding: EdgeInsets {
            switch self {
            case .small: EdgeInsets(top: 3, leading: 8, bottom: 3, trailing: 8)
            case .regular: EdgeInsets(top: 4, leading: 10, bottom: 4, trailing: 10)
            case .large: EdgeInsets(top: 6, leading: 14, bottom: 6, trailing: 14)
            }
        }
    }

    var body: some View {
        Text(framework.displayName)
            .font(size.font)
            .foregroundStyle(framework.color)
            .padding(size.padding)
            .background(framework.color.opacity(0.12), in: .capsule)
            .accessibilityLabel("\(framework.displayName) okulu")
    }
}
