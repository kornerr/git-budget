import AppKit

func hfbConfirmDeleteLocalRepoDir() {
    Task { @MainActor in
        let alert = NSAlert()
        alert.messageText = "Delete local repository?"
        alert.informativeText = "This will remove local changes and unpushed commits. The remote repository will be unaffected."
        alert.addButton(withTitle: "Cancel")
        alert.addButton(withTitle: "Delete").hasDestructiveAction = true
        let response = alert.runModal()
        response == .alertSecondButtonReturn ? hfbSet(F.didConfirmDeleteLocalRepoDir, true) : ()
    }
}
