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

    // Left
    let halfBudget = i.weeklyBudget / 2.0
    var left = halfBudget - i.spentBefore - i.spent
    if i.reportedWeekday >= 6 {
        left = i.weeklyBudget - i.spentBefore - i.spent
    }
    let strLeft = fbString(left)

    return template
        .replacingOccurrences(of: "%LEFT%", with: strLeft)
        .replacingOccurrences(of: "%PERCENT%", with: "t-2")
        .replacingOccurrences(of: "%SPENT%", with: strSpent)
        + "\n"
}
