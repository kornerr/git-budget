#if os(Linux) || os(Windows)
    import SwiftCrossUI

    public enum ControlSize {
        case mini
        case small
    }
#else
    import SwiftUI
#endif

public extension View {
    func cuiControlSize(_ size: ControlSize) -> some View {
        #if os(Linux) || os(Windows)
            return self
        #else
            return controlSize(size)
        #endif
    }
}
