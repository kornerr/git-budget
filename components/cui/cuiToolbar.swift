#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

public extension View {
    func toolbar<Action: View>(@ViewBuilder primaryAction: () -> Action) -> some View {
        #if os(Linux) || os(Windows)
            return VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Spacer()
                    primaryAction()
                }
                self
            }
        #else
            return toolbar {
                ToolbarItem(placement: .primaryAction) {
                    primaryAction()
                }
            }
        #endif
    }
}
