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
    ],
    targets: [
        .target(
            name: "GetMomentsPackage",
            dependencies: [
                "GetMoments",
                "Nuke",
                "Lottie",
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
            url: "https://git.ximilar.com/getmoments-public/mobile/getmoments-sdk-ios/-/releases/3.7.2/downloads/GetMoments.xcframework.zip",
            checksum: "11d4746d37f9502e1f50ba92c17f4a1e40d1353ec67051d6c7d1ba1efc69c9c5"
        ),
        .binaryTarget(
            name: "Nuke",
            url: "https://git.ximilar.com/getmoments-public/mobile/getmoments-sdk-ios/-/releases/3.7.2/downloads/Nuke.xcframework.zip",
            checksum: "9aa2cb8e0e3861cf0ab0bc2b6c24e8a6f7ac5addd83ddbc340814178e8f905c6"
        ),
        .binaryTarget(
            name: "Lottie",
            url: "https://git.ximilar.com/getmoments-public/mobile/getmoments-sdk-ios/-/releases/3.7.2/downloads/Lottie-Static.xcframework.zip",
            checksum: "68f4f5ad5aa8c081465ab0bc6e17868670c518d6a5285653475c6d27d189d0da"
        ),
    ]
)
