// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillJuTuiAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "JuTuiAdapter", targets: ["JuTuiAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC-spm.git", exact: "5.12.3"),
        .package(url: "https://git.jutuiad.cn/jutuiad/jtadsdk_spm.git", exact: "4.5.6")
    ],
    targets: [
        .binaryTarget(name: "WindMillJuTuiAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/064067a88a7751b64c9f8fd975efc90b9af53f1a2e69f7f3023c15c57b6a3e1d/WindMillJuTuiAdapter.xcframework.zip", checksum: "064067a88a7751b64c9f8fd975efc90b9af53f1a2e69f7f3023c15c57b6a3e1d"),
        .target(name: "JuTuiAdapterSupport", dependencies: [
            .target(name: "WindMillJuTuiAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc-spm"),
            .product(name: "JTAdSDK", package: "jtadsdk_spm")
        ])
    ]
)
