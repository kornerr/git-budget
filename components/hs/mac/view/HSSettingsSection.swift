#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct HSSettingsSection<Content: View>: View {
    let content: Content
    let title: String?

    init(
        _ title: String? = nil,
        @ViewBuilder content: () -> Content
    ) {
        self.content = content()
        self.title = title
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if let title {
                Text(title)
                    .font(.headline)
                    .padding(.leading, 12)
            }
            VStack(spacing: 0) {
                content
            }
                .padding(.horizontal, 12)
                .background(Color.gray.opacity(0.085))
                .cornerRadius(12)
        }
    }
}

extension FBView {
    typealias HFBSettingsSection = HSSettingsSection
}
