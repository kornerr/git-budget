#if os(Linux) || os(Windows)
    import Foundation
    import SwiftCrossUI
#elseif os(macOS)
    import AppKit
    import SwiftUI
#else
    import SwiftUI
#endif

public struct BUISyncButton: View {
    let action: @MainActor @Sendable () -> Void
    let hint: String
    let icon: String
    let title: String

    public init(
        title: String,
        icon: String,
        hint: String,
        action: @escaping @MainActor @Sendable () -> Void
    ) {
        self.action = action
        self.hint = hint
        self.icon = icon
        self.title = title
    }

    public var body: some View {
        Button(action: action) {
            if !title.isEmpty {
                Text(title)
            }
            else {
                iconView
            }
        }
            .help(hint)
            .cuiAccessibilityLabel(hint)
    }

    #if !os(Linux) && !os(Windows)
        private var appleIcon: Image? {
            #if os(macOS)
                return NSImage(named: NSImage.Name(icon)).map(Image.init(nsImage:))
            #else
                return Image(icon)
            #endif
        }
    #endif

    @ViewBuilder
    private var iconView: some View {
        #if os(Linux) || os(Windows)
            if let url = Bundle.module.url(forResource: icon, withExtension: "png") {
                Image(url)
                    .resizable()
                    .frame(width: 18, height: 18)
            }
        #else
            if let appleIcon {
                appleIcon
                    .renderingMode(.template)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 18, height: 18)
            }
        #endif
    }
}
