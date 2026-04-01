//
//  KeychainManager.swift
//  SkyCipherKit
//
//  Created by skyler peterson on 3/31/26.
//


import Foundation
import Security

struct KeychainManager {

    static func save(_ data: Data, for profile: CryptoProfile) throws {
        guard case let .keychain(access) = profile.storage else { return }

        let query: [String: Any] = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: profile.namespace,
            kSecAttrAccessible: access.secAttr,
            kSecValueData: data
        ]

        SecItemDelete(query as CFDictionary)
        let status = SecItemAdd(query as CFDictionary, nil)

        guard status == errSecSuccess else {
            throw SkyCipherError.keychainFailure(status)
        }
    }

    static func load(_ key: String) -> Data? {
        let query: [String: Any] = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: key,
            kSecReturnData: true,
            kSecMatchLimit: kSecMatchLimitOne
        ]

        var result: AnyObject?
        SecItemCopyMatching(query as CFDictionary, &result)

        return result as? Data
    }
}
