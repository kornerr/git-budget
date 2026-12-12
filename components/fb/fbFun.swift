func fbLineDate(_ reportedDate: String) -> String {
    return reportedDate + "\n"
}

func fbLineWorkday(_ spent: Float) -> String {
    return "Будни: \(spent)\n"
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
