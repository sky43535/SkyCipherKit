//
//  SkyCipherError.swift
//  SkyCipherKit
//
//  Created by skyler peterson on 4/1/26.
//


import Foundation

public enum SkyCipherError: Error, CustomStringConvertible {

    case notInitialized
    case invalidProfileFile
    case noProfiles
    case profileNotFound(String)
    case invalidCryptoType
    case keychainFailure(OSStatus)
    case encryptionFailed
    case decryptionFailed
    case signingFailed
    case verificationFailed

    public var description: String {
        switch self {
        case .notInitialized:
            return "SkyCipherKit not initialized. Call initialize() in @main."
        case .invalidProfileFile:
            return "Invalid profile file. Must be CryptoProfiles.swift."
        case .noProfiles:
            return "No profiles defined."
        case .profileNotFound(let id):
            return "Profile '\(id)' not found."
        case .invalidCryptoType:
            return "Invalid crypto type for this operation."
        case .keychainFailure(let status):
            return "Keychain error: \(status)"
        case .encryptionFailed:
            return "Encryption failed."
        case .decryptionFailed:
            return "Decryption failed."
        case .signingFailed:
            return "Signing failed."
        case .verificationFailed:
            return "Signature verification failed."
        }
    }
}