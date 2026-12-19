import SwiftCrossUI

struct HFBLocalRepositoryActions: View {
    let open: @MainActor @Sendable () -> Void

    var body: some View {
        Button("Open local repository", action: open)
    }
}
