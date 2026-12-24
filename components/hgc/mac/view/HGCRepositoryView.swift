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
        VStack(alignment: .leading, spacing: 24) {
            connectionSection
            authenticationSection
            Button("Save") {
                hgcSet(F.didClickSave, true)
            }
                .buttonStyle(.borderedProminent)
                .frame(maxWidth: .infinity, alignment: .trailing)
        }
            .toolbar(primaryAction: {
                BUISyncButton(
                    title: "Sync",
                    icon: "SyncIcon",
                    hint: "Sync"
                ) {
                    hgcSet(F.didClickSync, true)
                }
            })
            .frame(maxWidth: 640)
            .padding(40)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
    }

    private var authenticationSection: some View {
        HGCSettingsSection("Authentication") {
            HGCSettingsRow("Username") {
                TextField(
                    "Enter username",
                    text: Binding(
                        get: { vm.username },
                        set: { hgcSet(F.inputUsername, $0) }
                    )
                )
                    .cuiMinimumScaleFactor(0.5)
                    .cuiTextInputAutocapitalization(false)
            }
            Divider()
            HGCSettingsRow("Password") {
                SecureField(
                    "Enter password or token",
                    text: Binding(
                        get: { vm.password },
                        set: { hgcSet(F.inputPassword, $0) }
                    )
                )
            }
        }
    }

    private var connectionSection: some View {
        HGCSettingsSection("Connection") {
            HGCSettingsRow("URL or local path") {
                TextField(
                    "Enter URL or local path",
                    text: Binding(
                        get: { vm.repository },
                        set: { hgcSet(F.inputRepository, $0) }
                    )
                )
                    .cuiMinimumScaleFactor(0.5)
            }
            Divider()
            CUIToggle(
                "Do not validate server certificate",
                isOn: Binding(
                    get: { vm.skipCertValidation },
                    set: { hgcSet(F.inputSkipCertValidation, $0) }
                )
            )
                .frame(minHeight: 36)
                .padding(.vertical, 4)
        }
    }
}
