import Dispatch
#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import Combine
#endif

final class SyncVM: ObservableObject {
    @Published var hint = ""
    @Published var iconName = ""
    @Published var isLoading = false
    let timer = DispatchSource.makeTimerSource(queue: .main)
    @Published var title = ""

    static private(set) weak var shared: SyncVM?

    init() {
        Self.shared = self
    }
}

func syncVM() -> SyncVM {
    return SyncVM.shared!
}
