final class HGCAppImpl {
    let git = GitComponent()
    let hgc = HGCComponent()
    let hgcVM = HGCVM()

    init() {
        otherSetupConsoleLogging(git.ctrl, "Git")
        otherSetupConsoleLogging(hgc.ctrl, "HGC")
    }

    func setup() {
        hgc.setup()
        git.setup()
    }
}
