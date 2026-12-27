import Foundation

func fbDayMonth(_ timestamp: Int) -> String {
    let date = Date(timeIntervalSince1970: TimeInterval(timestamp))
    let parts = Calendar.current.dateComponents([.day, .month], from: date)
    return String(format: "%02d.%02d", parts.day!, parts.month!)
}

func fbDayMonthToTimestamp(_ dayMonth: String) -> Int {
    let parts = dayMonth.split(separator: ".", omittingEmptySubsequences: false)
    guard
        parts.count == 2,
        parts[0].count == 2,
        parts[1].count == 2,
        let day = Int(parts[0]),
        let month = Int(parts[1])
    else {
        return -1
    }

    let cal = Calendar.current
    let today = cal.dateComponents([.year, .month, .day], from: Date())
    var year = today.year!
    if (month, day) > (today.month!, today.day!) {
        year -= 1
    }
    let components = DateComponents(year: year, month: month, day: day)
    guard
        components.isValidDate(in: cal),
        let date = cal.date(from: components)
    else {
        return -1
    }
    return Int(date.timeIntervalSince1970)
}

func fbDaySpent(
    _ spents: [String: FBSpent],
    _ timestamp: Int
) -> Float {
    if timestamp == -1 {
        return -1
    }
    return spents[fbYearMonthDay(timestamp)]?.spent ?? -1
}

func fbSpentsPath(_ fileName: String) -> String {
    let urls = FileManager.default.urls(
        for: .applicationSupportDirectory,
        in: .userDomainMask
    )
    let url = urls.first?
        .appendingPathComponent(GIT_APP_DIR, isDirectory: true)
        .appendingPathComponent(GIT_REPO, isDirectory: true)
        .appendingPathComponent(fileName)
    return url?.path ?? ""
}

/// Monday is 1 and Sunday is 7
func fbWeekday(_ timestamp: Int) -> Int {
    let date = Date(timeIntervalSince1970: TimeInterval(timestamp))
    let weekday = Calendar.current.component(.weekday, from: date)
    return (weekday + 5) % 7 + 1
}

func fbWeekSpents(
    _ spents: [String: FBSpent],
    _ reportedTimestamp: Int,
    _ reportedWeekday: Int
) -> [FBSpent] {
    let cal = Calendar.current
    let date = Date(timeIntervalSince1970: TimeInterval(reportedTimestamp))
    var items = [FBSpent]()
    // Exclude reported date (denoted by 0)
    for dayOffset in (1..<reportedWeekday).reversed() {
        let currentDate = cal.date(byAdding: .day, value: -dayOffset, to: date)!
        let timestamp = Int(currentDate.timeIntervalSince1970)
        if let item = spents[fbYearMonthDay(timestamp)] {
            items.append(item)
        }
    }
    return items
}

func fbYearMonthDay(_ timestamp: Int) -> String {
    let date = Date(timeIntervalSince1970: TimeInterval(timestamp))
    let parts = Calendar.current.dateComponents([.year, .month, .day], from: date)
    return String(format: "%04d-%02d-%02d", parts.year!, parts.month!, parts.day!)
}

func fbYesterday() -> Int {
    let cal = Calendar.current
    let yesterday = cal.date(byAdding: .day, value: -1, to: Date())!
    return Int(cal.startOfDay(for: yesterday).timeIntervalSince1970)
}
