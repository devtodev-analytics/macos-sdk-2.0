// swift-tools-version:5.9

import PackageDescription

let releaseVersion = "2.6.3"
let analyticsChecksum = "d6c9280b1a4a6334fccddbfb74106539e72ce351649da6d5e80e09ca17d5085a"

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
