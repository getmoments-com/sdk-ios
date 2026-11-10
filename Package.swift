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
            url: "https://git.ximilar.com/getmoments-public/mobile/getmoments-sdk-ios/-/releases/4.2.1/downloads/GetMoments.xcframework.zip",
            checksum: "1b8527e5054c7a6b64413d70ce1e75605ac34c6928146e3f435a00dde69768ed"
        ),
        .binaryTarget(
            name: "Nuke",
            url: "https://git.ximilar.com/getmoments-public/mobile/getmoments-sdk-ios/-/releases/4.2.1/downloads/Nuke.xcframework.zip",
            checksum: "ff3e7107e370c41fdf2bee55040882a92f252184c8735f00da88e514f8c4a0c1"
        ),
        .binaryTarget(
            name: "Lottie",
            url: "https://git.ximilar.com/getmoments-public/mobile/getmoments-sdk-ios/-/releases/4.2.1/downloads/Lottie.xcframework.zip",
            checksum: "145b9c207d6f8041ae4754557ee648de85e4920c4321735e5b5ac82997c127c5"
        ),
    ]
)
