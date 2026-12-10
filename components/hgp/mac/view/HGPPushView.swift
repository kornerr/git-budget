#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct HGPPushView: View {
    @CUIObservedObject var vm: HGPVM

    init(_ vm: HGPVM) {
        self.vm = vm
    }

    var body: some View {
        Button("Push") {
            hgpSet(F.didClickPush, true)
        }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
    }
}
