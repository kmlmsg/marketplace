// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "MarketplaceService",
    platforms: [
        .iOS(.v26)
    ],
    products: [
        .library(
            name: "MarketplaceService",
            targets: [
                "MarketplaceService"
            ]
        )
    ],
    dependencies: [
        .package(path: "../MarketplaceUtils")
    ],
    targets: [
        .target(
            name: "MarketplaceService",
            dependencies: [
                "MarketplaceUtils"
            ]
        ),
        .testTarget(
            name: "MarketplaceServiceTests",
            dependencies: [
                "MarketplaceService"
            ]
        ),
    ]
)
