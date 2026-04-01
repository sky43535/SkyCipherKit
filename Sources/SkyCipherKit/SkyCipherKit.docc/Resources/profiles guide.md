# SkyCipherKit Profiles Guide

Profiles are the core configuration system in SkyCipherKit. Each profile defines how encryption, signing, storage, and key behavior should work for a specific use case.

---

## 🔑 How Profiles Work

A profile is defined in your required `CryptoProfiles.swift` file using:

```swift
.profile(
    "profileID",
    namespace: "your.namespace",
    crypto: .symmetric,
    storage: .keychain(access: .whenUnlocked),
    epochs: .enabled
)
```

Each field controls a specific part of the cryptographic behavior.

---

## 🆔 Profile ID

- Type: `String`
- Purpose: Used when calling SkyCipher methods

Example:

```swift
SkyCipher.encrypt(data, using: "messages")
```

✔ You can name this anything  
✔ Must be unique per profile  

---

## 🧭 Namespace

- Type: `String`
- Purpose: Used internally for storage (Keychain / Secure Enclave)

Example:

```swift
namespace: "com.app.messages"
```

✔ Must be unique  
✔ Acts as the storage key  
✔ Separates different profiles securely  

---

## 🔐 Crypto Types

```swift
public enum CryptoType {
    case symmetric
    case signing
}
```

### `.symmetric`
- AES-GCM encryption
- Used for encrypting and decrypting data

### `.signing`
- P256 signing (Secure Enclave recommended)
- Used for signing and verifying only
- ❌ Cannot encrypt/decrypt data

---

## 💾 Storage Options

```swift
public enum StorageOption {
    case keychain(access: KeychainAccess)
    case secureEnclave
}
```

### Keychain

```swift
.keychain(access: .whenUnlocked)
.keychain(access: .afterFirstUnlock)
```

- Stores keys securely in iOS/macOS Keychain
- Good for encryption keys

### Secure Enclave

```swift
.secureEnclave
```

- Hardware-backed key storage
- Best for signing keys

---

## 🔓 Keychain Access Levels

```swift
public enum KeychainAccess {
    case whenUnlocked
    case afterFirstUnlock
}
```

- `.whenUnlocked` → Accessible only when device is unlocked (more secure)
- `.afterFirstUnlock` → Accessible after first unlock (more flexible)

---

## 🔁 Epochs (Key Rotation)

```swift
public enum EpochOption {
    case enabled
    case disabled
}
```

- `.enabled` → Allows future key rotation support
- `.disabled` → Uses a static key

(Current version does not yet rotate keys, but this enables future support.)

---

## ➕ Adding More Profiles

You can define multiple profiles by adding more `.profile(...)` blocks:

```swift
static let profiles: [CryptoProfile] = [

    .profile(
        "messages",
        namespace: "com.app.messages",
        crypto: .symmetric,
        storage: .keychain(access: .whenUnlocked),
        epochs: .enabled
    ),

    .profile(
        "signing",
        namespace: "com.app.signing",
        crypto: .signing,
        storage: .secureEnclave,
        epochs: .disabled
    )
]
```

Each profile is completely independent.

---

## ✅ Complete Example

```swift
let encrypted = SkyCipher.encrypt(data, using: "messages")
let decrypted = SkyCipher.decrypt(encrypted, using: "messages")

let signature = SkyCipher.sign(data, using: "signing")
let isValid = SkyCipher.verify(data, signature: signature, using: "signing")
```

---

## ⚠️ Important Rules

- You **must** create `CryptoProfiles.swift` from xcode templates
- You **must** call in `@main`:

```swift
SkyCipher.initialize(with: AppCryptoProfiles.self)
```

- Profile IDs must match exactly when used
- Namespaces must be unique

---

SkyCipherKit uses profiles to keep your encryption system modular, scalable, and easy to reason about.

