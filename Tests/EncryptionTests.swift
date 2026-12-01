import Testing
@testable import Mirora

@Test func encryptDecryptRoundtrip() throws {
    let service = EncryptionService.shared
    let original = "Su dolu bir evden çıkıyorum. Kapı kilitleniyor arkamdan."

    let (ciphertext, wrappedKey) = try service.encrypt(original)
    let decrypted = try service.decrypt(ciphertext: ciphertext, wrappedKey: wrappedKey)

    #expect(decrypted == original)
}

@Test func encryptProducesDifferentCiphertexts() throws {
    let service = EncryptionService.shared
    let text = "Aynı rüya"

    let (ct1, _) = try service.encrypt(text)
    let (ct2, _) = try service.encrypt(text)

    #expect(ct1 != ct2)
}

@Test func encryptEmptyString() throws {
    let service = EncryptionService.shared
    let (ct, key) = try service.encrypt("")
    let decrypted = try service.decrypt(ciphertext: ct, wrappedKey: key)
    #expect(decrypted == "")
}

@Test func encryptLongTurkishText() throws {
    let service = EncryptionService.shared
    let long = String(repeating: "Rüyamda denizin altında yürüyordum. ", count: 200)
    let (ct, key) = try service.encrypt(long)
    let decrypted = try service.decrypt(ciphertext: ct, wrappedKey: key)
    #expect(decrypted == long)
}

@Test func decryptWithWrongKeyFails() throws {
    let service = EncryptionService.shared
    let (ct, _) = try service.encrypt("gizli metin")
    let (_, wrongKey) = try service.encrypt("başka metin")

    #expect(throws: (any Error).self) {
        _ = try service.decrypt(ciphertext: ct, wrappedKey: wrongKey)
    }
}
