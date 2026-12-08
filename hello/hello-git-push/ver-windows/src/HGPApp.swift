import SwiftCrossUI
import WinUIBackend

@main
struct HGPApp: App {
    let delegate = HGPAppDelegate()

    var body: some Scene {
        WindowGroup("Hello git push") {
            HGPView(delegate.impl.hgpVM)
                .onAppear {
                    delegate.setup()
                }
        }
    }
}
