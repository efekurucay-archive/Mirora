import Foundation
import Observation

@Observable
final class AuthService: @unchecked Sendable {
    static let shared = AuthService()

    enum AuthProvider { case apple, google, email }
    enum AuthState: Equatable {
        case loggedOut
        case loggedIn(UserProfile)
        case loading

        static func == (lhs: AuthState, rhs: AuthState) -> Bool {
            switch (lhs, rhs) {
            case (.loggedOut, .loggedOut), (.loading, .loading): return true
            case (.loggedIn(let a), .loggedIn(let b)): return a.id == b.id
            default: return false
            }
        }
    }

    var state: AuthState = .loading

    private init() {
        Task { @MainActor [weak self] in
            await self?.checkExistingAuth()
        }
    }

    func signIn(with provider: AuthProvider, email: String? = nil, password: String? = nil) async throws {
        state = .loading
        let profile = UserProfile(
            id: UUID().uuidString,
            email: email,
            displayName: nil,
            primaryFramework: .jung,
            tier: .free,
            createdAt: Date()
        )
        state = .loggedIn(profile)
    }

    func signOut() async {
        KeychainService.shared.deleteToken()
        state = .loggedOut
    }

    func currentToken() -> String? {
        KeychainService.shared.loadToken()
    }

    private func checkExistingAuth() async {
        #if DEBUG
        if UserDefaults.standard.bool(forKey: "debugSkipAuth") {
            state = .loggedIn(UserProfile(
                id: "debug", email: "debug@mirora.app",
                displayName: "Debug", primaryFramework: .jung,
                tier: .free, createdAt: Date()
            ))
            return
        }
        #endif
        if let token = KeychainService.shared.loadToken() {
            _ = token
            state = .loggedOut
        } else {
            state = .loggedOut
        }
    }
}
