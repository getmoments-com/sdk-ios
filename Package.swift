// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "GetMoments",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "GetMoments",
            targets: ["GetMomentsPackage"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/google/GoogleSignIn-iOS", from: "7.1.0"),
        .package(url: "https://github.com/aws-amplify/aws-sdk-ios-spm", from: "2.34.2"),
        .package(url: "https://github.com/raymondjavaxx/SmoothGradient", from: "1.0.0"),
        .package(url: "https://github.com/airbnb/lottie-ios", from: "4.5.0"),
    ],
    targets: [
        .target(
            name: "GetMomentsPackage",
            dependencies: [
                "GetMoments",
                "Nuke",
                .product(name: "GoogleSignIn", package: "GoogleSignIn-iOS"),
                .product(name: "AWSCore", package: "aws-sdk-ios-spm"),
                .product(name: "AWSS3", package: "aws-sdk-ios-spm"),
                .product(name: "SmoothGradient", package: "SmoothGradient"),
            ],
            path: "Package",
            resources: [
                .copy("../GetMoments.bundle"),
            ]
        ),
        .binaryTarget(
            name: "GetMoments",
            url: "https://git.ximilar.com/getmoments/mobile/getmoments-sdk-ios/-/releases/3.6.3/downloads/GetMoments.xcframework.zip",
            checksum: "a9142ee4dbb22559584b2e7ae6385ff2c7a2cf423e9c335b39826154538c75d2"
        ),
        .binaryTarget(
            name: "Nuke",
            url: "https://git.ximilar.com/getmoments/mobile/getmoments-sdk-ios/-/releases/3.6.3/downloads/Nuke.xcframework.zip",
            checksum: "5b14c3c053cfa0bd5d1d79830f6da96263629531a843d6c4fd26b7173107f3c2"
        ),
    ]
)
