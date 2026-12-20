#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

public extension View {
    func cuiTextInputAutocapitalization(_ isEnabled: Bool) -> some View {
        #if os(iOS)
            return textInputAutocapitalization(isEnabled ? .sentences : .never)
        #else
            return self
        #endif
    }
}
