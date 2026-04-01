//
//  Logger.swift
//  SkyCipherKit
//
//  Created by skyler peterson on 3/31/26.
//


import Foundation

public struct Logger {
    public static func info(_ message: String) {
        print("[SkyCipherKit INFO] \(message)")
    }

    public static func warn(_ message: String) {
        print("[SkyCipherKit WARN] \(message)")
    }

    public static func error(_ message: String) {
        print("[SkyCipherKit ERROR] \(message)")
    }
}