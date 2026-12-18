// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "hello-fixed-budget",
    platforms: [
        .macOS(.v13)
    ],
    dependencies: [
        // SwiftPM rejects the package's unsafe flags with an exact version requirement
        .package(url: "https://github.com/Formkunft/swift-libgit2.git", revision: "v1.9.8")
    ],
    targets: [
        .target(
            name: "umbri",
            dependencies: [
                .product(name: "Clibgit2", package: "swift-libgit2")
            ],
            path: "src",
            sources: ["umbri/umbri.c"],
            publicHeadersPath: "umbri",
            cSettings: [
                .headerSearchPath("diabri"),
                .headerSearchPath("gitbri"),
                .headerSearchPath("other")
            ],
            linkerSettings: [
                .linkedFramework("CoreFoundation"),
                .linkedFramework("Security")
            ]
        ),
        .executableTarget(
            name: "hello-fixed-budget",
            dependencies: ["umbri"],
            path: "src",
            exclude: ["diabri", "gitbri", "umbri"],
            swiftSettings: [
                .unsafeFlags([
                    "-Xcc", "-I\(Context.packageDirectory)/src/diabri",
                    "-Xcc", "-I\(Context.packageDirectory)/src/gitbri"
                ])
            ]
        )
    ],
    cLanguageStandard: .c99
)
