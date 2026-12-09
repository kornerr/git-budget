#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct HGPPushView: View {
    @CUIObservedObject var vm: HGPVM

    init(_ vm: HGPVM) {
        self.vm = vm
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text("Hello, git push!")
                .font(.largeTitle)
            fileSection
        }
            .frame(maxWidth: 640)
            .padding(40)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
    }

    private var fileSection: some View {
        HGPSettingsSection("File") {
            HGPSettingsRow("File name") {
                TextField(
                    "Enter file name",
                    text: Binding(
                        get: { vm.fileName },
                        set: { hgpSet(F.inputFileName, $0) }
                    )
                )
            }
            Divider()
            VStack(alignment: .leading, spacing: 8) {
                Text("Contents")
                TextEditor(
                    text: Binding(
                        get: { vm.fileContents },
                        set: { hgpSet(F.inputFileContents, $0) }
                    )
                )
                    .frame(height: 160)
                    .cuiAccessibilityLabel("File contents")
            }
                .padding(.vertical, 8)
        }
    }
}
