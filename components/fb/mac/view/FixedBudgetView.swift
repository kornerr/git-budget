#if os(Linux) || os(Windows)
    import SwiftCrossUI
#else
    import SwiftUI
#endif

struct FixedBudgetView: View {
    @CUIObservedObject var vm: FixedBudgetVM

    init(_ vm: FixedBudgetVM) {
        self.vm = vm
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                yesterdaySection
                weekBudgetSection
            }
                .frame(maxWidth: 640)
                .padding(40)
                .frame(maxWidth: .infinity)
        }
    }

    private var weekBudgetSection: some View {
        HFBSettingsSection("Week budget") {
            HFBSettingsRow("Work week (Mon–Fri)") {
                CUIFloatField("Work week budget", value: Binding(
                    get: { vm.workWeekBudget },
                    set: { fixedbudgetSet(F.inputWorkWeekBudget, $0) }
                ))
            }
            Divider()
            HFBSettingsRow("Week end (Sat, Sun)") {
                CUIFloatField("Week end budget", value: Binding(
                    get: { vm.weekEndBudget },
                    set: { fixedbudgetSet(F.inputWeekEndBudget, $0) }
                ))
            }
        }
    }

    private var yesterdaySection: some View {
        HFBSettingsSection("Yesterday") {
            HFBSettingsRow("Left before yesterday") {
                CUIFloatField("Left before yesterday", value: Binding(
                    get: { vm.leftBeforeYesterday },
                    set: { fixedbudgetSet(F.inputLeftBeforeYesterday, $0) }
                ))
            }
            Divider()
            HFBSettingsRow("Spent yesterday") {
                CUIFloatField("Spent yesterday", value: Binding(
                    get: { vm.spentYesterday },
                    set: { fixedbudgetSet(F.inputSpentYesterday, $0) }
                ))
            }
            Divider()
            Text(vm.yesterdayDetails.isEmpty ? "No details available" : vm.yesterdayDetails)
                .frame(maxWidth: .infinity, minHeight: 48, alignment: .leading)
        }
    }
}
