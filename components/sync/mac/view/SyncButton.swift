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
            ZStack {
                if !vm.title.isEmpty {
                    HStack {
                        Text(vm.title)
                            //.cuiContentTransition(.opacity)
                        ProgressView()
                            .cuiControlSize(.small)
                    }
                }
                else {
                    iconView
                }
            }
                .cuiAnimation(.easeInOut(duration: 0.5), value: vm.title)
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
