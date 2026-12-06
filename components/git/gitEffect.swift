import Foundation

#if os(macOS)
    import AppKit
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

func gitCheckIfDstDirEmpty() {
    gitSet(F.isDstDirEmpty, gitIsDstDirEmpty(FileManager.default))
}

func gitClone(
    _ repository: String,
    _ skipCertValidation: Bool,
    _ username: String,
    _ password: String
) {
    #if os(macOS)
        let dstDir = gitDstDir(FileManager.default)!.path
        gitbriSet(umbri.F.dstDir, dialectValueString(dstDir))
        gitbriSet(umbri.F.password, dialectValueString(password))
        gitbriSet(umbri.F.repository, dialectValueString(repository))
        gitbriSet(umbri.F.skipCertValidation, dialectValueBool(skipCertValidation))
        gitbriSet(umbri.F.username, dialectValueString(username))
        gitbriSet(umbri.F.willClone, dialectValueBool(true))
    #else
        gitSet(F.error, "Repository cloning is currently available on macOS")
    #endif
}

func gitCreateDstDir() {
    let fm = FileManager.default
    var ok = false
    if let dstDir = gitDstDir(fm) {
        ok = (try? fm.createDirectory(at: dstDir, withIntermediateDirectories: true)) != nil
    }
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

func gitSetup() {
    #if os(macOS)
        umbriSetup()
        let ctrl = gitbriComponent().pointee.ctrl
        dialectControllerRegisterFieldCallback(ctrl, umbri.F.resultClone) { c in
            let result = gitbriContextField(c, umbri.F.resultClone)
            gitSet(F.resultClone, Int(result.as.integer))
        }
        gitbriSet(umbri.F.didSetup, dialectValueBool(true))
    #endif
}
