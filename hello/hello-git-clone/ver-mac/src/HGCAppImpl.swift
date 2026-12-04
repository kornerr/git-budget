#if os(macOS)
    import umbri
#endif

final class HGCAppImpl {
    let git = GitComponent()
    let hgc = HGCComponent()
    let hgcVM = HGCVM()

    init() {
        otherSetupConsoleLogging(git.ctrl, "Git")
        otherSetupConsoleLogging(
            hgc.ctrl,
            "HGC",
            excluding: [F.inputRepoURL, F.repoURL]
        )
    }

    func setup() {
        hgc.setup()
        git.setup()
    }

    func teardown() {
        #if os(macOS)
            umbriTeardown()
        #endif
    }
}
