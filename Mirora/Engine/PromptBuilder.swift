import Foundation

enum PromptBuilder {
    static func build(dreamText: String, framework: Framework) -> String {
        let detectedSymbols = SymbolDatabase.shared.matchSymbols(in: dreamText, framework: framework)
        let dbContext = SymbolDatabase.shared.contextForLLM(symbols: detectedSymbols, framework: framework)

        return """
        \(frameworkInstruction(framework))

        \(dbContext.isEmpty ? "" : dbContext)
        ---

        RÜYA:
        \(dreamText)
        """
    }

    static func detectedSymbolNames(in dreamText: String, framework: Framework) -> [String] {
        SymbolDatabase.shared.matchSymbols(in: dreamText, framework: framework)
    }

    private static func frameworkInstruction(_ framework: Framework) -> String {
        switch framework {
        case .freud:
            return "Bu rüyayı Freudcu psikoanaliz geleneğinden yorumla."
        case .jung:
            return "Bu rüyayı Jungcu psikoloji geleneğinden yorumla."
        case .gestalt:
            return "Bu rüyayı Gestalt psikoloji geleneğinden yorumla."
        }
    }
}
