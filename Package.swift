// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "VHYun_SDK_Core_iOS_SPM",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(
            name: "VHCoreSPM",
            targets: ["VHCoreSPM"]
        )
    ],

    targets: [
        .binaryTarget(
            name: "VHCore",
            url: "https://github.com/vhall/VHYun_SDK_Core_iOS_SPM/releases/download/2.5.15/VHCore.xcframework.zip",
            checksum: "408aecc5bd953eccc3eee51a4b3715f65600bf9670dde2e3d9693a25f45dacfd"
        ),
        .binaryTarget(
            name: "ImSDK_Plus",
            url: "https://im.sdk.cloud.tencent.cn/download/plus/9.2.7954/ImSDK_Plus_9.2.7954.xcframework.zip",
            checksum: "547b6eda43eea6a3701a0102ab613571d98aa790b822d3c0cd8126df12d424fc"
        ),
        .target(
            name: "VHCoreSPM",
            dependencies: [
                .target(name:"ImSDK_Plus"),
                .target(name:"VHCore")
            ],
            sources:["VHCoreSPM.swift"]
        )
    ]
)
