// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "VHYun_SDK_Core_iOS_SPM",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(
            name: "VHCore",
            targets: [
                "VHCoreWrapper",
                "VHCore"
            ]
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
            name: "VHCore",
            url: "https://github.com/vhall/VHYun_SDK_Core_iOS_SPM/releases/download/2.5.10/VHCore.xcframework.zip",
            checksum: "408aecc5bd953eccc3eee51a4b3715f65600bf9670dde2e3d9693a25f45dacfd"
        ),
        .target(
            name: "VHCoreWrapper",
            dependencies: [
                "VHCore",
                .product(
                    name: "TXIMSDK_Plus_iOS_XCFramework",
                    package: "Chat_SDK_SwiftPM"
                )
            ],
            path: "Sources/VHCoreWrapper"
        )
    ]
)
