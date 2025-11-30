// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "EcoBuddyWatch",
    platforms: [
        .watchOS(.v9)
    ],
    products: [
        .library(
            name: "EcoBuddyWatch",
            targets: ["EcoBuddyWatch"]),
    ],
    dependencies: [
        // Add Firebase dependencies here if using Swift Package Manager
        // .package(url: "https://github.com/firebase/firebase-ios-sdk", from: "10.0.0")
    ],
    targets: [
        .target(
            name: "EcoBuddyWatch",
            dependencies: []),
    ]
)

