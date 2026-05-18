// swift-tools-version:5.9

import PackageDescription

let releaseVersion = "2.6.2"
let analyticsChecksum = "da1b3027757759599916715db7b2798731a0c3521856cffaf13789bea7c4c494"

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
