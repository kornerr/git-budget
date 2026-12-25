final class HSAppImpl {
    let fb = FBComponent()
    let fbVM = FBVM()
    let git = GitComponent()
    let gitVM = GitVM()
    let hs = HSComponent()
    let hsVM = HSVM()
    let sync = SyncComponent()
    let syncVM = SyncVM()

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
        sync.setup(syncVM.timer)
    }

    func teardown() {
        sync.teardown(syncVM.timer)
        hs.teardown(gitVM.queue)
    }
}
