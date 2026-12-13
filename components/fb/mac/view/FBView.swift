#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct FBView: View {
    @CUIObservedObject var vm: FBVM

    init(_ vm: FBVM) {
        self.vm = vm
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                reportedSection
                summarySection
                weekBudgetSection
            }
                .frame(maxWidth: 640)
                .padding(40)
                .frame(maxWidth: .infinity)
        }
    }

    private var reportedSection: some View {
        HFBSettingsSection("Reported") {
            HFBSettingsRow("Date") {
                TextField("dd.MM", text: Binding(
                    get: { vm.reportedDate },
                    set: { fbSet(F.inputReportedDate, $0) }
                ))
                    .font(.body.bold())
                    .cuiAccessibilityLabel("Date")
            }
            Divider()
            HFBSettingsRow("Sum before the reported date") {
                TextField("0", text: Binding(
                    get: { vm.inputSumBefore },
                    set: { fbSet(F.inputSumBefore, $0) }
                ))
                    .font(.body.bold())
                    .cuiAccessibilityLabel("Sum before the reported date")
            }
            Divider()
            HFBSettingsRow("Spent on the reported date") {
                TextField("0", text: Binding(
                    get: { vm.inputSpent },
                    set: { fbSet(F.inputSpent, $0) }
                ))
                    .font(.body.bold())
                    .cuiAccessibilityLabel("Spent on the reported date")
            }
        }
    }

    private var summarySection: some View {
        HFBSettingsSection("Summary") {
            Text(vm.summary)
                .frame(maxWidth: .infinity, minHeight: 48, alignment: .leading)
                .padding(.vertical, 12)
        }
    }

    private var weekBudgetSection: some View {
        HFBSettingsSection("Week budget") {
            HFBSettingsRow("Week budget") {
                TextField("0", text: Binding(
                    get: { vm.inputWeekBudget ?? String(vm.loadedWeekBudget) },
                    set: { fbSet(F.inputWeekBudget, $0) }
                ))
                    .font(.body.bold())
                    .cuiAccessibilityLabel("Week budget")
            }
        }
    }
}
