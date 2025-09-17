// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation
import CryptoKit

public struct TrialSPM {
    public static func sha256(_ input: String) -> String {
        let inputData = Data(input.utf8)
        let hashed = SHA256.hash(data: inputData)
        return hashed.map { String(format: "%02x", $0) }.joined()
    }

    public static func generateToken(length: Int = 32) -> String {
        let characters = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
        return String((0..<length).compactMap { _ in characters.randomElement() })
    }

    public static func hmacSHA256(message: String, key: String) -> String {
        let keyData = SymmetricKey(data: Data(key.utf8))
        let authCode = HMAC<SHA256>.authenticationCode(for: Data(message.utf8), using: keyData)
        return Data(authCode).map { String(format: "%02hhx", $0) }.joined()
    }
}
