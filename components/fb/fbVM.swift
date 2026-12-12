#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import Combine
#endif

final class FBVM: ObservableObject {
    @Published var leftBeforeYesterday: Float = 0
    @Published var spentYesterday: Float = 0
    @Published var weekEndBudget: Float = 0
    @Published var workWeekBudget: Float = 0
    @Published var yesterdayDate = ""
    @Published var yesterdayDetails = ""

    static private(set) weak var shared: FBVM?

    init() {
        Self.shared = self
    }
}
