final class HSAppImpl {
    let fb = FBComponent()
    let fbVM = FBVM()
    let git = GitComponent()
    let gitVM = GitVM()
    let hs = HSComponent()
    let hsVM = HSVM()
    let sync = SyncComponent()
    let syncVM = SyncVM()

    @MainActor var syncButton: SyncButton {
        SyncButton(
            syncVM,
            icon: "SyncIcon",
            hint: "Sync"
        ) {
            hsSet(F.didClickSync, true)
        }
    }

    init() {
        otherSetupConsoleLogging(fb.ctrl, "FB")
        otherSetupConsoleLogging(git.ctrl, "Git", [F.password])
        otherSetupConsoleLogging(hs.ctrl, "HS", [F.inputPassword, F.loadedPassword, F.password])
        otherSetupConsoleLogging(sync.ctrl, "Sync")
    }

    func setup() {
        fb.setup()
        hs.setup(gitVM.queue)
        git.setup()
        sync.setup()
    }

    func teardown() {
        hs.teardown(gitVM.queue)
    }
}
