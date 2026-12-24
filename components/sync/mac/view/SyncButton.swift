#if os(Linux) || os(Windows)
    import Foundation
    import SwiftCrossUI
#elseif os(macOS)
    import AppKit
    import SwiftUI
#else
    import SwiftUI
#endif

struct SyncButton: View {
    @CUIObservedObject var vm: SyncVM

    init(_ vm: SyncVM) {
        self.vm = vm
    }

    var body: some View {
        Button {
            syncSet(F.didClick, true)
        } label: {
            if !vm.title.isEmpty {
                Text(vm.title)
            }
            else {
                iconView
            }
        }
            .help(vm.hint)
            .cuiAccessibilityLabel(vm.hint)
    }

    #if !os(Linux) && !os(Windows)
        private var appleIcon: Image? {
            #if os(macOS)
                return NSImage(named: NSImage.Name(vm.icon)).map(Image.init(nsImage:))
            #else
                return Image(vm.icon)
            #endif
        }
    #endif

    @ViewBuilder
    private var iconView: some View {
        #if os(Linux) || os(Windows)
            if let url = Bundle.module.url(forResource: vm.icon, withExtension: "png") {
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
