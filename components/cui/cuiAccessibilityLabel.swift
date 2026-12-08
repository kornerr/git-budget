#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

public extension View {
    func cuiAccessibilityLabel(_ label: String) -> some View {
        #if os(Linux) || os(Windows)
            return self
        #else
            return accessibilityLabel(label)
        #endif
    }
}
