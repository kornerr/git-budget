import AppKit

func gitDeleteDstDir(
    _ dstDir: String,
    _ keyResult: String
) {
    let fm = FileManager.default
    var isDirectory: ObjCBool = false
    let ok = fm.fileExists(atPath: dstDir, isDirectory: &isDirectory) &&
        isDirectory.boolValue &&
        (try? fm.removeItem(atPath: dstDir)) != nil
    gitSet(keyResult, ok)
}

func gitOpenLocalRepoDir(
    _ dstDir: String,
    _ keyResult: String
) {
    let ok = NSWorkspace.shared.selectFile(nil, inFileViewerRootedAtPath: dstDir)
    gitSet(keyResult, ok)
}

func gitReportError(_ error: String) {
    Task { @MainActor in
        let report = NSError(
            domain: GIT_APP_DIR,
            code: 1,
            userInfo: [NSLocalizedDescriptionKey: error]
        )
        _ = NSApplication.shared.presentError(report)
    }
}
