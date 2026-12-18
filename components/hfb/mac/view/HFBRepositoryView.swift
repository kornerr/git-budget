#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct HFBRepositoryView: View {
    @CUIObservedObject var vm: HFBVM

    init(_ vm: HFBVM) {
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
                    hfbSet(F.didClickOpenLocalRepoDir, true)
                }
            #endif
            Spacer()
            Button("Save") {
                hfbSet(F.didClickSave, true)
            }
                .buttonStyle(.borderedProminent)
        }
    }

    private var authenticationSection: some View {
        HFBSettingsSection("Authentication") {
            HFBSettingsRow("Username") {
                TextField(
                    "Enter username",
                    text: Binding(
                        get: { vm.username },
                        set: { hfbSet(F.inputUsername, $0) }
                    )
                )
                    .cuiTextInputAutocapitalization(false)
            }
            Divider()
            HFBSettingsRow("Password") {
                SecureField(
                    "Enter password or token",
                    text: Binding(
                        get: { vm.password },
                        set: { hfbSet(F.inputPassword, $0) }
                    )
                )
            }
        }
    }

    private var connectionSection: some View {
        HFBSettingsSection("Connection") {
            HFBSettingsRow("URL or local path") {
                TextField(
                    "Enter URL or local path",
                    text: Binding(
                        get: { vm.repository },
                        set: { hfbSet(F.inputRepository, $0) }
                    )
                )
            }
            Divider()
            CUIToggle(
                "Do not validate server certificate",
                isOn: Binding(
                    get: { vm.skipCertValidation },
                    set: { hfbSet(F.inputSkipCertValidation, $0) }
                )
            )
                .frame(minHeight: 36)
                .padding(.vertical, 4)
        }
    }
}
