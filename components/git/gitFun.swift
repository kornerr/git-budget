import Foundation

func gitLogEntry() -> String {
    let formatter = DateFormatter()
    formatter.locale = Locale(identifier: "en_US_POSIX")
    formatter.timeZone = .current
    formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
    let timestamp = formatter.string(from: Date())
    let uuid = UUID().uuidString.lowercased()
    return "\(timestamp) uuid-\(uuid)\n"
}
