#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import Combine
#endif

final class HGCVM: ObservableObject {
    @Published var countText = ""
    @Published var password = ""
    @Published var repository = ""
    @Published var selectedSidebarItemId = 0
    @Published var sidebarItems = [String]()
    @Published var skipCertValidation = false
    @Published var username = ""

    static private(set) weak var shared: HGCVM?

    init() {
        Self.shared = self
    }
}
