#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import Combine
#endif

final class FBVM: ObservableObject {
    @Published var reportedDate = ""
    @Published var reportedDetails = ""
    @Published var spentOnReportedDate: Float = 0
    @Published var sumBeforeReportedDate: Float = 0
    @Published var weekBudget: Float = 0

    static private(set) weak var shared: FBVM?

    init() {
        Self.shared = self
    }
}
