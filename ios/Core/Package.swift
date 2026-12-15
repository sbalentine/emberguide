// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "EmberGuideCore",
    platforms: [.iOS(.v17), .macOS(.v13)],
    products: [
        .library(name: "EmberGuideCore", targets: ["EmberGuideCore"])
    ],
    targets: [
        .target(
            name: "EmberGuideCore",
            path: ".", exclude: ["Tests"], sources: ["Sources"], resources: [.process("Resources")]
        ),
        .testTarget(
            name: "EmberGuideCoreTests",
            dependencies: ["EmberGuideCore"],
            resources: [
                .process("Resources")
            ]
        )
    ]
)
