#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct HGPRepositoryView: View {
    @CUIObservedObject var vm: HGPVM

    init(_ vm: HGPVM) {
        self.vm = vm
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            connectionSection
            authenticationSection
            actions
        }
            .frame(maxWidth: 640)
            .padding(40)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
    }

    private var actions: some View {
        HStack {
            #if os(macOS)
                Button("Open local dir") {
                    hgpSet(F.didClickOpenLocalRepoDir, true)
                }
            #endif
            Spacer()
            Button("Save") {
                hgpSet(F.didClickSave, true)
            }
                .buttonStyle(.borderedProminent)
        }
    }

    private var authenticationSection: some View {
        HGPSettingsSection("Authentication") {
            HGPSettingsRow("Username") {
                TextField(
                    "Enter username",
                    text: Binding(
                        get: { vm.username },
                        set: { hgpSet(F.inputUsername, $0) }
                    )
                )
                    .cuiTFScaleToFit(vm.username)
                    .cuiTextInputAutocapitalization(false)
            }
            Divider()
            HGPSettingsRow("Password") {
                SecureField(
                    "Enter password or token",
                    text: Binding(
                        get: { vm.password },
                        set: { hgpSet(F.inputPassword, $0) }
                    )
                )
            }
        }
    }

    private var connectionSection: some View {
        HGPSettingsSection("Connection") {
            HGPSettingsRow("URL or local path") {
                TextField(
                    "Enter URL or local path",
                    text: Binding(
                        get: { vm.repository },
                        set: { hgpSet(F.inputRepository, $0) }
                    )
                )
                    .cuiTFScaleToFit(vm.repository)
            }
            Divider()
            CUIToggle(
                "Do not validate server certificate",
                isOn: Binding(
                    get: { vm.skipCertValidation },
                    set: { hgpSet(F.inputSkipCertValidation, $0) }
                )
            )
                .frame(minHeight: 36)
                .padding(.vertical, 4)
        }
    }
}
