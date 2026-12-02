import SwiftUI

@main
struct HGCApp: App {
    @UIApplicationDelegateAdaptor(HGCAppDelegate.self) private var appDelegate

    var body: some Scene {
        WindowGroup {
            HGCView(appDelegate.impl.hgcVM)
        }
    }
}
