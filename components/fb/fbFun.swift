func fbLeft(
    _ reportedWeekday: Int,
    _ spent: Float,
    _ sumBefore: String,
    _ weekBudget: Float
) -> Float {
    let halfBudget = weekBudget / 2.0
    // When Monday or Saturday are reported they start with half-budget
    if
        reportedWeekday == FB_DAY_MON ||
        reportedWeekday == FB_DAY_SAT
    {
        return halfBudget
    }

    return fbNumber(sumBefore) - spent
}

func fbLineDayMonth(_ reportedDayMonth: String) -> String {
    return reportedDayMonth + "\n"
}

func fbLineWorkday(
    _ left: String,
    _ spent: String,
    _ percent: String
    _ weekday: Int
) -> String {
    var template = FB_LINE_WORKDAY_T
    if weekday >= 6 {
        template = FB_LINE_WORKDAY_OVER_T
    }

    return template
        .replacingOccurrences(of: "%LEFT%", with: left)
        .replacingOccurrences(of: "%SPENT%", with: spent)
        .replacingOccurrences(of: "%PERCENT%", with: percent)
        + "\n"
}

func fbNumber(_ text: String) -> Float {
    var normalized = ""
    for ch in text {
        if ch.isNumber || ch == "." || ch == "-" {
            normalized.append(ch)
        } else if ch == "," {
            normalized.append(".")
        }
    }
    return Float(normalized) ?? 0
}

func fbString(_ val: Float) -> String {
    return String(format: "%.2f", val)
}

func fbSummary(
    _ lineDayMonth: String,
    _ lineWorkday: String
) -> String {
    return lineDayMonth +
        "\n" +
        lineWorkday +
        " todo "
}
