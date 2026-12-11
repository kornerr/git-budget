final class HFBAppDelegate {
    let impl = HFBAppImpl()

    func setup() {
        impl.setup()
        otherSetupWindowIcon(101)
    }
}
