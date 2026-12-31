// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "VHCore_SPM",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(name: "VHCore_SPM",targets: ["VHCore","ImSDK_Plus"])
    ],
    targets: [
        .binaryTarget(
            name: "VHCore",
            url: "https://github.com/vhall/VHYun_SDK_Core_iOS_SPM/releases/download/2.5.21/VHCore.xcframework.zip",
            checksum: "a5b8d53736637947db1138fb02ab3ae8d03b170fa16b4081918ff42e5eb609f1"
        ),
        .binaryTarget(
            name: "ImSDK_Plus",
            url: "https://im.sdk.cloud.tencent.cn/download/plus/9.2.7954/ImSDK_Plus_9.2.7954.xcframework.zip",
            checksum: "547b6eda43eea6a3701a0102ab613571d98aa790b822d3c0cd8126df12d424fc"
        )
    ]
)
