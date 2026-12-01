import Foundation

final class ICloudService {
    nonisolated(unsafe) static let shared = ICloudService()

    var isAvailable: Bool {
        FileManager.default.ubiquityIdentityToken != nil
    }

    // TODO: FAZ v1.1 — CloudKit sync for premium users
}
