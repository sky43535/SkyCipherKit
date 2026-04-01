//
//  CryptoProfile.swift
//  SkyCipherKit
//
//  Created by skyler peterson on 3/31/26.
//


import Foundation

public struct CryptoProfile {
    public let id: ProfileID
    public let namespace: String
    public let crypto: CryptoType
    public let storage: StorageOption
    public let epochs: EpochOption

    public static func profile(
        _ id: ProfileID,
        namespace: String,
        crypto: CryptoType,
        storage: StorageOption,
        epochs: EpochOption
    ) -> CryptoProfile {
        return CryptoProfile(
            id: id,
            namespace: namespace,
            crypto: crypto,
            storage: storage,
            epochs: epochs
        )
    }
}

public protocol CryptoProfileSet {
    static var profiles: [CryptoProfile] { get }
    static var filename: String { get }
}

public typealias ProfileID = String

// MARK: - Types

public enum CryptoType {
    case symmetric
    case signing
}

public enum StorageOption {
    case keychain(access: KeychainAccess)
    case secureEnclave
}

public enum KeychainAccess {
    case whenUnlocked
    case afterFirstUnlock

    var secAttr: CFString {
        switch self {
        case .whenUnlocked:
            return kSecAttrAccessibleWhenUnlocked
        case .afterFirstUnlock:
            return kSecAttrAccessibleAfterFirstUnlock
        }
    }
}

public enum EpochOption {
    case enabled
    case disabled
}
