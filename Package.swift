// swift-tools-version: 6.0

import PackageDescription

let reactHeaders: [Target.Dependency] = [
    .product(name: "ReactHeaders", package: "ReactNative"),
    .product(name: "ReactNativeHeaders", package: "ReactNative"),
    .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
]

// SwiftPM cannot mix Swift and Objective-C in one target, so the Swift sources live in ios/swift.
// The Swift target has to stay react_native_wallet, it's the module name CocoaPods generates
// and the one RNWalletManagerBridge.m imports.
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
            path: "ios/swift",
            swiftSettings: [.define("RCT_NEW_ARCH_ENABLED")]
        ),
        .target(
            name: "react-native-wallet-objc",
            dependencies: ["react_native_wallet", .product(name: "ReactAppHeaders", package: "React-GeneratedCode")] + reactHeaders,
            path: "ios",
            exclude: ["swift"],
            publicHeadersPath: ".",
            cSettings: [.define("RCT_NEW_ARCH_ENABLED", to: "1")],
            cxxSettings: [.define("RCT_NEW_ARCH_ENABLED", to: "1"), .define("DEBUG", .when(configuration: .debug)), .define("NDEBUG", .when(configuration: .release))]
        ),
    ],
    swiftLanguageModes: [.v5],
    cxxLanguageStandard: .cxx20
)
