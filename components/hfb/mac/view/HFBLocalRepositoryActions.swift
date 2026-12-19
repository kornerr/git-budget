import SwiftUI

struct HFBLocalRepositoryActions: View {
    let open: @MainActor @Sendable () -> Void

    var body: some View {
        Menu("Local repository") {
            Button("Show in Finder", action: open)
        }
            .fixedSize()
    }
}
