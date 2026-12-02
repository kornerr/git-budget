#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import Combine
#endif

final class HGCVM: ObservableObject {
    @Published var countText = ""

    static private(set) weak var shared: HGCVM?

    init() {
        Self.shared = self
    }
}
