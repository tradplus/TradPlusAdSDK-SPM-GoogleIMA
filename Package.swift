// swift-tools-version:5.5

import PackageDescription

let package = Package(
    name: "TradPlusGoogleIMAAdapter",
    platforms: [
        .iOS(.v15),
    ],
    products: [
        .library(
            name: "TradPlusGoogleIMAAdapter",
            targets: ["TradPlusGoogleIMAAdapter"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM.git",
            .exact("15.20.0")
        ),
        .package(
            url: "https://github.com/googleads/swift-package-manager-google-interactive-media-ads-ios.git",
            .exact("3.33.0")
        ),
    ],
    targets: [
        .target(
            name: "TradPlusGoogleIMAAdapter",
            dependencies: [
                .target(name: "TPGoogleIMAAdapter"),
                .product(name: "TradPlusAdSDK", package: "TradPlusAdSDK-SPM"),
                .product(name: "GoogleInteractiveMediaAds", package: "swift-package-manager-google-interactive-media-ads-ios"),
            ],
            path: ".",
            sources: ["Sources/TradPlusGoogleIMAAdapter/TradPlusGoogleIMAAdapter.swift"]
        ),
        .binaryTarget(
            name: "TPGoogleIMAAdapter",
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-GoogleIMA/releases/download/15.20.0/TPGoogleIMAAdapter-15.20.0.xcframework.zip",
            checksum: "0058182b502c8c0901c783d623b4171d2ff96443b8378b87d4cdae74ef1a0716"
        ),
    ]
)
