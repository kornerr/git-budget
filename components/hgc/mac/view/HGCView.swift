#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct HGCView: View {
    @CUIObservedObject var vm: HGCVM

    init(_ vm: HGCVM) {
        self.vm = vm
    }

    var body: some View {
        NavigationSplitView {
            List(
                vm.sidebarItems.indices,
                id: \.self,
                selection: Binding<Int?>(
                    get: { vm.selectedSidebarItemId },
                    set: { hgcSet(F.userSelectedSidebarItemId, $0 ?? 0) }
                )
            ) { id in
                Text(vm.sidebarItems[id])
            }
        } detail: {
            if vm.selectedSidebarItemId == 0 {
                HGCHelloView(vm)
            } else {
                HGCSettingsView()
            }
        }
    }
}
