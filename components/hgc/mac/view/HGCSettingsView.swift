#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct HGCSettingsView: View {
    @CUIObservedObject var vm: HGCVM

    init(_ vm: HGCVM) {
        self.vm = vm
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Repository")
                .font(.headline)
            TextField(
                "https://example.com/owner/repo.git",
                text: Binding(
                    get: { vm.inputRepoURL },
                    set: { hgcSet(F.inputRepoURL, $0) }
                )
            )
            if
                !vm.inputRepoURL.isEmpty &&
                vm.repoURL.isEmpty
            {
                Text("Enter a valid repository URL.")
                    .font(.subheadline)
                    .foregroundColor(.red)
            }
        }
            .frame(maxWidth: 420)
            .padding(40)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }
}
