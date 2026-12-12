import SwiftUI

@main
struct HFBApp: App {
    @UIApplicationDelegateAdaptor(HFBAppDelegate.self) private var appDelegate

    var body: some Scene {
        WindowGroup {
            HFBView(
                appDelegate.impl.hfbVM,
                fixedBudgetView: FixedBudgetView(appDelegate.impl.fixedBudgetVM)
            )
        }
    }
}
