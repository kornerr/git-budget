#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct HGPPushView: View {
    var body: some View {
        Button("Push") {
            hgpSet(F.didClickPush, true)
        }
    }
}
