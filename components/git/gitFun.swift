import Foundation

func gitLogEntry() -> String {
    let fmt = DateFormatter()
    fmt.locale = Locale(identifier: "en_US_POSIX")
    fmt.timeZone = .current
    fmt.dateFormat = "yyyy-MM-dd HH:mm:ss"
    let timestamp = fmt.string(from: Date())
    let uuid = UUID().uuidString.lowercased()
    return "\(timestamp) uuid-\(uuid)\n"
}
