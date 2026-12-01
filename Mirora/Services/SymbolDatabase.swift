import Foundation

final class SymbolDatabase {
    nonisolated(unsafe) static let shared = SymbolDatabase()

    private var freudSymbols: [SymbolDBEntry] = []
    private var jungSymbols: [JungSymbolEntry] = []
    private var gestaltSymbols: [GestaltSymbolEntry] = []

    private var freudQuotes: [QuoteEntry] = []
    private var jungQuotes: [QuoteEntry] = []
    private var gestaltQuotes: [QuoteEntry] = []

    private var freudScenarios: [ScenarioEntry] = []
    private var jungScenarios: [JungScenarioEntry] = []
    private var gestaltScenarios: [GestaltScenarioEntry] = []

    private var jungArchetypes: [ArchetypeEntry] = []
    private var contactInterruptions: [ContactInterruptionEntry] = []

    private init() {
        loadAll()
    }

    // MARK: - Symbol Lookup

    func symbol(named name: String, framework: Framework) -> AnySymbolEntry? {
        let lowered = name.lowercased()
        switch framework {
        case .freud:
            return freudSymbols.first { $0.name.lowercased() == lowered }.map { .freud($0) }
        case .jung:
            return jungSymbols.first { $0.name.lowercased() == lowered }.map { .jung($0) }
        case .gestalt:
            return gestaltSymbols.first { $0.name.lowercased() == lowered }.map { .gestalt($0) }
        }
    }

    func allSymbolNames(for framework: Framework) -> [String] {
        switch framework {
        case .freud: return freudSymbols.map(\.name)
        case .jung: return jungSymbols.map(\.name)
        case .gestalt: return gestaltSymbols.map(\.name)
        }
    }

    func matchSymbols(in text: String, framework: Framework) -> [String] {
        let words = Set(text.lowercased().components(separatedBy: .whitespacesAndNewlines))
        let names = allSymbolNames(for: framework).map { $0.lowercased() }
        return names.filter { words.contains($0) }
    }

    // MARK: - Quotes

    func randomQuote(for framework: Framework) -> QuoteEntry? {
        switch framework {
        case .freud: return freudQuotes.randomElement()
        case .jung: return jungQuotes.randomElement()
        case .gestalt: return gestaltQuotes.randomElement()
        }
    }

    func quotes(for framework: Framework) -> [QuoteEntry] {
        switch framework {
        case .freud: return freudQuotes
        case .jung: return jungQuotes
        case .gestalt: return gestaltQuotes
        }
    }

    // MARK: - Scenarios

    func matchScenario(keywords: [String], framework: Framework) -> String? {
        let lowered = Set(keywords.map { $0.lowercased() })
        switch framework {
        case .freud:
            return freudScenarios.first { scenario in
                scenario.relatedSymbols.contains { lowered.contains($0.lowercased()) }
            }?.interpretation
        case .jung:
            return jungScenarios.first { scenario in
                scenario.relatedSymbols.contains { lowered.contains($0.lowercased()) }
            }?.interpretation
        case .gestalt:
            return gestaltScenarios.first { scenario in
                !scenario.explorationQuestions.isEmpty
            }?.interpretation
        }
    }

    // MARK: - Jung Archetypes

    func archetype(named name: String) -> ArchetypeEntry? {
        jungArchetypes.first { $0.name.lowercased() == name.lowercased() }
    }

    var allArchetypes: [ArchetypeEntry] { jungArchetypes }

    // MARK: - Gestalt Contact Interruptions

    var allContactInterruptions: [ContactInterruptionEntry] { contactInterruptions }

    // MARK: - LLM Context Builder

    func contextForLLM(symbols: [String], framework: Framework) -> String {
        var context = "SEMBOL VERİTABANINDAN BAĞLAM:\n\n"

        for name in symbols {
            guard let entry = symbol(named: name, framework: framework) else { continue }

            switch entry {
            case .freud(let s):
                context += "[\(s.name)] \(s.coreMeaning)\n\(s.detailedDescription)\n\n"
            case .jung(let s):
                context += "[\(s.name)] \(s.coreMeaning)\nArketip: \(s.archetypeConnection.joined(separator: ", "))\n\(s.detailedDescription)\n\n"
            case .gestalt(let s):
                context += "[\(s.name)] \(s.gestaltPerspective)\n\"\(s.youAreStatement)\"\n\n"
            }
        }

        return context
    }

    // MARK: - Loading

    private func loadAll() {
        freudSymbols = load("symbols_freud") ?? []
        jungSymbols = load("symbols_jung") ?? []
        gestaltSymbols = load("symbols_gestalt") ?? []

        freudQuotes = load("quotes_freud") ?? []
        jungQuotes = load("quotes_jung") ?? []
        gestaltQuotes = load("quotes_gestalt") ?? []

        freudScenarios = load("scenarios_freud") ?? []
        jungScenarios = load("scenarios_jung") ?? []
        gestaltScenarios = load("scenarios_gestalt") ?? []

        jungArchetypes = load("archetypes_jung") ?? []
        contactInterruptions = load("contact_interruptions") ?? []
    }

    private func load<T: Decodable>(_ name: String) -> T? {
        guard let url = Bundle.main.url(forResource: name, withExtension: "json", subdirectory: "Data") else {
            return nil
        }
        guard let data = try? Data(contentsOf: url) else { return nil }
        return try? JSONDecoder().decode(T.self, from: data)
    }
}

// MARK: - Wrapper Enum

enum AnySymbolEntry {
    case freud(SymbolDBEntry)
    case jung(JungSymbolEntry)
    case gestalt(GestaltSymbolEntry)

    var name: String {
        switch self {
        case .freud(let s): s.name
        case .jung(let s): s.name
        case .gestalt(let s): s.name
        }
    }

    var coreMeaning: String {
        switch self {
        case .freud(let s): s.coreMeaning
        case .jung(let s): s.coreMeaning
        case .gestalt(let s): s.gestaltPerspective
        }
    }

    var sampleInterpretation: String {
        switch self {
        case .freud(let s): s.sampleInterpretation
        case .jung(let s): s.sampleInterpretation
        case .gestalt(let s): s.sampleInterpretation
        }
    }
}

// MARK: - Freud Models

struct SymbolDBEntry: Codable {
    let name: String
    let nameEN: String
    let category: String
    let coreMeaning: String
    let detailedDescription: String
    let relatedConcepts: [String]
    let coOccurringSymbols: [String]
    let emotionalTone: [String]
    let sourceReference: String
    let sampleInterpretation: String
}

// MARK: - Jung Models

struct JungSymbolEntry: Codable {
    let name: String
    let nameEN: String
    let category: String
    let coreMeaning: String
    let detailedDescription: String
    let archetypeConnection: [String]
    let individuationContext: String
    let collectiveLayer: String
    let coOccurringSymbols: [String]
    let mythologicalParallels: [String]
    let emotionalTone: [String]
    let sourceReference: String
    let sampleInterpretation: String
}

struct ArchetypeEntry: Codable {
    let name: String
    let nameEN: String
    let definition: String
    let dreamManifestations: [String]
    let relatedSymbols: [String]
    let individuationRole: String
    let dangerIfSuppressed: String
}

// MARK: - Gestalt Models

struct GestaltSymbolEntry: Codable {
    let name: String
    let nameEN: String
    let category: String
    let gestaltPerspective: String
    let youAreStatement: String
    let explorationQuestions: [String]
    let polarities: [String]
    let contactDynamic: String
    let integrationHint: String
    let coOccurringSymbols: [String]
    let emotionalTone: [String]
    let sampleInterpretation: String
}

struct ContactInterruptionEntry: Codable {
    let name: String
    let nameTR: String
    let definition: String
    let dreamManifestations: [String]
    let relatedSymbols: [String]
    let awarenessQuestion: String
}

// MARK: - Shared Models

struct QuoteEntry: Codable {
    let textTR: String
    let textOriginal: String
    let source: String
    let usageContext: String
}

struct ScenarioEntry: Codable {
    let name: String
    let nameEN: String
    let interpretation: String
    let keyConcepts: [String]
    let relatedSymbols: [String]
}

struct JungScenarioEntry: Codable {
    let name: String
    let nameEN: String
    let interpretation: String
    let keyArchetypes: [String]
    let relatedSymbols: [String]
    let individuationMessage: String
}

struct GestaltScenarioEntry: Codable {
    let name: String
    let nameEN: String
    let interpretation: String
    let polarity: String
    let explorationQuestions: [String]
    let integrationPath: String
}
