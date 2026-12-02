import AppKit

final class HGCAppDelegate:
    NSObject,
    NSApplicationDelegate
{
    let impl = HGCAppImpl()

    func applicationDidFinishLaunching(_ notification: Notification) {
        // Bring the app to the foreground
        NSApp.setActivationPolicy(.regular)
        NSApp.activate(ignoringOtherApps: true)

        impl.hgc.onSetupGit = hgcSetupGit
        impl.setup()
    }

    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        return true
    }
}
