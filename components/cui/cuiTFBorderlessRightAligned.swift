#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

public extension View {
    func tfBorderlessRightAligned() -> some View {
        #if os(Linux) || os(Windows)
            return self
        #else
            return textFieldStyle(.plain)
                .multilineTextAlignment(.trailing)
        #endif
    }
}
