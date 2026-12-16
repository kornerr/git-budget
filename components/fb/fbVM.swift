#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import Combine
#endif

final class FBVM: ObservableObject {
    @Published var reportedDayMonth = ""
    @Published var spent = ""
    @Published var spentBefore = ""
    @Published var summary = ""
    @Published var weekBudget = ""

    static private(set) weak var shared: FBVM?

    init() {
        Self.shared = self
    }
}
