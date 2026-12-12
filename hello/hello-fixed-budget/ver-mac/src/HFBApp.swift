import AppKit
import SwiftUI

@main
struct HFBApp: App {
    @NSApplicationDelegateAdaptor(HFBAppDelegate.self) private var appDelegate

    var body: some Scene {
        WindowGroup {
            HFBView(
                appDelegate.impl.hfbVM,
                fbView: FBView(appDelegate.impl.fbVM)
            )
        }
            .desktopSize([640, 480])
    }
}
