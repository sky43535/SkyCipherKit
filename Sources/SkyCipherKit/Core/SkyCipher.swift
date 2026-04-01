//
//  SkyCipher.swift
//  SkyCipherKit
//
//  Created by skyler peterson on 3/31/26.
//

import Foundation

public enum SkyCipher {

    private static var profiles: [CryptoProfile]?
    private static var initialized = false

    // MUST CALL THIS
    public static func initialize(with set: CryptoProfileSet.Type) {
        guard set.filename == "CryptoProfiles.swift" else {
            fatalError("[SkyCipherKit] ❌ \(SkyCipherError.invalidProfileFile)")
        }

        guard !set.profiles.isEmpty else {
            fatalError("[SkyCipherKit] ❌ \(SkyCipherError.noProfiles)")
        }

        profiles = set.profiles
        initialized = true
    }

    private static func ensureInit() {
        guard initialized else {
            fatalError("[SkyCipherKit] ❌ \(SkyCipherError.notInitialized)")
        }
    }

    private static func resolve(_ id: ProfileID) -> CryptoProfile {
        ensureInit()

        guard let profile = profiles?.first(where: { $0.id == id }) else {
            fatalError("[SkyCipherKit] ❌ \(SkyCipherError.profileNotFound(id))")
        }

        return profile
    }

    // MARK: - Encrypt

    public static func encrypt(_ data: Data, using id: ProfileID) -> Data {
        let profile = resolve(id)
        return try! CryptoManager.encrypt(data, profile: profile)
    }

    public static func decrypt(_ data: Data, using id: ProfileID) -> Data {
        let profile = resolve(id)
        return try! CryptoManager.decrypt(data, profile: profile)
    }

    // MARK: - Signing

    public static func sign(_ data: Data, using id: ProfileID) -> Data {
        let profile = resolve(id)
        return try! CryptoManager.sign(data, profile: profile)
    }

    public static func verify(_ data: Data, signature: Data, using id: ProfileID) -> Bool {
        let profile = resolve(id)
        return try! CryptoManager.verify(data, signature: signature, profile: profile)
    }
}
