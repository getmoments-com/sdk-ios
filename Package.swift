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
            url: "https://github.com/getmoments-com/sdk-ios/releases/download/4.2.6/GetMoments.xcframework.zip",
            checksum: "5f79dedc96a0620a3e80674070d43eba0767149d25d0b3741c25bccaaf7bc762"
        ),
        .binaryTarget(
            name: "Nuke",
            url: "https://github.com/getmoments-com/sdk-ios/releases/download/4.2.6/Nuke.xcframework.zip",
            checksum: "17d459228ea61a23ae367bcffcf71ca78887baa4c372704c52338e599c807a0c"
        ),
        .binaryTarget(
            name: "Lottie",
            url: "https://github.com/getmoments-com/sdk-ios/releases/download/4.2.6/Lottie.xcframework.zip",
            checksum: "035c0f6943b9dcc74efd8fb741d80dc699e451c6f8e23bb40c505e17593d8df8"
        ),
    ]
)
