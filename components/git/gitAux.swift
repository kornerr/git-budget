import Foundation

func gitDstDir(_ fm: FileManager) -> URL? {
    fm.urls(for: .applicationSupportDirectory, in: .userDomainMask).first?
        .appendingPathComponent(GIT_APP_DIR, isDirectory: true)
        .appendingPathComponent(GIT_REPO, isDirectory: true)
}
