import SwiftData
import Foundation

@MainActor
final class DataExporter {
    private let modelContext: ModelContext
    private let encryption = EncryptionService.shared

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    func exportJSON() throws -> Data {
        let descriptor = FetchDescriptor<Dream>(sortBy: [SortDescriptor(\.createdAt, order: .reverse)])
        let dreams = try modelContext.fetch(descriptor)

        let entries = dreams.compactMap { dream -> ExportEntry? in
            guard let text = try? encryption.decrypt(
                ciphertext: dream.encryptedText,
                wrappedKey: dream.wrappedDataKey
            ) else { return nil }

            let interpretations = dream.interpretations.compactMap { interp -> ExportInterpretation? in
                let body = try? encryption.decrypt(
                    ciphertext: interp.encryptedBody,
                    wrappedKey: interp.wrappedDataKey
                )
                return ExportInterpretation(
                    framework: interp.framework,
                    body: body ?? "",
                    symbols: interp.symbols.map { "\($0.symbol): \($0.meaning)" },
                    pullQuote: interp.pullQuote,
                    createdAt: interp.createdAt
                )
            }

            return ExportEntry(
                id: dream.id,
                createdAt: dream.createdAt,
                text: text,
                framework: dream.primaryFramework,
                symbols: dream.detectedSymbols,
                tone: dream.dominantTone,
                interpretations: interpretations
            )
        }

        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        return try encoder.encode(entries)
    }
}

private struct ExportEntry: Codable {
    let id: UUID
    let createdAt: Date
    let text: String
    let framework: String
    let symbols: [String]
    let tone: String?
    let interpretations: [ExportInterpretation]
}

private struct ExportInterpretation: Codable {
    let framework: String
    let body: String
    let symbols: [String]
    let pullQuote: String?
    let createdAt: Date
}
