// swift-tools-version: 6.0

import PackageDescription

let reactHeaders: [Target.Dependency] = [
    .product(name: "ReactHeaders", package: "ReactNative"),
    .product(name: "ReactNativeHeaders", package: "ReactNative"),
    .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
    .product(name: "ReactAppHeaders", package: "React-GeneratedCode"),
]

// SwiftPM cannot mix Swift and Objective-C in one target, so ios/ is split in two.
// The Swift target is named react_native_wallet, the module name RNWalletManagerBridge.m imports and the one CocoaPods generates.
let package = Package(
    name: "react-native-wallet",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "react-native-wallet", targets: ["react-native-wallet-objc"]),
    ],
    dependencies: [
        .package(name: "ReactNative", path: "../../../../xcframeworks"),
        .package(name: "React-GeneratedCode", path: "../../../ios"),
    ],
    targets: [
        .target(
            name: "react_native_wallet",
            dependencies: reactHeaders,
            path: "ios",
            sources: ["WalletManager.swift", "components", "stucts"],
            swiftSettings: [.define("RCT_NEW_ARCH_ENABLED")]
        ),
        .target(
            name: "react-native-wallet-objc",
            dependencies: ["react_native_wallet"] + reactHeaders,
            path: "ios",
            sources: ["RNWallet.mm", "RNWalletManagerBridge.m", "RNAddToWalletButtonBridge.m"],
            publicHeadersPath: ".",
            cSettings: [.define("RCT_NEW_ARCH_ENABLED", to: "1")],
            cxxSettings: [.define("RCT_NEW_ARCH_ENABLED", to: "1"), .define("DEBUG", .when(configuration: .debug)), .define("NDEBUG", .when(configuration: .release))]
        ),
    ],
    swiftLanguageModes: [.v5],
    cxxLanguageStandard: .cxx20
)
