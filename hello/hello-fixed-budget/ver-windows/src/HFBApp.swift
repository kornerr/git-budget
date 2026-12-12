import SwiftCrossUI
import WinUIBackend

@main
struct HFBApp: App {
    let delegate = HFBAppDelegate()

    var body: some Scene {
        WindowGroup("Hello fixed budget") {
            HFBView(
                delegate.impl.hfbVM,
                fixedBudgetView: FixedBudgetView(delegate.impl.fixedBudgetVM)
            )
                .onAppear {
                    delegate.setup()
                }
        }
    }
}
