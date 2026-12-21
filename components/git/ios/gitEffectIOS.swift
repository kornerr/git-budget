import UIKit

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
}

func gitReportError(_ error: String) {
    Task { @MainActor in
        let scene = UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .first { $0.activationState == .foregroundActive }
        let alert = UIAlertController(title: "Git error", message: error, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        scene?.keyWindow?.rootViewController?.present(alert, animated: true)
    }
}
