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
        BUISettingsSection("Reported") {
            BUISettingsRow("Day") {
                TextField("dd.MM", text: Binding(
                    get: { vm.reportedDayMonth },
                    set: { fbSet(F.inputReportedDayMonth, $0) }
                ))
                    .font(.body.bold())
                    .cuiAccessibilityLabel("Day")
            }
            Divider()
            BUISettingsRow("Spent") {
                TextField("0", text: Binding(
                    get: { vm.spent },
                    set: { fbSet(F.inputSpent, $0) }
                ))
                    .font(.body.bold())
                    .cuiAccessibilityLabel("Spent")
            }
        }
    }

    private var summarySection: some View {
        BUISettingsSection("Summary") {
            Text(vm.summary)
                .cuiTextSelection(true)
                .frame(maxWidth: .infinity, minHeight: 48, alignment: .leading)
                .padding(.vertical, 12)
        }
    }

    private var weekBudgetSection: some View {
        BUISettingsSection("Weekly budget") {
            BUISettingsRow("Weekly budget") {
                TextField("0", text: Binding(
                    get: { vm.weekBudget },
                    set: { fbSet(F.inputWeekBudget, $0) }
                ))
                    .font(.body.bold())
                    .cuiAccessibilityLabel("Weekly budget")
            }
        }
    }
}
