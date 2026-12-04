#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import Combine
#endif

final class HGCVM: ObservableObject {
    @Published var countText = ""
    @Published var inputRepoURL = ""
    @Published var repoURL = ""
    @Published var selectedSidebarItemId = 0
    @Published var sidebarItems = [String]()

    static private(set) weak var shared: HGCVM?

    init() {
        Self.shared = self
    }
}
