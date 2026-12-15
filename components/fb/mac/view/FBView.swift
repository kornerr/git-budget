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
            HFBSettingsRow("Day") {
                TextField("dd.MM", text: Binding(
                    get: { vm.reportedDayMonth },
                    set: { fbSet(F.inputReportedDayMonth, $0) }
                ))
                    .font(.body.bold())
                    .cuiAccessibilityLabel("Day")
            }
            Divider()
            HFBSettingsRow("Spent on the reported day") {
                TextField("0", text: Binding(
                    get: { vm.spent },
                    set: { fbSet(F.inputSpent, $0) }
                ))
                    .font(.body.bold())
                    .cuiAccessibilityLabel("Spent on the reported day")
            }
            Divider()
            HFBSettingsRow("Spent before on this week") {
                TextField("0", text: Binding(
                    get: { vm.spentBefore },
                    set: { fbSet(F.inputSpentBefore, $0) }
                ))
                    .font(.body.bold())
                    .cuiAccessibilityLabel("Spent before on this week")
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
                    get: { vm.weekBudget },
                    set: { fbSet(F.inputWeekBudget, $0) }
                ))
                    .font(.body.bold())
                    .cuiAccessibilityLabel("Week budget")
            }
        }
    }
}
