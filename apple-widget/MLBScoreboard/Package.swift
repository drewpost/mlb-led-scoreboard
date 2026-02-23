// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MLBScoreboard",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
    ],
    products: [
        .library(
            name: "MLBScoreboard",
            targets: ["MLBScoreboard"]
        ),
    ],
    targets: [
        .target(
            name: "MLBScoreboard",
            path: "Sources"
        ),
    ]
)
