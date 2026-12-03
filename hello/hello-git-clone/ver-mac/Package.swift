// swift-tools-version: 5.9
import PackageDescription

#if arch(arm64)
let defaultLibGit2Prefix = "/opt/homebrew/opt/libgit2"
#else
let defaultLibGit2Prefix = "/usr/local/opt/libgit2"
#endif

let libGit2Prefix = Context.environment["LIBGIT2_PREFIX"] ?? defaultLibGit2Prefix

let package = Package(
    name: "hello-git-clone",
    platforms: [
        .macOS(.v13)
    ],
    targets: [
        .target(
            name: "allbri",
            path: "src",
            sources: ["allbri/allbri.c"],
            publicHeadersPath: "allbri",
            cSettings: [
                .headerSearchPath("diabri"),
                .headerSearchPath("gitbri"),
                .headerSearchPath("other"),
                .unsafeFlags(["-I", "\(libGit2Prefix)/include"])
            ],
            linkerSettings: [
                .unsafeFlags(["-L", "\(libGit2Prefix)/lib"]),
                .linkedLibrary("git2")
            ]
        ),
        .executableTarget(
            name: "hello-git-clone",
            dependencies: ["allbri"],
            path: "src",
            exclude: ["allbri", "diabri", "gitbri"],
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
