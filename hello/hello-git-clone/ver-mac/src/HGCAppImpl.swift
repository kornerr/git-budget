final class HGCAppImpl {
    let hgc = HGCComponent()
    let hgcVM = HGCVM()

    func setup() {
        otherSetupConsoleLogging(hgc.ctrl, "HGC")
        hgc.setup()
    }
}
