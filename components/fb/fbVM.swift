#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import Combine
#endif

final class FBVM: ObservableObject {
    @Published var inputSpent = ""
    @Published var inputSumBefore = ""
    @Published var reportedDate = ""
    @Published var summary = ""
    @Published var weekBudget: Float = 0

    static private(set) weak var shared: FBVM?

    init() {
        Self.shared = self
    }
}
