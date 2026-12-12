import SwiftUI

@main
struct HFBApp: App {
    @UIApplicationDelegateAdaptor(HFBAppDelegate.self) private var appDelegate

    var body: some Scene {
        WindowGroup {
            HFBView(
                appDelegate.impl.hfbVM,
                fbView: FBView(appDelegate.impl.fbVM)
            )
        }
    }
}
