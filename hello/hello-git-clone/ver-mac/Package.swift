// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "hello-git-clone",
    platforms: [
        .macOS(.v13)
    ],
    targets: [
        .systemLibrary(name: "CLibGit2", path: "src/clibgit2", pkgConfig: "libgit2"),
        .target(
            name: "GitBridge",
            dependencies: ["CLibGit2"],
            path: "src/gitbri",
            publicHeadersPath: "."
        ),
        .executableTarget(
            name: "hello-git-clone",
            dependencies: ["GitBridge"],
            path: "src",
            exclude: ["clibgit2", "gitbri"]
        )
    ],
    cLanguageStandard: .c99
)
