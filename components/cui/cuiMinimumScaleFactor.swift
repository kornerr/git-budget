#if os(Linux) || os(Windows)
    import Foundation
    import SwiftCrossUI
#else
    import SwiftUI
#endif

public extension View {
    func cuiMinimumScaleFactor(_ factor: CGFloat) -> some View {
        #if os(Linux) || os(Windows)
            return self
        #else
            return minimumScaleFactor(factor)
        #endif
    }
}
