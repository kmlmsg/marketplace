// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "MarketplaceUtils",
    products: [
        .library(
            name: "MarketplaceUtils",
            targets: [
                "MarketplaceUtils"
            ]
        )
    ],
    targets: [
        .target(
            name: "MarketplaceUtils"
        ),
        .testTarget(
            name: "MarketplaceUtilsTests",
            dependencies: [
                "MarketplaceUtils"
            ]
        ),
    ]
)
