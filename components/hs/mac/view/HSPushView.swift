#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct HSPushView: View {
    @CUIObservedObject var vm: HSVM

    init(_ vm: HSVM) {
        self.vm = vm
    }

    var body: some View {
        VStack {
            Button("Add line") {
                hsSet(F.didClickAddLine, true)
            }
            Button("Commit") {
                hsSet(F.didClickCommit, true)
            }
            Button("Push") {
                hsSet(F.didClickPush, true)
            }
        }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
    }
}
