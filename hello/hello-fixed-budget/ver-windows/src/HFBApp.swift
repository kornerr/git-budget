import SwiftCrossUI
import WinUIBackend

@main
struct HFBApp: App {
    let delegate = HFBAppDelegate()

    var body: some Scene {
        WindowGroup("Hello fixed budget") {
            HFBView(
                FBView(delegate.impl.fbVM),
                delegate.impl.hfbVM
            )
                .onAppear {
                    delegate.setup()
                }
        }
    }
}
