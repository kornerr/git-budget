import UIKit

final class HFBAppDelegate:
    NSObject,
    UIApplicationDelegate
{
    let impl = HFBAppImpl()

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        impl.setup()
        return true
    }

    func applicationWillTerminate(_ application: UIApplication) {
        impl.teardown()
    }
}
