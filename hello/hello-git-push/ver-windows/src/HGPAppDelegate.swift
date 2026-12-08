final class HGPAppDelegate {
    let impl = HGPAppImpl()

    func setup() {
        impl.setup()
        otherSetupWindowIcon(101)
    }
}
