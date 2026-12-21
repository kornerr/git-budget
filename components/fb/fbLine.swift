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

    // Left (limit to 5 working days only, each day must be present for 5 to succeed)
    let spentBefore = fbSpentBefore(i.spents, 5)
    /**/print("ИГР >>>> spentB: '\(spentBefore)'")
    let left = fbLeft(i.spent, spentBefore, i.weeklyBudget)
    /**/print("ИГР >>>> left: '\(left)'")
    let strLeft = fbString(left)
    
    // Percent
    let percent = fbLeftPercent(left, i.weeklyBudget)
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
    let left = fbLeft(i.spent, spentBefore, i.weeklyBudget)
    let strLeft = fbString(left)
    let percent = fbLeftPercent(left, i.weeklyBudget)
    let strPercent = fbString(percent, 0)

    return FB_LINE_WEEKEND_T
        .replacingOccurrences(of: "%LEFT%", with: strLeft)
        .replacingOccurrences(of: "%PERCENT%", with: strPercent)
        .replacingOccurrences(of: "%SPENT%", with: strSpent)
        + "\n"
}
