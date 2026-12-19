import SwiftUI

struct HFBLocalRepositoryActions: View {
    let open: @MainActor @Sendable () -> Void

    var body: some View {
        Menu("Local repository") {
            Button("Open", action: open)
        }
            .fixedSize()
    }
}
