import AppKit
import SwiftUI

@main
struct HFBApp: App {
    @NSApplicationDelegateAdaptor(HFBAppDelegate.self) private var appDelegate

    var body: some Scene {
        WindowGroup {
            HFBView(
                appDelegate.impl.hfbVM,
                fixedBudgetView: FixedBudgetView(appDelegate.impl.fixedBudgetVM)
            )
        }
            .desktopSize([640, 480])
    }
}
