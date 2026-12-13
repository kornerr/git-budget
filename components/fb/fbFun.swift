func fbLineDate(_ reportedDate: String) -> String {
    return reportedDate + "\n"
}

func fbLineWorkday(_ spent: Float) -> String {
    return FB_LINE_WORKDAY_T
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
    _ lineDate: String,
    _ lineWorkday: String
) -> String {
    return lineDate +
        "\n" +
        lineWorkday +
        " todo "
}
