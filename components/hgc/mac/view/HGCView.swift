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
    @State private var repositoryURL = ""
    @State private var selection: HGCSection? = .hello

    init(_ vm: HGCVM) {
        self.vm = vm
    }

    var body: some View {
        #if os(iOS)
            if #available(iOS 16, *) {
                splitView
            } else {
                NavigationView {
                    List(HGCSection.allCases) { section in
                        NavigationLink {
                            detail(section)
                        } label: {
                            Text(section.rawValue)
                        }
                    }
                    detail(.hello)
                }
            }
        #else
            splitView
        #endif
    }

    @available(iOS 16, *)
    private var splitView: some View {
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
            VStack(spacing: 16) {
                Text("Hello, git clone!")
                    .font(.largeTitle)
                Text(vm.countText)
                    .font(.title3.monospaced())
                Button("Increment") {
                    hgcSet(F.didClickIncrement, true)
                }
            }
                .padding(40)
        case .settings:
            TextField("Repository URL", text: $repositoryURL)
                .frame(maxWidth: 420)
                .padding(40)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        }
    }
}
