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
            url: "https://git.ximilar.com/getmoments-public/mobile/getmoments-sdk-ios/-/releases/4.0.7/downloads/GetMoments.xcframework.zip",
            checksum: "736161c05169d9ea7bdb4d5787f69f872307fefb1c92a301adff0246d1fd9b57"
        ),
        .binaryTarget(
            name: "Nuke",
            url: "https://git.ximilar.com/getmoments-public/mobile/getmoments-sdk-ios/-/releases/4.0.7/downloads/Nuke.xcframework.zip",
            checksum: "cbcd63f6fbeeac11b53497e25be5895414117865d1e5c29ff14b7d5a28aecc80"
        ),
        .binaryTarget(
            name: "Lottie",
            url: "https://git.ximilar.com/getmoments-public/mobile/getmoments-sdk-ios/-/releases/4.0.7/downloads/Lottie.xcframework.zip",
            checksum: "0a51d4346dab28a425fa8556ffe13f3c71eb9204ea313a7d27d94a9b401fcf15"
        ),
    ]
)
