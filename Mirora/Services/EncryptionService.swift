import CryptoKit
import Foundation

final class EncryptionService {
    nonisolated(unsafe) static let shared = EncryptionService()

    private let masterKeyTag = "com.mirora.masterkey"

    private lazy var masterKey: SymmetricKey = {
        KeychainService.shared.loadOrCreateMasterKey(tag: masterKeyTag)
    }()

    func encrypt(_ plaintext: String) throws -> (ciphertext: Data, wrappedKey: Data) {
        let dataKey = SymmetricKey(size: .bits256)
        guard let plaintextData = plaintext.data(using: .utf8) else {
            throw EncryptionError.encodingFailed
        }

        let sealed = try AES.GCM.seal(plaintextData, using: dataKey)
        guard let ciphertext = sealed.combined else {
            throw EncryptionError.sealFailed
        }

        let dataKeyBytes = dataKey.withUnsafeBytes { Data($0) }
        let wrappedSealed = try AES.GCM.seal(dataKeyBytes, using: masterKey)
        guard let wrappedKey = wrappedSealed.combined else {
            throw EncryptionError.sealFailed
        }

        return (ciphertext, wrappedKey)
    }

    func decrypt(ciphertext: Data, wrappedKey: Data) throws -> String {
        let wrappedBox = try AES.GCM.SealedBox(combined: wrappedKey)
        let dataKeyBytes = try AES.GCM.open(wrappedBox, using: masterKey)
        let dataKey = SymmetricKey(data: dataKeyBytes)

        let box = try AES.GCM.SealedBox(combined: ciphertext)
        let plaintextData = try AES.GCM.open(box, using: dataKey)

        guard let text = String(data: plaintextData, encoding: .utf8) else {
            throw EncryptionError.decodingFailed
        }
        return text
    }
}

enum EncryptionError: Error {
    case encodingFailed
    case decodingFailed
    case sealFailed
}
