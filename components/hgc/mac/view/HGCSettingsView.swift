#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct HGCSettingsView: View {
    init() { }

    var body: some View {
        VStack(spacing: 16) {
            Text("TODO-Settings")
        }
            .padding(40)
    }
}
