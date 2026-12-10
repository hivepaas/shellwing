// swift-tools-version:5.9
// StoreKit 2 for shellwing's Mac App Store build: a static library of C functions
// (Sources/ShellwingStore/Store.swift) that crates/store's build.rs builds and links.

import PackageDescription

let package = Package(
    name: "ShellwingStore",
    platforms: [.macOS(.v13)],
    products: [
        .library(name: "ShellwingStore", type: .static, targets: ["ShellwingStore"]),
    ],
    targets: [
        .target(name: "ShellwingStore"),
    ]
)
