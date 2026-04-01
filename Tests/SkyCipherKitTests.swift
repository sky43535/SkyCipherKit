//
//  SkyCipherKitTests.swift
//  SkyCipherKit
//
//  Created by skyler peterson on 3/31/26.
//


import XCTest
@testable import SkyCipherKit

final class SkyCipherKitTests: XCTestCase {

    func testConfiguration() {
        SkyCipher.configure(with: AppCryptoProfiles.self)
        XCTAssertNotNil(SkyCipherKit.SkyCipher.profiles)
    }

    func testEncryptDecryptStubs() {
        SkyCipher.configure(with: AppCryptoProfiles.self)
        let data = "Hello".data(using: .utf8)!
        let encrypted = SkyCipher.encrypt(data, using: "anytime")
        let decrypted = SkyCipher.decrypt(encrypted, using: "anytime")
        XCTAssertEqual(data, decrypted) // placeholder
    }
}