import SwiftUI

@main
struct HSApp: App {
    @UIApplicationDelegateAdaptor(HSAppDelegate.self) private var appDelegate

    var body: some Scene {
        WindowGroup {
            HSView(
                FBView(appDelegate.impl.fbVM),
                appDelegate.impl.syncButton,
                appDelegate.impl.hsVM
            )
        }
    }
}
