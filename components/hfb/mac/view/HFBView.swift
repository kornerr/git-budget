#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct HFBView: View {
    @CUIObservedObject var vm: HFBVM

    init(_ vm: HFBVM) {
        self.vm = vm
    }

    var body: some View {
        NavigationSplitView {
            List(
                vm.sidebarItems.indices,
                id: \.self,
                selection: Binding<Int?>(
                    get: { vm.selectedSidebarItemId },
                    set: { hfbSet(F.inputSidebarItemId, $0 ?? 0) }
                )
            ) { id in
                Text(vm.sidebarItems[id])
            }
        } detail: {
            VStack {
                if vm.selectedSidebarItemId == 0 {
                    HFBPushView(vm)
                } else {
                    HFBRepositoryView(vm)
                }
            }
                .toolbar(primaryAction: {
                    CUIIconButton("Sync", icon: "SyncIcon") {
                        hfbSet(F.didClickSync, true)
                    }
                })
        }
    }
}
