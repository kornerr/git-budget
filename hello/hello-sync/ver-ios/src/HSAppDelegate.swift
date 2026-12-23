import UIKit

final class HSAppDelegate:
    NSObject,
    UIApplicationDelegate
{
    let impl = HSAppImpl()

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
