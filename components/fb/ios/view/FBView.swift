import SwiftUI

struct FBView: View {
    @CUIObservedObject var vm: FBVM

    init(_ vm: FBVM) {
        self.vm = vm
    }

    var body: some View {
        Form {
            reportedSection
            summarySection
            weekBudgetSection
        }
            .navigationTitle("Fixed budget")
            .navigationBarTitleDisplayMode(.inline)
            .scrollDismissesKeyboard(.interactively)
    }

    private var reportedSection: some View {
        Section {
            HStack(spacing: 12) {
                Text("Day")
                    .layoutPriority(1)
                TextField(
                    "dd.MM",
                    text: Binding(
                        get: { vm.reportedDayMonth },
                        set: { fbSet(F.inputReportedDayMonth, $0) }
                    )
                )
                    .font(.body.bold())
                    .cuiAccessibilityLabel("Day")
                    .cuiTFBorderlessRightAligned()
            }
            HStack(spacing: 12) {
                Text("Spent")
                    .layoutPriority(1)
                TextField(
                    "0",
                    text: Binding(
                        get: { vm.spent },
                        set: { fbSet(F.inputSpent, $0) }
                    )
                )
                    .font(.body.bold())
                    .cuiAccessibilityLabel("Spent")
                    .cuiTFBorderlessRightAligned()
            }
        }
    }

    private var summarySection: some View {
        Section("Summary") {
            Text(vm.summary)
                .cuiTextSelection(true)
                .frame(maxWidth: .infinity, minHeight: 48, alignment: .leading)
                .padding(.vertical, 12)
        }
            .textCase(nil)
    }

    private var weekBudgetSection: some View {
        Section("Weekly budget") {
            HStack(spacing: 12) {
                Text("Weekly budget")
                    .layoutPriority(1)
                TextField(
                    "0",
                    text: Binding(
                        get: { vm.weekBudget },
                        set: { fbSet(F.inputWeekBudget, $0) }
                    )
                )
                    .font(.body.bold())
                    .cuiAccessibilityLabel("Weekly budget")
                    .cuiTFBorderlessRightAligned()
            }
        }
            .textCase(nil)
    }
}
