import SwiftUI

@main
struct HGPApp: App {
    @UIApplicationDelegateAdaptor(HGPAppDelegate.self) private var appDelegate

    var body: some Scene {
        WindowGroup {
            HGPView(appDelegate.impl.hgpVM)
        }
    }
}
