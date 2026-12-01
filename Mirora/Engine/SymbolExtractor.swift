import Foundation

enum SymbolExtractor {
    static func extract(from text: String) -> [String] {
        let regex = try? NSRegularExpression(pattern: #"\*\*\[\[(.+?):.+?\]\]\*\*"#)
        let range = NSRange(text.startIndex..., in: text)
        let matches = regex?.matches(in: text, range: range) ?? []

        return matches.compactMap { match in
            guard let range = Range(match.range(at: 1), in: text) else { return nil }
            return String(text[range]).trimmingCharacters(in: .whitespaces)
        }
    }
}
