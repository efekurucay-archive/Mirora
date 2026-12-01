import Testing
@testable import Mirora

@Test func emptyDreamsReturnsDefaultInsights() {
    let analyzer = PatternAnalyzer()
    let insights = analyzer.analyze(dreams: [])
    #expect(insights.topSymbols.isEmpty)
    #expect(insights.insightQuote == "İçgörü için biraz daha rüya gerekli.")
}

@Test func symbolExtractionFromText() {
    let text = """
    Rüyanda **[[su:bilinçdışı]]** belirgin. **[[ev:psişe]]** de var.
    Son olarak **[[anahtar:çözüm]]** görülüyor.
    """
    let symbols = SymbolExtractor.extract(from: text)
    #expect(symbols == ["su", "ev", "anahtar"])
}

@Test func symbolExtractionEmptyText() {
    let symbols = SymbolExtractor.extract(from: "Hiç sembol yok burada.")
    #expect(symbols.isEmpty)
}

@Test func frameworkEnumProperties() {
    #expect(Framework.freud.displayName == "Freud")
    #expect(Framework.jung.displayName == "Jung")
    #expect(Framework.gestalt.displayName == "Gestalt")
    #expect(Framework.allCases.count == 3)
}

@Test func toneEnumProperties() {
    #expect(Tone.anxiety.displayName == "Endişe")
    #expect(Tone.peace.rawValue == "huzur")
    #expect(Tone.allCases.count == 5)
}
