import Foundation

#if os(macOS)
    import AppKit
#endif

#if os(macOS) || os(iOS)
    @_exported import umbri
#endif

func gitAppendLogLine(
    _ dstDir: String,
    _ keyResult: String
) {
    let path = URL(fileURLWithPath: dstDir, isDirectory: true)
        .appendingPathComponent(GIT_LOG_FILE).path
    let contents = FileManager.default.fileExists(atPath: path) ? otherReadFile(path) : ""
    let prefix = contents.isEmpty || contents.utf8.last == 0x0A ? "" : "\n"
    let ok = contents != OTHER_ERROR && otherWriteFile(path, contents + prefix + gitLogEntry())
    gitSet(keyResult, ok)
}

func gitCheckDstDir(_ dstDir: String) {
    let fm = FileManager.default
    var isDirectory: ObjCBool = false
    let exists = !dstDir.isEmpty && fm.fileExists(atPath: dstDir, isDirectory: &isDirectory)
    gitSet(F.hasDstDir, exists && isDirectory.boolValue)
}

func gitCheckIfDstDirEmpty(_ dstDir: String) {
    gitSet(F.isDstDirEmpty, gitIsDstDirEmpty(dstDir))
}

func gitCreateDstDir(_ dstDir: String) {
    let fm = FileManager.default
    let ok = !dstDir.isEmpty &&
        (try? fm.createDirectory(atPath: dstDir, withIntermediateDirectories: true)) != nil
    gitSet(F.didCreateDstDir, ok)
}

func gitOpenLocalRepoDir(
    _ dstDir: String,
    _ keyResult: String
) {
    #if os(macOS)
        let ok = NSWorkspace.shared.selectFile(nil, inFileViewerRootedAtPath: dstDir)
        gitSet(keyResult, ok)
    #endif
}

func gitReportError(_ error: String) {
    #if os(macOS)
        Task { @MainActor in
            let report = NSError(
                domain: GIT_APP_DIR,
                code: 1,
                userInfo: [NSLocalizedDescriptionKey: error]
            )
            _ = NSApplication.shared.presentError(report)
        }
    #else
        otherPrintStderr("ИГР Git error: \(error)")
    #endif
}

func gitResolveDstDir() {
    let urls =
        FileManager.default.urls(
            for: .applicationSupportDirectory,
            in: .userDomainMask
        )
    let url = urls.first?
        .appendingPathComponent(GIT_APP_DIR, isDirectory: true)
        .appendingPathComponent(GIT_REPO, isDirectory: true)
    gitSet(F.dstDir, url?.path ?? "")
}

func gitSetup() {
    #if os(macOS) || os(iOS)
        gitbriSet(umbri.F.didSetup, dialectValueBool(true))
    #endif
}
