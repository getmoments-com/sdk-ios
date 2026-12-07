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
            url: "https://github.com/getmoments-com/sdk-ios/releases/download/4.2.5/GetMoments.xcframework.zip",
            checksum: "3b353638b9b3c55d09a687d4e21b7014269fd82ff334b2f937e54309bf6ec46b"
        ),
        .binaryTarget(
            name: "Nuke",
            url: "https://github.com/getmoments-com/sdk-ios/releases/download/4.2.5/Nuke.xcframework.zip",
            checksum: "a74237605955370e69c0f9e1d592c24ec60783124703b4acdb67f45c86271775"
        ),
        .binaryTarget(
            name: "Lottie",
            url: "https://github.com/getmoments-com/sdk-ios/releases/download/4.2.5/Lottie.xcframework.zip",
            checksum: "595e9e49bf7e5aa682035db01f2370d07468ab4078fe16a7d666d57f3bbc1057"
        ),
    ]
)
