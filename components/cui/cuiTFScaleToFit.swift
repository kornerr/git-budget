#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI

    private let minimumScale: CGFloat = 0.6
#endif

public extension View {
    func cuiTFScaleToFit(_ value: String) -> some View {
        #if os(Linux) || os(Windows)
            return self
        #elseif os(macOS)
            // macOS TextField ignores minimumScaleFactor
            let font = NSFont.preferredFont(forTextStyle: .body)
            let minimum = font.pointSize * minimumScale
            return GeometryReader { area in
                // Leave room for the insertion point
                let width = area.size.width - 4
                let sizes = stride(from: font.pointSize, through: minimum, by: -0.5)
                let size = sizes.first { size in
                    let attrs = [NSAttributedString.Key.font: NSFont.systemFont(ofSize: size)]
                    return (value as NSString).size(withAttributes: attrs).width <= width
                }
                self
                    .font(.system(size: size ?? minimum))
                    .frame(maxHeight: .infinity)
            }
                .frame(height: ceil(font.ascender - font.descender + font.leading))
        #else
            return minimumScaleFactor(minimumScale)
        #endif
    }
}
