#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct HSSettingsRow<Field: View>: View {
    let field: Field
    let title: String

    init(
        _ title: String,
        @ViewBuilder field: () -> Field
    ) {
        self.field = field()
        self.title = title
    }

    var body: some View {
        HStack(spacing: 12) {
            Text(title)
                .layoutPriority(1)
            field
                .cuiTFBorderlessRightAligned()
        }
            .frame(minHeight: 36)
            .padding(.vertical, 4)
    }
}

extension FBView {
    typealias HFBSettingsRow = HSSettingsRow
}
