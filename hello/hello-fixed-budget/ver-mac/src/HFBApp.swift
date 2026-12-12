import AppKit
import SwiftUI

@main
struct HFBApp: App {
    @NSApplicationDelegateAdaptor(HFBAppDelegate.self) private var appDelegate

    var body: some Scene {
        WindowGroup {
            HFBView(
                FBView(appDelegate.impl.fbVM),
                appDelegate.impl.hfbVM
            )
        }
            .desktopSize([640, 480])
    }
}
