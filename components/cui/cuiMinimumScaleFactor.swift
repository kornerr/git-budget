#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

public extension View {
    func cuiMinimumScaleFactor() -> some View {
        #if os(Linux) || os(Windows)
            return self
        #else
            return minimumScaleFactor(CUI_TF_MINIMUM_SCALE)
        #endif
    }
}
