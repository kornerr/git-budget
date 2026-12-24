#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct HSRepositoryView: View {
    @CUIObservedObject var vm: HSVM

    init(_ vm: HSVM) {
        self.vm = vm
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            connectionSection
            authenticationSection
            Menu("Local repository") {
                Button("Show in Finder") {
                    hsSet(F.didClickOpenLocalRepoDir, true)
                }
                Button("Delete...") {
                    hsSet(F.didClickDeleteLocalRepoDir, true)
                }
            }
                .fixedSize()
        }
            .frame(maxWidth: 640)
            .padding(40)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
    }

    private var authenticationSection: some View {
        BUISettingsSection("Authentication") {
            BUISettingsRow("Username") {
                TextField(
                    "Enter username",
                    text: Binding(
                        get: { vm.username },
                        set: { hsSet(F.inputUsername, $0) }
                    )
                )
                    .cuiTFScaleToFit(vm.username)
                    .cuiTextInputAutocapitalization(false)
            }
            Divider()
            BUISettingsRow("Password") {
                SecureField(
                    "Password or token",
                    text: Binding(
                        get: { vm.password },
                        set: { hsSet(F.inputPassword, $0) }
                    )
                )
            }
        }
    }

    private var connectionSection: some View {
        BUISettingsSection {
            BUISettingsRow("Location") {
                TextField(
                    "URL or local path",
                    text: Binding(
                        get: { vm.repository },
                        set: { hsSet(F.inputRepository, $0) }
                    )
                )
                    .cuiTFScaleToFit(vm.repository)
            }
            Divider()
            CUIToggle(
                "Skip certificate validation",
                isOn: Binding(
                    get: { vm.skipCertValidation },
                    set: { hsSet(F.inputSkipCertValidation, $0) }
                )
            )
                .frame(minHeight: 36)
                .padding(.vertical, 4)
        }
    }
}
