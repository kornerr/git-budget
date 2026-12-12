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
                CUIFloatField("Sum before the reported date", value: Binding(
                    get: { vm.sumBeforeReportedDate },
                    set: { fbSet(F.inputSumBeforeReportedDate, $0) }
                ))
                    .font(.body.bold())
            }
            Divider()
            HFBSettingsRow("Spent on the reported date") {
                CUIFloatField("Spent on the reported date", value: Binding(
                    get: { vm.spentOnReportedDate },
                    set: { fbSet(F.inputSpentOnReportedDate, $0) }
                ))
                    .font(.body.bold())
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
                CUIFloatField("Week budget", value: Binding(
                    get: { vm.weekBudget },
                    set: { fbSet(F.inputWeekBudget, $0) }
                ))
                    .font(.body.bold())
            }
        }
    }
}
