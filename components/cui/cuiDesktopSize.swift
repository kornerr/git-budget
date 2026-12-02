#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

public extension Scene {
    func desktopSize(_ size: [Int]) -> some Scene {
        #if os(Linux) || os(Windows)
            return defaultSize(width: size[0], height: size[1])
        #elseif os(macOS)
            return defaultSize(width: CGFloat(size[0]), height: CGFloat(size[1]))
        #else
            return self
        #endif
    }
}
