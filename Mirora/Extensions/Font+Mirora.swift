import SwiftUI

extension Font {
    // Fraunces serif — PostScript names from static TTF files
    private static func fraunces(_ size: CGFloat) -> Font {
        .custom("Fraunces9pt-Regular", size: size)
    }
    private static func frauncesLight(_ size: CGFloat) -> Font {
        .custom("Fraunces9pt-Light", size: size)
    }
    private static func frauncesItalic(_ size: CGFloat) -> Font {
        .custom("Fraunces9pt-Italic", size: size)
    }
    private static func frauncesMedium(_ size: CGFloat) -> Font {
        .custom("Fraunces9pt-SemiBold", size: size)
    }

    static let mirDisplay = fraunces(48)
    static let mirLargeTitle = fraunces(34)
    static let mirTitle = fraunces(30)
    static let mirTitleSecondary = frauncesItalic(26)
    static let mirHeadline = fraunces(22)
    static let mirBodySerif = fraunces(17)
    static let mirBodySerifItalic = frauncesItalic(15)

    static let mirBody = Font.system(size: 17, weight: .regular)
    static let mirCallout = Font.system(size: 16, weight: .regular)
    static let mirSubhead = Font.system(size: 15, weight: .regular)
    static let mirFootnote = Font.system(size: 13, weight: .regular)
    static let mirCaption = Font.system(size: 11, weight: .regular)
    static let mirCaptionMedium = Font.system(size: 11, weight: .medium)
}
