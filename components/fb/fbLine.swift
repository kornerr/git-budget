func fbLineDayMonth(_ i: SummaryIn) -> String {
    return i.reportedDayMonth + "\n"
}

func fbLineWorkday(_ i: SummaryIn) -> String {
    var template = FB_LINE_WORKDAY_T
    if i.reportedWeekday >= 6 {
        template = FB_LINE_WORKDAY_OVER_T
    }

    // Spent
    let strSpent = fbString(i.spent)

    // Left (restrict to 5 working days only)
    let spentBefore = fbSpentBefore(i.spents, FB_DAY_FRI)
    let left = fbLeft(i.reportedWeekday, i.spent, spentBefore, i.weeklyBudget)
    let strLeft = fbString(left)
    
    // Percent
    let percent = fbLeftPercent(left, i.reportedWeekday, i.weeklyBudget)
    let strPercent = fbString(percent, 0)

    return template
        .replacingOccurrences(of: "%LEFT%", with: strLeft)
        .replacingOccurrences(of: "%PERCENT%", with: strPercent)
        .replacingOccurrences(of: "%SPENT%", with: strSpent)
        + "\n"
}

func fbLineWeekend(_ i: SummaryIn) -> String {
    if i.reportedWeekday < FB_DAY_SAT {
        return ""
    }

    let strSpent = fbString(i.spent)
    let spentBefore = fbSpentBefore(i.spents)
    let left = fbLeft(i.reportedWeekday, i.spent, spentBefore, i.weeklyBudget)
    let strLeft = fbString(left)
    let percent = fbLeftPercent(left, i.reportedWeekday, i.weeklyBudget)
    let strPercent = fbString(percent, 0)

    return FB_LINE_WEEKEND_T
        .replacingOccurrences(of: "%LEFT%", with: strLeft)
        .replacingOccurrences(of: "%PERCENT%", with: strPercent)
        .replacingOccurrences(of: "%SPENT%", with: strSpent)
        + "\n"
}
