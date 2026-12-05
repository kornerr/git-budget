import Foundation

#if os(macOS)
    import umbri
#endif

func gitCheckDstDir() {
    let fm = FileManager.default
    let dstDir = fm.urls(for: .applicationSupportDirectory, in: .userDomainMask).first?
        .appendingPathComponent(GIT_APP_DIR, isDirectory: true)
        .appendingPathComponent(GIT_REPO, isDirectory: true)
    var isDirectory: ObjCBool = false
    let exists = dstDir.map { fm.fileExists(atPath: $0.path, isDirectory: &isDirectory) } ?? false
    gitSet(F.hasDstDir, exists && isDirectory.boolValue)
}

func gitSetup() {
    #if os(macOS)
        umbriSetup()
    #endif
}
