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

func fbLeftPercent(
    _ left: Float,
    _ weekBudget: Float
) -> Float {
    let halfBudget = weekBudget / 2
    if halfBudget == 0 {
        return 0
    }
    return left / halfBudget * 100
}

func fbLineDayMonth(_ reportedDayMonth: String) -> String {
    return reportedDayMonth + "\n"
}

func fbLineWorkday(
    _ left: String,
    _ percent: String,
    _ spent: String,
    _ weekday: Int
) -> String {
    var template = FB_LINE_WORKDAY_T
    if weekday >= 6 {
        template = FB_LINE_WORKDAY_OVER_T
    }

    return template
        .replacingOccurrences(of: "%LEFT%", with: left)
        .replacingOccurrences(of: "%PERCENT%", with: percent)
        .replacingOccurrences(of: "%SPENT%", with: spent)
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

func fbSpentBefore(
    _ sumBefore: Float,
    _ halfBudget: Float
) -> Float {
    return halfBudget - sumBefore
}

func fbString(
    _ value: Float,
    _ decimalCount: Int = 2
) -> String {
    let fmt = "%.\(decimalCount)f"
    return String(format: fmt, value)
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
