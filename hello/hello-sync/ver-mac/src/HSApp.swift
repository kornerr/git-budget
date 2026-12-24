import AppKit
import SwiftUI

@main
struct HSApp: App {
    @NSApplicationDelegateAdaptor(HSAppDelegate.self) private var appDelegate

    var body: some Scene {
        WindowGroup {
            HSView(
                FBView(appDelegate.impl.fbVM),
                appDelegate.impl.syncButton,
                appDelegate.impl.hsVM
            )
        }
            .desktopSize([640, 480])
    }
}
