import SwiftData
import Foundation

@Model
final class Interpretation {
    @Attribute(.unique) var id: UUID
    var framework: String
    var encryptedBody: Data
    var wrappedDataKey: Data
    var symbols: [InterpretationSymbol]
    var pullQuote: String?
    var createdAt: Date

    @Relationship(inverse: \Dream.interpretations) var dream: Dream?

    init(framework: String) {
        self.id = UUID()
        self.framework = framework
        self.symbols = []
        self.createdAt = Date()
        self.encryptedBody = Data()
        self.wrappedDataKey = Data()
    }
}

struct InterpretationSymbol: Codable, Hashable {
    let symbol: String
    let meaning: String
    let position: Int
}
