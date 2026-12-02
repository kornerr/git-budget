final class HGCAppImpl {
    let hgc = HGCComponent()
    let hgcVM = HGCVM()
    let git = GitComponent()

    func setup() {
        otherSetupConsoleLogging(hgc.ctrl, "HGC")
        hgc.setup()
        otherSetupConsoleLogging(git.ctrl, "Git")
        git.setup()
    }
}
