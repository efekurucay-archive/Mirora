import SwiftData
import Foundation

@Model
final class SymbolEntry {
    @Attribute(.unique) var name: String
    var firstSeenAt: Date
    var lastSeenAt: Date
    var occurrenceCount: Int

    init(name: String) {
        self.name = name
        self.firstSeenAt = Date()
        self.lastSeenAt = Date()
        self.occurrenceCount = 1
    }
}
