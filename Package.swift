// swift-tools-version: 5.9
// UnifoldSDK - iOS SDK for Unifold deposit flows

import PackageDescription

let package = Package(
    name: "UnifoldSDK",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "UnifoldSDK",
            targets: ["UnifoldSDK", "UnifoldSDKDependencies"]
        ),
    ],
    dependencies: [
        // UnifoldSDK.framework dynamically links IdensicMobileSDK.framework, so it
        // must be resolved and embedded alongside the binary or the host app
        // crashes at launch with "Library not loaded".
        .package(url: "https://github.com/SumSubstance/IdensicMobileSDK-iOS.git", from: "1.47.0"),
    ],
    targets: [
        .binaryTarget(
            name: "UnifoldSDK",
            url: "https://github.com/unifold-io/unifold-ios/releases/download/0.1.53/UnifoldSDK.xcframework.zip",
            checksum: "7b14181a9eee3fa362801a86181c93013347084dacb826ec1d3287c2d11f3eb2"
        ),
        // Binary targets can't declare dependencies; this target carries them
        // into the `UnifoldSDK` product.
        .target(
            name: "UnifoldSDKDependencies",
            dependencies: [
                .product(name: "IdensicMobileSDK", package: "IdensicMobileSDK-iOS"),
            ],
            path: "Sources/UnifoldSDKDependencies"
        ),
    ]
)
