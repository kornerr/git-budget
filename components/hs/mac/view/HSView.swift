#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct HSView: View {
    let fbView: FBView
    let syncButton: SyncButton
    @CUIObservedObject var vm: HSVM

    init(
        _ fbView: FBView,
        _ syncButton: SyncButton,
        _ vm: HSVM
    ) {
        self.fbView = fbView
        self.syncButton = syncButton
        self.vm = vm
    }

    var body: some View {
        NavigationSplitView {
            List(
                vm.sidebarItems.indices,
                id: \.self,
                selection: Binding<Int?>(
                    get: { hsIdToNone(vm.selectedSidebarItemId) },
                    set: { hsSet(F.inputSidebarItemId, hsNoneToId($0)) }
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
                    HSPushView(vm)
                }
                else if vm.selectedSidebarItemId == 2 {
                    HSRepositoryView(vm)
                }
            }
                .toolbar(primaryAction: {
                    syncButton
                })
        }
    }
}
