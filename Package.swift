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
            url: "https://git.ximilar.com/getmoments-public/mobile/getmoments-sdk-ios/-/releases/3.8.4/downloads/GetMoments.xcframework.zip",
            checksum: "9cd913fc9f1d700779c147ce300a2be3799b425261f7355544974c3a205889b7"
        ),
        .binaryTarget(
            name: "Nuke",
            url: "https://git.ximilar.com/getmoments-public/mobile/getmoments-sdk-ios/-/releases/3.8.4/downloads/Nuke.xcframework.zip",
            checksum: "36e4cfea485516ad21eb84cd31cc072ae25c428613c06f9fec1206a5254e26fb"
        ),
        .binaryTarget(
            name: "Lottie",
            url: "https://git.ximilar.com/getmoments-public/mobile/getmoments-sdk-ios/-/releases/3.8.4/downloads/Lottie.xcframework.zip",
            checksum: "fe2f4a46399351a8ff0b3a098b2ee9be6e649a8ef6e744a587b5f9a0fcc1300e"
        ),
    ]
)
