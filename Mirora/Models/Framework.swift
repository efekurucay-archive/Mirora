import SwiftUI

enum Framework: String, CaseIterable, Codable, Identifiable {
    case freud, jung, gestalt

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .freud: "Freud"
        case .jung: "Jung"
        case .gestalt: "Gestalt"
        }
    }

    var description: String {
        switch self {
        case .freud: "Rüyaları bilinçdışı arzuların, bastırılmış duyguların dili olarak okur."
        case .jung: "Arketipler ve kolektif bilinçdışı üzerinden sembolik anlamları arar."
        case .gestalt: "Her sembolü rüyayı görenin bir parçası olarak ele alır; bütünü vurgular."
        }
    }

    var color: Color {
        switch self {
        case .freud: .mirViolet
        case .jung: .mirTeal
        case .gestalt: .mirSand
        }
    }
}
