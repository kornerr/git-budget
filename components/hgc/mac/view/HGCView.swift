#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct HGCView: View {
    @CUIObservedObject var vm: HGCVM
    @State private var selectedItemId: Int = 0
    private let items = ["Hello", "Settings"]

    init(_ vm: HGCVM) {
        self.vm = vm
    }

    var body: some View {
        NavigationSplitView {
            List(
                items.indices,
                id: \.self,
                selection: Binding<Int?>(
                    get: { selectedItemId },
                    set: { selectedItemId = $0 ?? selectedItemId }
                )
            ) { itemId in
                Text(items[itemId])
            }
        } detail: {
            detail(selectedItemId)
        }
    }

    @ViewBuilder
    private func detail(_ itemId: Int) -> some View {
        if itemId == 0 {
            HGCHelloView(vm)
        } else {
            HGCSettingsView()
        }
    }
}
