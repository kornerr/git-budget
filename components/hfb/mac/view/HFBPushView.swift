#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct HFBPushView: View {
    @CUIObservedObject var vm: HFBVM

    init(_ vm: HFBVM) {
        self.vm = vm
    }

    var body: some View {
        VStack {
            Button("Add line") {
                hfbSet(F.didClickAddLine, true)
            }
            Button("Commit") {
                hfbSet(F.didClickCommit, true)
            }
            Button("Push") {
                hfbSet(F.didClickPush, true)
            }
        }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
    }
}
