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
            HStack(spacing: vm.title.isEmpty ? 0 : nil) {
                Text(vm.title.isEmpty ? "" : SYNC_LONG_WORD)
                    .cuiOpacity(0)
                    .overlay(alignment: .trailing) {
                        Text(vm.title)
                            //.cuiContentTransition(.opacity)
                    }
                ZStack {
                    iconView
                        .cuiOpacity(vm.title.isEmpty ? 1 : 0)
                    ProgressView()
                        .cuiControlSize(.small)
                        .cuiOpacity(vm.title.isEmpty ? 0 : 1)
                }
            }
                .cuiAnimation(.easeInOut(duration: 0.3), value: vm.title)
        }
            .help(vm.hint)
            .cuiAccessibilityLabel(vm.hint)
    }

    #if !os(Linux) && !os(Windows)
        private var appleIcon: Image? {
            #if os(macOS)
                return NSImage(named: NSImage.Name(vm.iconName)).map(Image.init(nsImage:))
            #else
                return Image(vm.iconName)
            #endif
        }
    #endif

    @ViewBuilder
    private var iconView: some View {
        #if os(Linux) || os(Windows)
            if let url = Bundle.module.url(forResource: vm.iconName, withExtension: "png") {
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
