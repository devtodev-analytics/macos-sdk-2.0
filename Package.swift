// swift-tools-version:5.9

import PackageDescription

let releaseVersion = "2.6.4"
let analyticsChecksum = "699a578d80276502e58b0deed645e9e0564bdd5ac1aaf18bf42268da8f5f512b"

let releaseBase = "https://github.com/devtodev-analytics/macos-sdk-2.0/releases/download/v\(releaseVersion)"

let package = Package(
    name: "DTDAnalytics",
    platforms: [
        .macOS(.v10_13)
    ],
    products: [
        .library(
            name: "DTDAnalytics",
            targets: ["DTDAnalytics"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "DTDAnalytics",
            url: "\(releaseBase)/DTDAnalytics.xcframework.zip",
            checksum: analyticsChecksum
        )
    ]
)
