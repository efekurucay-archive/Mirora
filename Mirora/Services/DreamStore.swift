import SwiftData
import Foundation

@MainActor
final class DreamStore {
    private let modelContext: ModelContext
    private let encryption = EncryptionService.shared

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    func saveDream(
        text: String,
        framework: Framework,
        interpretation: InterpretationResult? = nil
    ) throws -> Dream {
        let dream = Dream(text: text, primaryFramework: framework.rawValue)

        let encrypted = try encryption.encrypt(text)
        dream.encryptedText = encrypted.ciphertext
        dream.wrappedDataKey = encrypted.wrappedKey

        if let result = interpretation {
            let interp = Interpretation(framework: framework.rawValue)
            interp.symbols = result.symbols.enumerated().map { i, s in
                InterpretationSymbol(symbol: s.symbol, meaning: s.meaning, position: i)
            }
            interp.pullQuote = result.pullQuote

            if let bodyEncrypted = try? encryption.encrypt(result.interpretation) {
                interp.encryptedBody = bodyEncrypted.ciphertext
                interp.wrappedDataKey = bodyEncrypted.wrappedKey
            }

            dream.interpretations.append(interp)
            dream.detectedSymbols = result.symbols.map(\.symbol)
        }

        modelContext.insert(dream)
        try modelContext.save()

        upsertSymbols(dream.detectedSymbols)

        return dream
    }

    func decryptDreamText(_ dream: Dream) -> String? {
        try? encryption.decrypt(
            ciphertext: dream.encryptedText,
            wrappedKey: dream.wrappedDataKey
        )
    }

    func decryptInterpretation(_ interp: Interpretation) -> String? {
        try? encryption.decrypt(
            ciphertext: interp.encryptedBody,
            wrappedKey: interp.wrappedDataKey
        )
    }

    func deleteDream(_ dream: Dream) throws {
        modelContext.delete(dream)
        try modelContext.save()
    }

    func deleteAllData() throws {
        try modelContext.delete(model: Dream.self)
        try modelContext.delete(model: Interpretation.self)
        try modelContext.delete(model: SymbolEntry.self)
        try modelContext.save()
    }

    private func upsertSymbols(_ symbols: [String]) {
        for name in symbols {
            let predicate = #Predicate<SymbolEntry> { $0.name == name }
            let descriptor = FetchDescriptor(predicate: predicate)

            if let existing = try? modelContext.fetch(descriptor).first {
                existing.occurrenceCount += 1
                existing.lastSeenAt = Date()
            } else {
                modelContext.insert(SymbolEntry(name: name))
            }
        }
    }
}
