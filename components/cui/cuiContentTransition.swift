#if os(Linux) || os(Windows)
    import SwiftCrossUI

    public enum ContentTransition {
        case opacity
    }
#else
    import SwiftUI
#endif

public extension View {
    func cuiContentTransition(_ transition: ContentTransition) -> some View {
        #if os(Linux) || os(Windows)
            return self
        #else
            return contentTransition(transition)
        #endif
    }
}
