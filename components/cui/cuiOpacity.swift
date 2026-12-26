#if os(Linux)
    import GtkBackend
    import SwiftCrossUI
#elseif os(Windows)
    import SwiftCrossUI
    import WinUIBackend
#else
    import SwiftUI
#endif

public extension View {
    func cuiOpacity(_ opacity: Double) -> some View {
        #if os(Linux) || os(Windows)
            return inspect(.afterUpdate) { widget in
                widget.opacity = opacity
            }
        #else
            return self.opacity(opacity)
        #endif
    }
}
