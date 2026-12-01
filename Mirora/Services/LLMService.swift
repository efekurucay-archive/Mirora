import Foundation

final class LLMService {
    nonisolated(unsafe) static let shared = LLMService()

    private let baseURL = URL(string: "https://api.mirora.app")!

    enum Tier: String, Codable { case free, premium, deep }

    func interpret(
        dreamText: String,
        framework: Framework,
        tier: Tier = .free
    ) async throws -> InterpretationResult {
        #if DEBUG
        if !UserDefaults.standard.bool(forKey: "useRealLLM") {
            return try await mockInterpret(dreamText: dreamText, framework: framework)
        }
        #endif

        var req = URLRequest(url: baseURL.appendingPathComponent("api/interpret"))
        req.httpMethod = "POST"
        req.setValue("Bearer \(AuthService.shared.currentToken() ?? "")", forHTTPHeaderField: "Authorization")
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")
        req.timeoutInterval = 35

        let symbolContext = SymbolDatabase.shared.contextForLLM(
            symbols: SymbolDatabase.shared.matchSymbols(in: dreamText, framework: framework),
            framework: framework
        )

        let body: [String: String] = [
            "dream_text": dreamText,
            "framework": framework.rawValue,
            "locale": Locale.current.identifier,
            "tier": tier.rawValue,
            "symbol_context": symbolContext,
        ]
        req.httpBody = try JSONEncoder().encode(body)

        let (data, response) = try await URLSession.shared.data(for: req)
        guard let http = response as? HTTPURLResponse else { throw LLMError.network }

        switch http.statusCode {
        case 200:
            return try JSONDecoder().decode(InterpretationResult.self, from: data)
        case 401:
            throw LLMError.unauthorized
        case 429:
            let err = try? JSONDecoder().decode(RateLimitErrorResponse.self, from: data)
            throw LLMError.rateLimit(upgrade: err?.upgrade ?? false)
        case 503:
            throw LLMError.serviceUnavailable
        default:
            throw LLMError.server(http.statusCode)
        }
    }

    #if DEBUG
    private func mockInterpret(dreamText: String, framework: Framework) async throws -> InterpretationResult {
        try await Task.sleep(for: .seconds(2))

        let symbols: [InterpretationSymbol]
        let interpretation: String
        let quote: String

        switch framework {
        case .jung:
            symbols = [
                InterpretationSymbol(symbol: "su", meaning: "bilinçdışı", position: 0),
                InterpretationSymbol(symbol: "ev", meaning: "psişe", position: 1),
                InterpretationSymbol(symbol: "kapı", meaning: "geçiş", position: 2),
            ]
            interpretation = """
            Rüyanda beliren **[[su:bilinçdışı]]**, kolektif bilinçdışının akışkan yüzünü \
            temsil ediyor olabilir. Jung'a göre su, dönüşümün ve yenilenmenin arketipsel \
            imgesidir — bilinçdışının derinliklerine yapılan bir dalış.

            **[[ev:psişe]]** ise psişenin kendisini simgeler. Evin içinde olmak, kendi iç \
            dünyanla yüzleşme anlamına gelir. **[[kapı:geçiş]]** kapanırken arkandan \
            kilitleniyor — bu, bireyleşme sürecinde geride bırakılan bir eşiği düşündürür.

            Bu rüya, bilinçdışının seni bir dönüşüm eşiğine çağırdığını fısıldıyor olabilir. \
            Geçiş dönemlerinde bu tür imgeler sıklaşır.
            """
            quote = "Kim kendi gölgesiyle yüzleşirse, aynı zamanda ışığına da dokunur."

        case .freud:
            symbols = [
                InterpretationSymbol(symbol: "su", meaning: "bilinçdışı arzu", position: 0),
                InterpretationSymbol(symbol: "ev", meaning: "anne figürü", position: 1),
                InterpretationSymbol(symbol: "kilit", meaning: "bastırma", position: 2),
            ]
            interpretation = """
            Rüyanda **[[su:bilinçdışı arzu]]**, bastırılmış arzuların sembolik bir dışavurumu \
            olarak okunabilir. Freud'a göre su, libidinal enerjinin akışını ve bilinçdışının \
            sıvı doğasını temsil eder.

            **[[ev:anne figürü]]** sıklıkla anne figürüyle ya da güvenlik arayışıyla \
            ilişkilendirilir. Evden çıkmak, bu güvenli alandan kopmayı simgeliyor olabilir. \
            **[[kilit:bastırma]]** ise bastırma mekanizmasının — geride bırakılanın bilinçli \
            olarak erişilemez kılınmasının — bir yansıması.

            Bu rüya, erken dönem deneyimlerin bugünkü duygu haritanı nasıl şekillendirdiğine \
            dair ipuçları taşıyor olabilir.
            """
            quote = "Rüyalar, bilinçdışına giden kral yoludur."

        case .gestalt:
            symbols = [
                InterpretationSymbol(symbol: "su", meaning: "bütünün akışkan parçası", position: 0),
                InterpretationSymbol(symbol: "ev", meaning: "barınak olarak ben", position: 1),
                InterpretationSymbol(symbol: "kapı", meaning: "sınır", position: 2),
            ]
            interpretation = """
            Gestalt yaklaşımında rüyandaki her unsur senin bir parçandır. \
            **[[su:bütünün akışkan parçası]]** — sen o susun. Akışkan, kuşatan, bazen \
            boğan ama her zaman var olan bir yanın.

            **[[ev:barınak olarak ben]]** — sen o evsin. Koruyucu, sınırlayan, içinde \
            tuttuğun her şeyle birlikte bir bütün. **[[kapı:sınır]]** kapandığında \
            arkandan kilitlenen şey, kendinle arana koyduğun mesafe olabilir.

            Bu rüya seni şu soruyla yüzleştiriyor: neyin kapısını kapatıyorsun ve \
            o kapının ardında ne kalıyor?
            """
            quote = "Farkındalık, kendi başına iyileştiricidir."
        }

        return InterpretationResult(
            interpretation: interpretation,
            symbols: symbols,
            pullQuote: quote,
            modelUsed: "mock/\(framework.rawValue)"
        )
    }
    #endif
}

struct InterpretationResult: Codable, Identifiable {
    var id: String { interpretation.prefix(20) + (modelUsed) }
    let interpretation: String
    let symbols: [InterpretationSymbol]
    let pullQuote: String?
    let modelUsed: String

    enum CodingKeys: String, CodingKey {
        case interpretation, symbols
        case pullQuote = "pull_quote"
        case modelUsed = "model_used"
    }
}

struct RateLimitErrorResponse: Codable {
    let upgrade: Bool
    let resetAt: String
}

enum LLMError: Error {
    case network
    case unauthorized
    case rateLimit(upgrade: Bool)
    case serviceUnavailable
    case server(Int)
}
