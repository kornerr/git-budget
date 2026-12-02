import UIKit

final class HGCAppDelegate:
    NSObject,
    UIApplicationDelegate
{
    let impl = HGCAppImpl()

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        impl.setup()
        return true
    }
}
