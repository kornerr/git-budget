import AppKit
import SwiftUI

@main
struct HGPApp: App {
    @NSApplicationDelegateAdaptor(HGPAppDelegate.self) private var appDelegate

    var body: some Scene {
        WindowGroup {
            HGPView(appDelegate.impl.hgpVM)
        }
            .desktopSize([640, 480])
    }
}
