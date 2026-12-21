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
    var items = [FBSpent]()
    var item = FBSpent()
    for line in contents.components(separatedBy: .newlines) {
        if line.hasPrefix(FB_PREFIX_DATE) {
            item = FBSpent()
            let strval = line.dropFirst(FB_PREFIX_DATE.count)
            item.dt = String(strval)
        } else if line.hasPrefix(FB_PREFIX_SPENT) {
            let strval = line.dropFirst(FB_PREFIX_SPENT.count)
            item.spent = Float(strval) ?? 0
            items.append(item)
        }
    }
    return items
}

func fbSpentBefore(
    _ items: [FBSpent],
    _ throughWeekday: Int = FB_DAY_SUN
) -> Float {
    var total: Float = 0
    for item in items {
        if item.weekday > throughWeekday {
            break
        }
        total += item.spent
    }
    return total
}

func fbSpentsMap(_ items: [FBSpent]) -> [String: FBSpent] {
    var spents = [String: FBSpent]()
    for item in items {
        spents[item.dt] = item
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
