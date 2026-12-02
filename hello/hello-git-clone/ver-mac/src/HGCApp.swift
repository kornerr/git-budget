import AppKit
import SwiftUI

@main
struct HGCApp: App {
    @NSApplicationDelegateAdaptor(HGCAppDelegate.self) private var appDelegate

    var body: some Scene {
        WindowGroup {
            HGCView(appDelegate.impl.hgcVM)
        }
            .defaultSize(width: 640, height: 480)
    }
}
