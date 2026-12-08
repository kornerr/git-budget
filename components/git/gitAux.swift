import Foundation

func gitIsDstDirEmpty(_ dstDir: String) -> Bool {
    (try? FileManager.default.contentsOfDirectory(atPath: dstDir).isEmpty) ?? false
}
