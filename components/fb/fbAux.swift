@_exported import Foundation

func fbDayMonth(_ date: Date) -> String {
    let parts = Calendar.current.dateComponents([.day, .month], from: date)
    return String(format: "%02d.%02d", parts.day!, parts.month!)
}

func fbDayMonthToDate(_ dayMonth: String) -> Date? {
    let parts = dayMonth.split(separator: ".", omittingEmptySubsequences: false)
    guard
        parts.count == 2,
        parts[0].count == 2,
        parts[1].count == 2,
        let day = Int(parts[0]),
        let month = Int(parts[1])
    else {
        return nil
    }

    let cal = Calendar.current
    let today = cal.dateComponents([.year, .month, .day], from: Date())
    var year = today.year!
    if (month, day) > (today.month!, today.day!) {
        year -= 1
    }
    let date = DateComponents(year: year, month: month, day: day)
    return date.isValidDate(in: cal) ? cal.date(from: date) : nil
}

/// Monday is 1 and Sunday is 7
func fbWeekday(_ date: Date) -> Int {
    let weekday = Calendar.current.component(.weekday, from: date)
    return (weekday + 5) % 7 + 1
}

func fbYesterday() -> Date {
    return Calendar.current.date(byAdding: .day, value: -1, to: Date())!
}
