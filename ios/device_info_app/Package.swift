// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "device_info_app",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        .library(name: "device-info-app", targets: ["device_info_app"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "device_info_app",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ],
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        )
    ]
)
