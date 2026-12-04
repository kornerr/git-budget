#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct HGCRepositoryView: View {
    @CUIObservedObject var vm: HGCVM

    init(_ vm: HGCVM) {
        self.vm = vm
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Repository")
                .font(.headline)
            TextField(
                "Enter URL or local path",
                text: Binding(
                    get: { vm.inputRepoURL },
                    set: { hgcSet(F.inputRepoURL, $0) }
                )
            )
            Text("Username")
                .font(.subheadline)
            TextField(
                "Enter username",
                text: Binding(
                    get: { vm.inputUsername },
                    set: { hgcSet(F.inputUsername, $0) }
                )
            )
            SecureText("Password")
                .font(.callout)
            TextField(
                "Enter password or token",
                text: Binding(
                    get: { vm.inputPassword },
                    set: { hgcSet(F.inputPassword, $0) }
                )
            )
            Button(action: hgcSet(F.didPressSync, true) }) {
                Text("Sync")
            }
        }
            .frame(maxWidth: 420)
            .padding(40)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }
}
