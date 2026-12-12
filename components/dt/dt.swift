import Foundation

func dtDayMonthString(_ date: Date) -> String {
    let parts = Calendar.current.dateComponents([.day, .month], from: date)
    return String(format: "%02d.%02d", parts.day!, parts.month!)
}

/// Monday is 1 and Sunday is 7.
func dtWeekday(_ date: Date) -> Int {
    let weekday = Calendar.current.component(.weekday, from: date)
    return (weekday + 5) % 7 + 1
}

func dtYesterday() -> Date {
    return Calendar.current.date(byAdding: .day, value: -1, to: Date())!
}
