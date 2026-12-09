#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import Combine
#endif

final class HGPVM: ObservableObject {
    @Published var fileContents = ""
    @Published var fileName = ""
    @Published var password = ""
    @Published var repository = ""
    @Published var selectedSidebarItemId = 0
    @Published var sidebarItems = [String]()
    @Published var skipCertValidation = false
    @Published var username = ""

    static private(set) weak var shared: HGPVM?

    init() {
        Self.shared = self
    }
}
