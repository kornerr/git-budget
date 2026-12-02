// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "hello-git-clone",
    platforms: [
        .macOS(.v13)
    ],
    targets: [
        .executableTarget(
            name: "hello-git-clone",
            path: "src"
        )
    ]
)
