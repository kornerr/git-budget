#if os(Linux) || os(Windows)
    import SwiftCrossUI

    public struct Animation {
        public static func easeInOut(duration: Double) -> Animation {
            return Animation()
        }
    }
#else
    import SwiftUI
#endif

public extension View {
    func cuiAnimation<Value: Equatable>(
        _ animation: Animation?,
        value: Value
    ) -> some View {
        #if os(Linux) || os(Windows)
            return self
        #else
            return self.animation(animation, value: value)
        #endif
    }
}
