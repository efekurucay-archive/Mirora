import Foundation

enum InterpretationParser {
    static func parse(_ result: InterpretationResult, framework: Framework) -> Interpretation {
        let interp = Interpretation(framework: framework.rawValue)
        interp.symbols = result.symbols.enumerated().map { i, s in
            InterpretationSymbol(symbol: s.symbol, meaning: s.meaning, position: i)
        }
        interp.pullQuote = result.pullQuote
        return interp
    }
}
