#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct HGCRepositoryView: View {
    @CUIObservedObject var vm: HGCVM

    init(_ vm: HGCVM) {
        self.vm = vm
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Repository")
                .font(.headline)
            TextField(
                "URL or local path",
                text: Binding(
                    get: { vm.inputRepoURL },
                    set: { hgcSet(F.inputRepoURL, $0) }
                )
            )
        }
            .frame(maxWidth: 420)
            .padding(40)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }
}
