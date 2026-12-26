import AppKit

func gitDeleteDstDir(
    _ dstDir: String,
    _ keyResult: String
) {
    let ok = gitDeleteDir(dstDir)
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
        let app = NSApplication.shared
        guard let window = app.mainWindow ?? app.windows.first(where: \.canBecomeMain) else {
            return
        }
        let report = NSError(
            domain: GIT_APP_DIR,
            code: 1,
            userInfo: [NSLocalizedDescriptionKey: error]
        )
        app.presentError(
            report,
            modalFor: window,
            delegate: nil,
            didPresent: nil,
            contextInfo: nil
        )
    }
}
