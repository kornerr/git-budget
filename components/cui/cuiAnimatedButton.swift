#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct CUIAnimatedButton<Value: Hashable, Label: View>: View {
    let action: @MainActor @Sendable () -> Void
    let duration: Double
    let label: Label
    let value: Value

    init(
        duration: Double,
        value: Value,
        action: @escaping @MainActor @Sendable () -> Void,
        @ViewBuilder label: () -> Label
    ) {
        self.action = action
        self.duration = duration
        self.label = label()
        self.value = value
    }

    var body: some View {
        #if os(Linux) || os(Windows)
            Button(action: action) {
                label
            }
        #else
            Button(action: action) {
                ZStack {
                    label
                        .id(value)
                        .transition(.scale.combined(with: .opacity))
                }
            }
                .animation(.easeInOut(duration: duration), value: value)
        #endif
    }
}
