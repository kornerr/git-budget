#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

private enum HGCSection: String, CaseIterable, Identifiable {
    case hello = "Hello"
    case settings = "Settings"

    var id: Self {
        return self
    }
}

struct HGCView: View {
    @CUIObservedObject var vm: HGCVM
    @State private var selection: HGCSection? = .hello

    init(_ vm: HGCVM) {
        self.vm = vm
    }

    var body: some View {
        NavigationSplitView {
            List(HGCSection.allCases, selection: $selection) { section in
                Text(section.rawValue)
            }
        } detail: {
            detail(selection ?? .hello)
        }
    }

    @ViewBuilder
    private func detail(_ section: HGCSection) -> some View {
        switch section {
        case .hello:
            HGCHelloView(vm)
        case .settings:
            HGCSettingsView()
        }
    }
}
