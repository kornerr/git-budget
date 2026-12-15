func fbLeft(
    _ reportedWeekday: Int,
    _ spent: Float,
    _ spentBefore: Float,
    _ weeklyBudget: Float
) -> Float {
    var targetBudget = weeklyBudget / 2.0
    // Count full budget starting Saturday
    if reportedWeekday >= 6 {
        targetBudget = weeklyBudget
    }

    return targetBudget - spentBefore - spent
}

func fbLeftPercent(
    _ left: Float,
    _ reportedWeekday: Int,
    _ weeklyBudget: Float
) -> Float {
    var targetBudget = weeklyBudget / 2.0
    // Count full budget starting Saturday
    if reportedWeekday >= 6 {
        targetBudget = weeklyBudget
    }

    return left / targetBudget * 100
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
