#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

public struct CUISettingsToggle: View {
    let isOn: Binding<Bool>
    let title: String

    public init(
        _ title: String,
        isOn: Binding<Bool>
    ) {
        self.isOn = isOn
        self.title = title
    }

    public var body: some View {
        #if os(Linux) || os(Windows)
            Toggle(title, isOn: isOn)
                .toggleStyle(.switch)
                .frame(maxWidth: .infinity, alignment: .leading)
        #else
            HStack(spacing: 12) {
                Text(title)
                Spacer()
                Toggle(title, isOn: isOn)
                    .labelsHidden()
                    .toggleStyle(.switch)
            }
        #endif
    }
}

public extension View {
    func settingsTextFieldStyle() -> some View {
        #if os(Linux) || os(Windows)
            return self
        #else
            return textFieldStyle(.plain)
                .multilineTextAlignment(.trailing)
        #endif
    }
}
