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
    var exists = false
    if let dstDir {
        exists = fm.fileExists(atPath: dstDir.path, isDirectory: &isDirectory)
    }
    gitSet(F.hasDstDir, exists && isDirectory.boolValue)
}

func gitSetup() {
    #if os(macOS)
        umbriSetup()
    #endif
}
