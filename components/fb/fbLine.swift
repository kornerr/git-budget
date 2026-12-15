func fbLineDayMonth(_ i: SummaryIn) -> String {
    return i.reportedDayMonth + "\n"
}

func fbLineWorkday(_ i: SummaryIn) -> String {
    var template = FB_LINE_WORKDAY_T
    if i.reportedWeekday >= 6 {
        template = FB_LINE_WORKDAY_OVER_T
    }

    let spent = fbString(i.spent)

    return template
        .replacingOccurrences(of: "%LEFT%", with: "t-1")
        .replacingOccurrences(of: "%PERCENT%", with: "t-2")
        .replacingOccurrences(of: "%SPENT%", with: spent)
        + "\n"
}
