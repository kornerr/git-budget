#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import Combine
#endif

final class FBVM: ObservableObject {
    @Published var inputSpent = ""
    @Published var inputSumBefore = ""
    @Published var inputWeekBudget = ""
    @Published var reportedDate = ""
    @Published var summary = ""

    static private(set) weak var shared: FBVM?

    init() {
        Self.shared = self
    }
}
