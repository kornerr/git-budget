final class HGCAppDelegate {
    let impl = HGCAppImpl()

    func setup() {
        impl.setup()
        otherSetupWindowIcon(101)
    }
}
