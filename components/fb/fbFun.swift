func fbLineDate(_ reportedDate: String) -> String {
    return reportedDate + "\n"
}

func fbLineWorkday(_ spent: Float) -> String {
    return FB_LINE_WORKDAY_T
        .replacingOccurrences(of: "%SPENT%", with: "\(spent)")
        + "\n"
}

func fbSummary(
    _ lineDate: String,
    _ lineWorkday: String
) -> String {
    return lineDate +
        "\n" +
        lineWorkday +
        " todo "
}

func fbWeekBudgetInput(
    _ inputWeekBudget: String,
    _ weekBudget: Float
) -> String {
    if inputWeekBudget.isEmpty && weekBudget != 0 {
        return String(weekBudget)
    }
    return inputWeekBudget
}
