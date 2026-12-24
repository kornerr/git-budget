#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct HGPView: View {
    @CUIObservedObject var vm: HGPVM

    init(_ vm: HGPVM) {
        self.vm = vm
    }

    var body: some View {
        NavigationSplitView {
            List(
                vm.sidebarItems.indices,
                id: \.self,
                selection: Binding<Int?>(
                    get: { vm.selectedSidebarItemId },
                    set: { hgpSet(F.inputSidebarItemId, $0 ?? 0) }
                )
            ) { id in
                Text(vm.sidebarItems[id])
            }
        } detail: {
            VStack {
                if vm.selectedSidebarItemId == 0 {
                    HGPPushView(vm)
                } else {
                    HGPRepositoryView(vm)
                }
            }
                .toolbar(primaryAction: {
                    BUISyncButton(
                        title: "Sync",
                        icon: "SyncIcon",
                        hint: "Sync"
                    ) {
                        hgpSet(F.didClickSync, true)
                    }
                })
        }
    }
}
