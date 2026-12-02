import AppKit
import SwiftUI

@main
struct HGCApp: App {
    @NSApplicationDelegateAdaptor(HGCAppDelegate.self) private var appDelegate

    var body: some Scene {
        WindowGroup {
            HGCView(appDelegate.impl.hgcVM)
        }
            .desktopSize([640, 480])
    }
}
