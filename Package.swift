// swift-tools-version: 6.0
import PackageDescription

// React Native resolves local packages from ios/build/generated/autolinking/libs.
let package = Package(
    name: "mccsoft-react-native-matomo",
    platforms: [.iOS(.v15), .tvOS(.v15)],
    products: [
        .library(name: "mccsoft-react-native-matomo", targets: ["RNMatomo"]),
    ],
    dependencies: [
        .package(name: "ReactNative", path: "../../../../xcframeworks"),
        .package(url: "https://github.com/matomo-org/matomo-sdk-ios.git", exact: "7.9.0"),
    ],
    targets: [
        // The existing bridging header exposes the React promise block types to Swift.
        .target(
            name: "RNMatomoObjC",
            dependencies: [
                .product(name: "ReactHeaders", package: "ReactNative"),
                .product(name: "ReactNativeHeaders", package: "ReactNative"),
                .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
            ],
            path: "ios",
            sources: ["ReactNativeMatomo.m"],
            publicHeadersPath: ".",
            cSettings: [.define("RCT_NEW_ARCH_ENABLED", to: "1")]
        ),
        .target(
            name: "RNMatomo",
            dependencies: [
                "RNMatomoObjC",
                .product(name: "MatomoTracker", package: "matomo-sdk-ios"),
            ],
            path: "ios",
            sources: ["ReactNativeMatomo.swift", "UserDefaultsCachedQueue.swift"]
        ),
    ],
    swiftLanguageModes: [.v5]
)
