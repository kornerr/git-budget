import SwiftUI

@main
struct HFBApp: App {
    @UIApplicationDelegateAdaptor(HFBAppDelegate.self) private var appDelegate

    var body: some Scene {
        WindowGroup {
            HFBView(
                FBView(appDelegate.impl.fbVM),
                appDelegate.impl.hfbVM
            )
        }
    }
}
