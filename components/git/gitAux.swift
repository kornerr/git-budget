import Foundation

func gitDstDir(_ fm: FileManager) -> URL? {
    fm.urls(for: .applicationSupportDirectory, in: .userDomainMask).first?
        .appendingPathComponent(GIT_APP_DIR, isDirectory: true)
        .appendingPathComponent(GIT_REPO, isDirectory: true)
}

func gitIsDstDirEmpty(_ fm: FileManager) -> Bool {
    var isEmpty = false
    if let dstDir = gitDstDir(fm) {
        isEmpty = (try? fm.contentsOfDirectory(atPath: dstDir.path).isEmpty) ?? false
    }
    return isEmpty
}
