func fbLeft(
    _ reportedWeekday: Int,
    _ sumBefore: String,
    _ weekBudget: String
) -> Float {
    let halfBudget = fbNumber(weekBudget) / 2.0
    // When Monday or Saturday are reported they start with half-budget
    if
        reportedWeekday == FB_DAY_MON ||
        reportedWeekday == FB_DAY_SAT
    {
        return halfBudget
    }

    // For other days use the before sum
    return fbNumber(sumBefore)
}

func fbLineDayMonth(_ reportedDayMonth: String) -> String {
    return reportedDayMonth + "\n"
}

func fbLineWorkday(
    _ left: Float,
    _ spent: Float,
    _ weekday: Int
) -> String {
    var template = FB_LINE_WORKDAY_T
    if weekday >= 6 {
        template = FB_LINE_WORKDAY_OVER_T
    }

    return template
        .replacingOccurrences(of: "%SPENT%", with: "\(spent)")
        .replacingOccurrences(of: "%LEFT%", with: "\(left)")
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

func fbSummary(
    _ lineDayMonth: String,
    _ lineWorkday: String
) -> String {
    return lineDayMonth +
        "\n" +
        lineWorkday +
        " todo "
}
