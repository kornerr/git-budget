import UIKit

func hfbConfirmDeleteLocalRepoDir() {
    Task { @MainActor in
        let scene = UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .first { $0.activationState == .foregroundActive }
        let alert = UIAlertController(
            title: "Delete local repository?",
            message: "This will remove local changes and unpushed commits. The remote repository will be unaffected.",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Delete", style: .destructive) { _ in
            hfbSet(F.didConfirmDeleteLocalRepoDir, true)
        })
        scene?.keyWindow?.rootViewController?.present(alert, animated: true)
    }
}
