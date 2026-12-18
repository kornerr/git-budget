#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct HFBView: View {
    let fbView: FBView
    @CUIObservedObject var vm: HFBVM

    init(
        _ fbView: FBView,
        _ vm: HFBVM
    ) {
        self.fbView = fbView
        self.vm = vm
    }

    var body: some View {
        NavigationSplitView {
            List(
                vm.sidebarItems.indices,
                id: \.self,
                selection: Binding<Int?>(
                    get: {
                        let id = vm.selectedSidebarItemId
                        return id == HFB_SIDEBAR_NONE ? nil : id
                    },
                    set: { hfbSet(F.inputSidebarItemId, $0 ?? HFB_SIDEBAR_NONE) }
                )
            ) { id in
                Text(vm.sidebarItems[id])
            }
        } detail: {
            VStack {
                if vm.selectedSidebarItemId == 0 {
                    fbView
                }
                else if vm.selectedSidebarItemId == 1 {
                    HFBPushView(vm)
                }
                else if vm.selectedSidebarItemId == 2 {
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
