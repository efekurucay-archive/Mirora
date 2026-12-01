import SwiftData
import Foundation

@Model
final class Dream {
    @Attribute(.unique) var id: UUID
    var createdAt: Date
    var encryptedText: Data
    var wrappedDataKey: Data
    var detectedSymbols: [String]
    var primaryFramework: String
    @Relationship(deleteRule: .cascade) var interpretations: [Interpretation]
    var dominantTone: String?
    var wordCount: Int
    var preview: String

    init(text: String, primaryFramework: String) {
        self.id = UUID()
        self.createdAt = Date()
        self.primaryFramework = primaryFramework
        self.detectedSymbols = []
        self.interpretations = []
        self.wordCount = text.split(separator: " ").count
        self.preview = String(text.prefix(80))
        self.encryptedText = Data()
        self.wrappedDataKey = Data()
    }
}
