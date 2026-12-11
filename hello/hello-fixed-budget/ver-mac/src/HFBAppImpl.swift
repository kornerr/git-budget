final class HFBAppImpl {
    let git = GitComponent()
    let hfb = HFBComponent()
    let hfbVM = HFBVM()

    init() {
        otherSetupConsoleLogging(git.ctrl, "Git", [F.password])
        otherSetupConsoleLogging(hfb.ctrl, "HFB", [F.inputPassword, F.loadedPassword, F.password])
    }

    func setup() {
        hfb.setup()
        git.setup()
    }

    func teardown() {
        hfb.teardown()
    }
}
