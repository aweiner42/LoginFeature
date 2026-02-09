// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "loginfeature",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "loginfeature",
            targets: ["loginfeature"]
        ),
    ],
    targets: [
        .target(
            name: "loginfeature"
        ),
        .testTarget(
            name: "loginfeatureTests",
            dependencies: ["loginfeature"]
        ),
    ]
)
