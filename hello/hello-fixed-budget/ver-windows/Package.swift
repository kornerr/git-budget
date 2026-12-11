// swift-tools-version: 5.10
import Foundation
import PackageDescription

let resDir = ProcessInfo.processInfo.environment["APP_RES_DIR"]!

let package = Package(
    name: "hello-fixed-budget",
    dependencies: [
        .package(url: "https://github.com/moreSwift/swift-cross-ui", exact: "0.10.0")
    ],
    targets: [
        .executableTarget(
            name: "hello-fixed-budget",
            dependencies: [
                .product(name: "SwiftCrossUI", package: "swift-cross-ui"),
                .product(name: "WinUIBackend", package: "swift-cross-ui")
            ],
            path: "src",
            resources: [
                .copy("res/SyncIcon.png")
            ],
            linkerSettings: [
                .unsafeFlags(["-Xlinker", "\(resDir)/AppIcon.res"])
            ]
        )
    ]
)
