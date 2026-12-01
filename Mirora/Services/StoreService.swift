import StoreKit

@Observable
final class StoreService {
    nonisolated(unsafe) static let shared = StoreService()

    var products: [Product] = []
    var purchasedProductIDs: Set<String> = []
    var isPremium: Bool { !purchasedProductIDs.isEmpty }

    private let productIDs = [
        "com.mirora.app.derin.yearly",
        "com.mirora.app.derin.monthly",
    ]

    func loadProducts() async {
        do {
            products = try await Product.products(for: productIDs)
        } catch {
            print("Failed to load products: \(error)")
        }
    }

    func purchase(_ product: Product) async throws -> Bool {
        let result = try await product.purchase()
        switch result {
        case .success(let verification):
            let transaction = try checkVerified(verification)
            await transaction.finish()
            purchasedProductIDs.insert(product.id)
            return true
        case .userCancelled, .pending:
            return false
        @unknown default:
            return false
        }
    }

    func restorePurchases() async {
        for await result in Transaction.currentEntitlements {
            if let transaction = try? checkVerified(result) {
                purchasedProductIDs.insert(transaction.productID)
            }
        }
    }

    private func checkVerified<T>(_ result: VerificationResult<T>) throws -> T {
        switch result {
        case .unverified:
            throw StoreError.verificationFailed
        case .verified(let item):
            return item
        }
    }
}

enum StoreError: Error {
    case verificationFailed
}
