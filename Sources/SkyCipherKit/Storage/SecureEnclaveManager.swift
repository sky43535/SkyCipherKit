//
//  SecureEnclaveManager.swift
//  SkyCipherKit
//
//  Created by skyler peterson on 3/31/26.
//


import Foundation
import CryptoKit

struct SecureEnclaveManager {

    private static var cache: [String: P256.Signing.PrivateKey] = [:]

    static func signingKey(for profile: CryptoProfile) throws -> P256.Signing.PrivateKey {
        if let key = cache[profile.namespace] {
            return key
        }

        let key = try P256.Signing.PrivateKey()
        cache[profile.namespace] = key
        return key
    }
}
