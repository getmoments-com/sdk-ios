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
            url: "https://git.ximilar.com/getmoments-public/mobile/getmoments-sdk-ios/-/releases/3.8.0/downloads/GetMoments.xcframework.zip",
            checksum: "a6b00712057a1a1090c383e5506dd3f5cf585ccb5e46a6b63e1db18d46b7a070"
        ),
        .binaryTarget(
            name: "Nuke",
            url: "https://git.ximilar.com/getmoments-public/mobile/getmoments-sdk-ios/-/releases/3.8.0/downloads/Nuke.xcframework.zip",
            checksum: "30c6c465fa170eb272f8207691ebcd4060b7cdce53a24c87acebdc68aec9fe92"
        ),
        .binaryTarget(
            name: "Lottie",
            url: "https://git.ximilar.com/getmoments-public/mobile/getmoments-sdk-ios/-/releases/3.8.0/downloads/Lottie.xcframework.zip",
            checksum: "d1f2d28c675bcca13f9a30f34be045f400158511f0989bd50ffc1f397b4b5a71"
        ),
    ]
)
