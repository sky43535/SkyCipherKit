//
//  Package.swift
//  SkyCipherKit
//
//  Created by skyler peterson on 3/31/26.
//

// swift-tools-version: 5.9
// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "SkyCipherKit",
    platforms: [
        .iOS(.v15),
        .macOS(.v13)
    ],
    products: [
        .library(
            name: "SkyCipherKit",
            targets: ["SkyCipherKit"]
        )
    ],
    dependencies: [
        // Add external dependencies here if needed
    ],
    targets: [
        .target(
            name: "SkyCipherKit",
            path: "Sources/SkyCipherKit"
        ),
        .testTarget(
            name: "SkyCipherKitTests",
            dependencies: ["SkyCipherKit"],
            path: "Tests"
        )
    ]
)
