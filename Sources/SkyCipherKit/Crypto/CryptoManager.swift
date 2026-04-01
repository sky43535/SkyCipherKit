//
//  CryptoManager.swift
//  SkyCipherKit
//
//  Created by skyler peterson on 3/31/26.
//

import Foundation
import CryptoKit

struct CryptoManager {

    // MARK: - Symmetric

    private static func symmetricKey(for profile: CryptoProfile) throws -> SymmetricKey {
        if let data = KeychainManager.load(profile.namespace) {
            return SymmetricKey(data: data)
        }

        let key = SymmetricKey(size: .bits256)
        let data = key.withUnsafeBytes { Data($0) }

        try KeychainManager.save(data, for: profile)
        return key
    }

    static func encrypt(_ data: Data, profile: CryptoProfile) throws -> Data {
        guard profile.crypto == .symmetric else {
            throw SkyCipherError.invalidCryptoType
        }

        let key = try symmetricKey(for: profile)

        let sealed = try AES.GCM.seal(data, using: key)
        return sealed.combined!
    }

    static func decrypt(_ data: Data, profile: CryptoProfile) throws -> Data {
        guard profile.crypto == .symmetric else {
            throw SkyCipherError.invalidCryptoType
        }

        let key = try symmetricKey(for: profile)
        let box = try AES.GCM.SealedBox(combined: data)
        return try AES.GCM.open(box, using: key)
    }

    // MARK: - Signing

    static func sign(_ data: Data, profile: CryptoProfile) throws -> Data {
        guard profile.crypto == .signing else {
            throw SkyCipherError.invalidCryptoType
        }

        let key = try SecureEnclaveManager.signingKey(for: profile)
        return try key.signature(for: data).derRepresentation
    }

    static func verify(_ data: Data, signature: Data, profile: CryptoProfile) throws -> Bool {
        guard profile.crypto == .signing else {
            throw SkyCipherError.invalidCryptoType
        }

        let key = try SecureEnclaveManager.signingKey(for: profile)
        let sig = try P256.Signing.ECDSASignature(derRepresentation: signature)

        return key.publicKey.isValidSignature(sig, for: data)
    }
}
