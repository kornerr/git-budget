func fbLeft(
    _ spent: Float,
    _ spentBefore: Float,
    _ budget: Float
) -> Float {
    return budget - spentBefore - spent
}

func fbLeftPercent(
    _ left: Float,
    _ weeklyBudget: Float
) -> Float {
    let targetBudget = weeklyBudget / 2.0
    return left / targetBudget * 100
}

func fbMergeSpents(
    _ downloaded: [String: FBSpent],
    _ loaded: [String: FBSpent],
    _ spents: [String: FBSpent]
) -> [String: FBSpent] {
    var merged = downloaded
    for (date, item) in spents {
        if loaded[date]?.spent != item.spent {
            merged[date] = item
        }
    }
    return merged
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

func fbSerializeSpents(_ items: [FBSpent]) -> String {
    var contents = ""
    for item in items {
        let amount = String(format: "%.2f", item.spent)
        contents += FB_LINE_DATE_T.replacingOccurrences(of: "%DATE%", with: item.dt) + "\n"
        contents += FB_LINE_SPENT_T.replacingOccurrences(of: "%SPENT%", with: amount) + "\n"
    }
    return contents
}

func fbSpentBefore(
    _ items: [FBSpent],
    _ maxCount: Int = Int.max
) -> Float {
    var total: Float = 0
    for item in items.prefix(maxCount) {
        total += item.spent
    }
    return total
}

func fbSpentsArray(_ spents: [String: FBSpent]) -> [FBSpent] {
    return spents.values.sorted { $0.dt < $1.dt }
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
