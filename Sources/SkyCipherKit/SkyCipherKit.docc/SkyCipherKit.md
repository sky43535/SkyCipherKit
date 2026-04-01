# SkyCipherKit

SkyCipherKit is a **modular encryption SDK** for iOS and macOS, providing a centralized hub for managing encrypted data, profiles, and storage targets. It’s designed to be flexible, secure, and easy to integrate via Swift Package Manager (SPM).

---

## Overview

SkyCipherKit allows you to:

- Define **encryption profiles** identified by unique string IDs.
- Manage multiple **storage backends**, including Keychain and Secure Enclave.
- Toggle **epoch-based encryption** for forward security.
- Use a **central SDK entry point** for all encryption/decryption calls after explicit initialization.

All cryptography under the hood uses **industry-standard algorithms**, with optional double-wrapping for advanced security needs.

---

## Key Concepts

### Profiles

Profiles define the context of encryption for a particular type of data. Each profile is identified by a unique string ID, for example `"messages"` or `"user.signing"`. Profiles contain:

- **ID** — a unique string identifier (e.g., `"messages"`).
- **Namespace** — a unique string for your app’s data (e.g., `"com.app.messages"`).
- **Crypto type** — `.symmetric` or `.signing`.
- **Storage** — `.keychain`, `.secureEnclave`, or custom storage.
- **Epochs** — enable or disable forward-secure encryption rotations.

Profiles must be registered with SkyCipherKit during SDK initialization.

---

### Storage

SkyCipherKit currently provides:

- **KeychainManager** — for standard secure storage in Keychain.
- **SecureEnclaveManager** — for hardware-backed storage and signing keys.

Additional custom storage can be added by implementing the `StorageProtocol`.

---

### Core API

Before using encryption or decryption, SkyCipherKit requires explicit initialization with your profiles:

```swift
import SkyCipherKit

let profiles: [String: CryptoProfile] = [
    "messages": CryptoProfile(
        id: "messages",
        namespace: "com.app.messages",
        cryptoType: .symmetric,
        storage: .keychain,
        epochsEnabled: true
    )
]

try SkyCipherKit.initialize(withProfiles: profiles)

let encrypted = try SkyCipherKit.encrypt(
    data: messageData,
    profileID: "messages"
)

let decrypted = try SkyCipherKit.decrypt(
    data: encrypted,
    profileID: "messages"
)
```

- Profiles are referenced by their string IDs, not enum cases.
- Initialization is mandatory before any cryptographic operation.
- Errors are thrown with descriptive messages for invalid profile access, storage failures, or encryption issues.

---

## Error Handling

SkyCipherKit provides descriptive errors to ensure secure and predictable usage:

- Missing or unregistered profile IDs  
- Invalid namespace or storage configuration  
- Cryptographic operation failures  

---

## Installation

Add SkyCipherKit via Swift Package Manager



Then add SkyCipherKit to your target’s dependencies.

---

## Documentation

- **Profiles:** See `Profiles/CryptoProfile.swift` and the provided template in `Templates/SkyCipherProfile.xctemplate`.  
- **Storage:** Check `Storage/KeychainManager.swift` and `Storage/SecureEnclaveManager.swift`.  
- **Core API:** Check `Core/SkyCipherKit.swift`.  

---

SkyCipherKit is designed to centralize encryption logic, simplify profile management, and provide a clear, secure interface for your app’s sensitive data.

---
