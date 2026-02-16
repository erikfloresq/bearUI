// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "bearUI",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "bearUI",
            targets: ["bearUI"]
        )
    ],
    targets: [
        .target(
            name: "bearUI"
        ),
        .testTarget(
            name: "bearUITests",
            dependencies: ["bearUI"]
        )
    ]
)
