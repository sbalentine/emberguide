// swift-tools-version:5.9
import PackageDescription
let package = Package(name: "CanvasKit", platforms: [.macOS(.v14), .iOS(.v17)], dependencies: [.package(path:"../Core")], targets: [
    .target(name: "CanvasKit", dependencies: [.product(name:"EmberGuideCore",package:"Core")], path: "Sources"),
    .testTarget(name: "CanvasKitTests", dependencies: ["CanvasKit"], path: "Tests")
])
