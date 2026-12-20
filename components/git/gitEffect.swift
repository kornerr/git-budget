import Foundation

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

func gitQueue(
    _ field: CInt,
    _ value: Bool
) {
    gitSubmit {
        gitbriSet(field, dialectValueBool(value))
    }
}

func gitQueue(
    _ field: CInt,
    _ value: String
) {
    gitSubmit {
        gitbriSet(field, dialectValueString(value))
    }
}

func gitReportResult(
    _ key: String,
    _ result: Int
) {
    DispatchQueue.main.async {
        gitSet(key, result)
    }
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
    gitbriSet(umbri.F.didSetup, dialectValueBool(true))
}

func gitSubmit(_ work: @escaping @Sendable () -> Void) {
    GitComponent.singleton!.submit(work)
}
