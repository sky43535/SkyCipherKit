
//  SkyCipherKit
//
//  Created by skysmind on 3/31/26.
//

// CryptoProfiles.swift
// 🔑 REQUIRED FILE — SkyCipherKit will NOT run without this file
// ✏️ Edit ONLY the values marked below. Do NOT change structure.
// ➕ You can duplicate the profile block below to add more profiles.

import SkyCipherKit

enum AppCryptoProfiles: CryptoProfileSet {

    // ❌ DO NOT CHANGE — required for SDK validation
    static let filename: String = "CryptoProfiles.swift"

    static let profiles: [CryptoProfile] = [

        // MARK: - 🔧 EDIT THIS PROFILE

        .profile(
            "YOUR_PROFILE_ID",        // ✏️ Used when calling SkyCipher (e.g. "messages")

            namespace: "YOUR_NAMESPACE",
            // ✏️ Unique storage identifier (e.g. "com.app.messages")

            crypto: .symmetric,
            // ✏️ .symmetric → encrypt/decrypt data
            // ✏️ .signing   → sign/verify only (no encryption)

            storage: .keychain(access: .whenUnlocked),
            // ✏️ .keychain(access: .whenUnlocked)
            // ✏️ .keychain(access: .afterFirstUnlock)
            // ✏️ .secureEnclave (recommended for signing)

            epochs: .enabled
            // ✏️ .enabled  → allows future key rotation
            // ✏️ .disabled → static key
        )

        // ➕ Add more profiles by copying the block above:
        //
        // .profile(
        //     "anotherProfile",
        //     namespace: "com.app.another",
        //     crypto: .signing,
        //     storage: .secureEnclave,
        //     epochs: .disabled
        // )

    ]
}
