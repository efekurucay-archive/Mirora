import Foundation

struct UserProfile: Codable {
    var id: String
    var email: String?
    var displayName: String?
    var primaryFramework: Framework
    var tier: UserTier
    var createdAt: Date
}

enum UserTier: String, Codable {
    case free
    case premium
}
