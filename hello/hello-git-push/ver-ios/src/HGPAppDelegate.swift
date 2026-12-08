import UIKit

final class HGPAppDelegate:
    NSObject,
    UIApplicationDelegate
{
    let impl = HGPAppImpl()

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        impl.setup()
        return true
    }
}
