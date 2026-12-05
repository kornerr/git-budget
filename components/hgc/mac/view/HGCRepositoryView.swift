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
                CUIIconButton("Sync", icon: "SyncIcon") {
                    hgcSet(F.didClickSync, true)
                }
            })
            .frame(maxWidth: 420)
            .padding(40)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }

    private var authenticationSection: some View {
        settingsSection("Authentication") {
            textRow("Username") {
                TextField(
                    "Enter username",
                    text: Binding(
                        get: { vm.username },
                        set: { hgcSet(F.inputUsername, $0) }
                    )
                )
            }
            Divider()
            textRow("Password") {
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
        settingsSection("Connection") {
            textRow("URL or local path") {
                TextField(
                    "Enter URL or local path",
                    text: Binding(
                        get: { vm.repository },
                        set: { hgcSet(F.inputRepository, $0) }
                    )
                )
            }
            Divider()
            CUISettingsToggle(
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

    private func settingsSection<Content: View>(
        _ title: String,
        @ViewBuilder _ content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
                .padding(.leading, 12)
            VStack(spacing: 0) {
                content()
            }
                .padding(.horizontal, 12)
                .background(Color.gray.opacity(0.085))
                .cornerRadius(12)
        }
    }

    private func textRow<Field: View>(
        _ title: String,
        @ViewBuilder _ field: () -> Field
    ) -> some View {
        HStack(spacing: 12) {
            Text(title)
                .layoutPriority(1)
            field()
                .settingsTextFieldStyle()
        }
            .frame(minHeight: 36)
            .padding(.vertical, 4)
    }
}
