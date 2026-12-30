// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillJuTuiAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "JuTuiAdapter", targets: ["JuTuiAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC.git", exact: "5.12.4"),
        .package(url: "https://git.jutuiad.cn/jutuiad/jtadsdk_spm.git", exact: "4.6.1")
    ],
    targets: [
        .binaryTarget(name: "WindMillJuTuiAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/a2b90bdb67df6f99e2176053c6b77803106283eb551ce94f7d60a31e70e6c71c/WindMillJuTuiAdapter.xcframework.zip", checksum: "a2b90bdb67df6f99e2176053c6b77803106283eb551ce94f7d60a31e70e6c71c"),
        .target(name: "JuTuiAdapterSupport", dependencies: [
            .target(name: "WindMillJuTuiAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc"),
            .product(name: "JTAdSDK", package: "jtadsdk_spm")
        ])
    ]
)
