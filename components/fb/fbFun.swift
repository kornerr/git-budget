func fbLineDayMonth(_ reportedDayMonth: String) -> String {
    return reportedDayMonth + "\n"
}

func fbLineWorkday(
    _ spent: Float,
    _ weekday: Int
) -> String {
    var template = FB_LINE_WORKDAY_T
    if weekday >= 6 {
        template = FB_LINE_WORKDAY_OVER_T
    }

    return template
        .replacingOccurrences(of: "%SPENT%", with: "\(spent)")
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
