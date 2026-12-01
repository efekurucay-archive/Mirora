import SwiftUI

extension Color {
    static let mirParchment = Color("Parchment")
    static let mirPlum = Color("Plum")
    static let mirViolet = Color("Violet")
    static let mirTeal = Color("Teal")
    static let mirSand = Color("Sand")

    static let mirPlum60 = Color("PlumOpacity60")
    static let mirPlum40 = Color("PlumOpacity40")
    static let mirPlum20 = Color("PlumOpacity20")
    static let mirPlum08 = Color("PlumOpacity08")
    static let mirPlum04 = Color("PlumOpacity04")
}

extension ShapeStyle where Self == Color {
    static var mirParchment: Color { Color("Parchment") }
    static var mirPlum: Color { Color("Plum") }
    static var mirViolet: Color { Color("Violet") }
    static var mirTeal: Color { Color("Teal") }
    static var mirSand: Color { Color("Sand") }
    static var mirPlum60: Color { Color("PlumOpacity60") }
    static var mirPlum40: Color { Color("PlumOpacity40") }
    static var mirPlum20: Color { Color("PlumOpacity20") }
    static var mirPlum08: Color { Color("PlumOpacity08") }
    static var mirPlum04: Color { Color("PlumOpacity04") }
}
