import SwiftCrossUI
import WinUIBackend

@main
struct HGCApp: App {
    let delegate = HGCAppDelegate()

    var body: some Scene {
        WindowGroup("Hello git clone") {
            HGCView(delegate.impl.hgcVM)
                .onAppear {
                    delegate.setup()
                }
        }
    }
}
