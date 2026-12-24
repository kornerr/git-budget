#if os(Linux) || os(Windows)
    import Foundation
    import SwiftCrossUI
#elseif os(macOS)
    import AppKit
    import SwiftUI
#else
    import SwiftUI
    import UIKit
#endif

public struct BUIIconButton: View {
    let action: @MainActor @Sendable () -> Void
    let icon: String
    let title: String

    public init(
        _ title: String,
        icon: String,
        action: @escaping @MainActor @Sendable () -> Void
    ) {
        self.action = action
        self.icon = icon
        self.title = title
    }

    public var body: some View {
        Button(action: action) {
            #if os(Linux) || os(Windows)
                if let url = Bundle.module.url(forResource: icon, withExtension: "png") {
                    Image(url)
                        .resizable()
                        .frame(width: 18, height: 18)
                }
                else {
                    Text(title)
                }
            #else
                if let appleIcon {
                    appleIcon
                        .renderingMode(.template)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 18, height: 18)
                }
                else {
                    Text(title)
                }
            #endif
        }
            .help(title)
            .cuiAccessibilityLabel(title)
    }

    #if !os(Linux) && !os(Windows)
        private var appleIcon: Image? {
            #if os(macOS)
                return NSImage(named: NSImage.Name(icon)).map(Image.init(nsImage:))
            #else
                return UIImage(named: icon).map(Image.init(uiImage:))
            #endif
        }
    #endif
}
