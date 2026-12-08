#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct HGCHelloView: View {
    @CUIObservedObject var vm: HGCVM

    init(_ vm: HGCVM) {
        self.vm = vm
    }

    var body: some View {
        VStack(spacing: 16) {
            Text("Hello, git clone!")
                .font(.largeTitle)
            Text(vm.countText)
                .font(.title3.monospaced())
            Button("Increment") {
                hgcSet(F.didClickIncrement, true)
            }
        }
            .padding(40)
    }
}
