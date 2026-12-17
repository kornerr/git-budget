#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

public extension View {
    func cuiTextSelection(_ isEnabled: Bool) -> some View {
        #if os(Linux) || os(Windows)
            return self
        #else
            if isEnabled {
                return AnyView(textSelection(.enabled))
            }
            return AnyView(textSelection(.disabled))
        #endif
    }
}
