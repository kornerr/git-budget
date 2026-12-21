import Foundation

func gitDeleteDir(_ path: String) -> Bool {
    let fm = FileManager.default
    var isDirectory: ObjCBool = false
    return fm.fileExists(atPath: path, isDirectory: &isDirectory) &&
        isDirectory.boolValue &&
        (try? fm.removeItem(atPath: path)) != nil
}

func gitIsDstDirEmpty(_ dstDir: String) -> Bool {
    (try? FileManager.default.contentsOfDirectory(atPath: dstDir).isEmpty) ?? false
}

func gitReportResult(
    _ key: String,
    _ result: Int
) {
    DispatchQueue.main.async {
        gitSet(key, result)
    }
}
