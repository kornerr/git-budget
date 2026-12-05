import Foundation

#if os(macOS)
    import umbri
#endif

func gitCheckDstDir() {
    let fm = FileManager.default
    let dstDir = gitDstDir(fm)
    var isDirectory: ObjCBool = false
    var exists = false
    if let dstDir {
        exists = fm.fileExists(atPath: dstDir.path, isDirectory: &isDirectory)
    }
    gitSet(F.hasDstDir, exists && isDirectory.boolValue)
}

func gitCreateDstDir() {
    let fm = FileManager.default
    let created = if let dstDir = gitDstDir(fm) {
        (try? fm.createDirectory(at: dstDir, withIntermediateDirectories: true)) != nil
    } else {
        false
    }
    gitSet(F.didCreateDstDir, created)
}

func gitSetup() {
    #if os(macOS)
        umbriSetup()
    #endif
}
