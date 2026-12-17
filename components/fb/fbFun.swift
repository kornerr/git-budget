func fbSpentsMap(_ loadedSpents: [FBSpent]) -> [String: FBSpent] {
    var spents = [String: FBSpent]()
    for spent in loadedSpents {
        spents[spent.dt] = spent
    }
    return spents
}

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

func fbParseSpents(_ contents: String) -> [FBSpent] {
    var spents = [FBSpent]()
    var spent = FBSpent()
    for line in contents.components(separatedBy: .newlines) {
        if line.hasPrefix(FB_PREFIX_DATE) {
            spent = FBSpent()
            let strval = line.dropFirst(FB_PREFIX_DATE.count)
            spent.dt = String(strval)
        } else if line.hasPrefix(FB_PREFIX_SPENT) {
            let strval = line.dropFirst(FB_PREFIX_SPENT.count)
            spent.spent = Float(strval) ?? 0
            spents.append(spent)
        }
    }
    return spents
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
    _ lineWeekend: String,
    _ lineWorkday: String
) -> String {
    var o = lineDayMonth
    o += "\n"
    o += lineWorkday
    if !lineWeekend.isEmpty {
        o += lineWeekend
    }

    return o
}
