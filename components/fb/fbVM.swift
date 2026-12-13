#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import Combine
#endif

final class FBVM: ObservableObject {
    @Published var reportedDate = ""
    @Published var spent = ""
    @Published var sumBefore = ""
    @Published var summary = ""
    @Published var weekBudget = ""

    static private(set) weak var shared: FBVM?

    init() {
        Self.shared = self
    }
}
