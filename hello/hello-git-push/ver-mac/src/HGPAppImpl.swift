final class HGPAppImpl {
    let git = GitComponent()
    let gitVM = GitVM()
    let hgp = HGPComponent()
    let hgpVM = HGPVM()

    init() {
        otherSetupConsoleLogging(git.ctrl, "Git", [F.password])
        otherSetupConsoleLogging(hgp.ctrl, "HGP", [F.inputPassword, F.loadedPassword, F.password])
    }

    func setup() {
        hgp.setup()
        git.setup()
    }

    func teardown() {
        hgp.teardown()
    }
}
