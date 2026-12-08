final class HGPAppImpl {
    let git = GitComponent()
    let hgp = HGPComponent()
    let hgpVM = HGPVM()

    init() {
        otherSetupConsoleLogging(git.ctrl, "Git", [F.password])
        otherSetupConsoleLogging(hgp.ctrl, "HGP", [F.inputPassword, F.password])
    }

    func setup() {
        hgp.setup()
        git.setup()
    }

    func teardown() {
        hgp.teardown()
    }
}
