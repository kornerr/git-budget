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
                    set: { fbSet(F.inputWorkWeekBudget, $0) }
                ))
            }
            Divider()
            HFBSettingsRow("Week end (Sat, Sun)") {
                CUIFloatField("Week end budget", value: Binding(
                    get: { vm.weekEndBudget },
                    set: { fbSet(F.inputWeekEndBudget, $0) }
                ))
            }
        }
    }

    private var yesterdaySection: some View {
        HFBSettingsSection("Yesterday") {
            HFBSettingsRow("Date") {
                TextField("YYYY-MM-DD", text: Binding(
                    get: { vm.yesterdayDate },
                    set: { fbSet(F.inputYesterdayDate, $0) }
                ))
                    .cuiAccessibilityLabel("Date")
            }
            Divider()
            HFBSettingsRow("Left before yesterday") {
                CUIFloatField("Left before yesterday", value: Binding(
                    get: { vm.leftBeforeYesterday },
                    set: { fbSet(F.inputLeftBeforeYesterday, $0) }
                ))
            }
            Divider()
            HFBSettingsRow("Spent yesterday") {
                CUIFloatField("Spent yesterday", value: Binding(
                    get: { vm.spentYesterday },
                    set: { fbSet(F.inputSpentYesterday, $0) }
                ))
            }
            Divider()
            Text(vm.yesterdayDetails.isEmpty ? "No details available" : vm.yesterdayDetails)
                .frame(maxWidth: .infinity, minHeight: 48, alignment: .leading)
        }
    }
}
