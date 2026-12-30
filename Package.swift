// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "VHYun_SDK_Core_iOS_SPM",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(
            name: "VHCoreDepend",
            targets: ["VHCoreDepend"]
        ),
        .library(
            name: "VHCore",
            targets: ["VHCore"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/Tencent-RTC/Chat_SDK_SwiftPM.git",
            exact: "9.2.7954"
        )
    ],
    targets: [
        .binaryTarget(
            name: "VHCoreSDK",
            url: "https://github.com/vhall/VHYun_SDK_Core_iOS_SPM/releases/download/2.5.12/VHCore.xcframework.zip",
            checksum: "408aecc5bd953eccc3eee51a4b3715f65600bf9670dde2e3d9693a25f45dacfd"
        ),
        .target(
            name: "VHCoreDepend",
            dependencies: [
                .product(
                    name: "TXIMSDK_Plus_iOS_XCFramework",
                    package: "Chat_SDK_SwiftPM"
                ),
                .target(name: "VHCoreSDK")
            ],
            path: "Sources/VHCoreWrapper"
        ),
        .target(
            name: "VHCore",
            dependencies: [
                .target(name: "VHCoreSDK")
            ]
        )
    ]
)
