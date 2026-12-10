import Foundation

#if os(macOS)
    import AppKit
    @_exported import umbri
#endif

func gitAppendLogLine(_ dstDir: String) -> Bool {
    let repo = URL(fileURLWithPath: dstDir, isDirectory: true)
    let metadata = repo.appendingPathComponent(".git")
    let log = repo.appendingPathComponent(GIT_LOG_FILE)
    return !dstDir.isEmpty &&
        FileManager.default.fileExists(atPath: metadata.path) &&
        (try? gitWriteLogLine(to: log.path)) != nil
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
    #if os(macOS)
        gitbriSet(umbri.F.didSetup, dialectValueBool(true))
    #endif
}

private func gitWriteLogLine(to path: String) throws {
    let formatter = DateFormatter()
    formatter.locale = Locale(identifier: "en_US_POSIX")
    formatter.timeZone = .current
    formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
    let line = gitLogEntry(formatter.string(from: Date()), UUID().uuidString)

    let contents = FileManager.default.fileExists(atPath: path) ? try otherReadFile(path) : Data()
    let prefix = contents.isEmpty || contents.last == 0x0A ? "" : "\n"
    try otherWriteFile(path, appending: prefix + line)
}
