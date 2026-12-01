import Foundation

enum Tone: String, CaseIterable, Codable {
    case anxiety = "endise"
    case curiosity = "merak"
    case peace = "huzur"
    case sadness = "uzuntu"
    case other = "diger"

    var displayName: String {
        switch self {
        case .anxiety: "Endişe"
        case .curiosity: "Merak"
        case .peace: "Huzur"
        case .sadness: "Üzüntü"
        case .other: "Diğer"
        }
    }
}
