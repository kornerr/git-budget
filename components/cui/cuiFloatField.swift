#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct CUIFloatField: View {
    let title: String
    let value: Binding<Float>

    init(
        _ title: String,
        value: Binding<Float>
    ) {
        self.title = title
        self.value = value
    }

    var body: some View {
        #if os(Linux) || os(Windows)
            TextField(title, value: value)
        #else
            TextField(title, value: value, format: .number)
        #endif
    }
}
