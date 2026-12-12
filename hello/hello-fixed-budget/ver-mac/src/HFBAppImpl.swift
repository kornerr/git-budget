final class HFBAppImpl {
    let fb = FBComponent()
    let fbVM = FBVM()
    let git = GitComponent()
    let hfb = HFBComponent()
    let hfbVM = HFBVM()

    init() {
        otherSetupConsoleLogging(fb.ctrl, "FB")
        otherSetupConsoleLogging(git.ctrl, "Git", [F.password])
        otherSetupConsoleLogging(hfb.ctrl, "HFB", [F.inputPassword, F.loadedPassword, F.password])
    }

    func setup() {
        fb.setup()
        hfb.setup()
        git.setup()
    }

    func teardown() {
        hfb.teardown()
    }
}
