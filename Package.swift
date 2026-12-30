// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillQuMengAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "QuMengAdapter", targets: ["QuMengAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK.git", exact: "5.12.2"),
        .package(url: "https://github.com/qumeng-tc/QuMengAdSDK-iOS.git", exact: "1.9.4")
    ],
    targets: [
        .binaryTarget(name: "WindMillQuMengAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/product/sha256/a6007ad5f09396590ce7ca8dedfcf339b7336a373f418a36172f23af202fa2d9/WindMillQuMengAdapter.xcframework.zip", checksum: "a6007ad5f09396590ce7ca8dedfcf339b7336a373f418a36172f23af202fa2d9"),
        .target(name: "QuMengAdapterSupport", dependencies: [
            .target(name: "WindMillQuMengAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk"),
            .product(name: "QuMengAdSDK", package: "qumengadsdk-ios")
        ])
    ]
)
