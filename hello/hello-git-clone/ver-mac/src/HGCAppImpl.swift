final class HGCAppImpl {
    let git = GitComponent()
    let gitVM = GitVM()
    let hgc = HGCComponent()
    let hgcVM = HGCVM()

    init() {
        otherSetupConsoleLogging(git.ctrl, "Git", [F.password])
        otherSetupConsoleLogging(hgc.ctrl, "HGC", [F.inputPassword, F.loadedPassword, F.password])
    }

    func setup() {
        hgc.setup()
        git.setup()
    }

    func teardown() {
        hgc.teardown()
    }
}
