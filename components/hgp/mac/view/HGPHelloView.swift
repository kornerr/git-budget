#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct HGPHelloView: View {
    @CUIObservedObject var vm: HGPVM

    init(_ vm: HGPVM) {
        self.vm = vm
    }

    var body: some View {
        VStack(spacing: 16) {
            Text("Hello, git clone!")
                .font(.largeTitle)
            Text(vm.countText)
                .font(.title3.monospaced())
            Button("Increment") {
                hgpSet(F.didClickIncrement, true)
            }
        }
            .padding(40)
    }
}
