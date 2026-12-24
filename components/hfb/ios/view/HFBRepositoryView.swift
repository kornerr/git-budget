import SwiftUI

struct HFBRepositoryView: View {
    @CUIObservedObject var vm: HFBVM

    init(_ vm: HFBVM) {
        self.vm = vm
    }

    var body: some View {
        Form {
            connectionSection
            authenticationSection
            Menu {
                Button("Delete...", role: .destructive) {
                    hfbSet(F.didClickDeleteLocalRepoDir, true)
                }
            } label: {
                Text("Local repository")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .contentShape(Rectangle())
            }
        }
            .navigationTitle("Repository")
            .navigationBarTitleDisplayMode(.inline)
            .scrollDismissesKeyboard(.interactively)
    }

    private var authenticationSection: some View {
        Section("Authentication") {
            HStack(spacing: 12) {
                Text("Username")
                    .layoutPriority(1)
                TextField(
                    "Enter username",
                    text: Binding(
                        get: { vm.username },
                        set: { hfbSet(F.inputUsername, $0) }
                    )
                )
                    .cuiTFScaleToFit(vm.username)
                    .cuiTextInputAutocapitalization(false)
                    .autocorrectionDisabled()
            }
            HStack(spacing: 12) {
                Text("Password")
                    .layoutPriority(1)
                SecureField(
                    "Password or token",
                    text: Binding(
                        get: { vm.password },
                        set: { hfbSet(F.inputPassword, $0) }
                    )
                )
            }
        }
            .textCase(nil)
    }

    private var connectionSection: some View {
        Section {
            HStack(spacing: 12) {
                Text("Location")
                    .layoutPriority(1)
                TextField(
                    "URL or local path",
                    text: Binding(
                        get: { vm.repository },
                        set: { hfbSet(F.inputRepository, $0) }
                    )
                )
                    .cuiTFScaleToFit(vm.repository)
                    .cuiTextInputAutocapitalization(false)
                    .autocorrectionDisabled()
            }
            CUIToggle(
                "Skip certificate validation",
                isOn: Binding(
                    get: { vm.skipCertValidation },
                    set: { hfbSet(F.inputSkipCertValidation, $0) }
                )
            )
        }
    }
}
