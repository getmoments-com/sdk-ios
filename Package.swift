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
            url: "https://git.ximilar.com/getmoments/mobile/getmoments-sdk-ios/-/releases/3.6.4/downloads/GetMoments.xcframework.zip",
            checksum: "79cb01b8a45eff9fe16c12ba6232156ab371372040f2b0ea302e9526f47359e8"
        ),
        .binaryTarget(
            name: "Nuke",
            url: "https://git.ximilar.com/getmoments/mobile/getmoments-sdk-ios/-/releases/3.6.4/downloads/Nuke.xcframework.zip",
            checksum: "312451f2f3ca2039b05d4d53f66fd808a7d1626ead04ffdf890d6e0ce7fcb242"
        ),
    ]
)
