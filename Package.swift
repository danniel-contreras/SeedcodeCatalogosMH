// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SeedcodeCatalogosMH",
    platforms: [
        .iOS(.v17),
        .macOS(.v14)
    ],
    products: [
        .library(
            name: "SeedcodeCatalogosMH",
            targets: ["SeedcodeCatalogosMH"]
        )
    ],
    targets: [
        .target(
            name: "SeedcodeCatalogosMH",
            resources: [.process("Resources")]
        )
    ]
)
