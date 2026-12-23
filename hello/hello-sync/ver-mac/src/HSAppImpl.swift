final class HSAppImpl {
    let fb = FBComponent()
    let fbVM = FBVM()
    let git = GitComponent()
    let gitVM = GitVM()
    let hs = HSComponent()
    let hsVM = HSVM()

    init() {
        otherSetupConsoleLogging(fb.ctrl, "FB")
        otherSetupConsoleLogging(git.ctrl, "Git", [F.password])
        otherSetupConsoleLogging(hs.ctrl, "HS", [F.inputPassword, F.loadedPassword, F.password])
    }

    func setup() {
        fb.setup()
        hs.setup(gitVM.queue)
        git.setup()
    }

    func teardown() {
        hs.teardown(gitVM.queue)
    }
}
