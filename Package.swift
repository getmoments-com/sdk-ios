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
            url: "https://git.ximilar.com/getmoments/mobile/getmoments-sdk-ios/-/releases/3.5.5/downloads/GetMoments.xcframework.zip",
            checksum: "0dc73cb420556418e766ebd04b48666dcb42b4c0045d51b881640a3dc6f45b7e"
        ),
        .binaryTarget(
            name: "Nuke",
            url: "https://git.ximilar.com/getmoments/mobile/getmoments-sdk-ios/-/releases/3.5.5/downloads/Nuke.xcframework.zip",
            checksum: "efad1247c4cb4c6f09f3cbd5304423c615eb694c8b6be0a0fd616f1b40d57f25"
        ),
    ]
)
