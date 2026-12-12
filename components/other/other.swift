import Foundation

/// Print to stderr
func otherPrintStderr(_ txt: String) {
    if let dat = "\(txt)\n".data(using: .utf8) {
        FileHandle.standardError.write(dat)
    }
}

/// Read UTF-8 text and return OTHER_ERROR on failure.
func otherReadFile(_ path: String) -> String {
    let url = URL(fileURLWithPath: path)
    guard
        let data = try? Data(contentsOf: url),
        let contents = String(data: data, encoding: .utf8)
    else {
        return OTHER_ERROR
    }
    return contents
}

/// Print each key/value processed by a controller into stderr
func otherSetupConsoleLogging(
    _ ctrl: DialectController,
    _ prefix: String,
    _ redactedFields: Set<String> = []
) {
    ctrl.registerCallback { c -> Void in
        var value = c.fieldAny(c.recentField)
        if redactedFields.contains(c.recentField) {
            value = "<redacted>"
        }
        let line = "ИГР \(prefix) k/v: '\(c.recentField)'/'\(value)'"
        otherPrintStderr(line)
    }
}

/// Write UTF-8 text as the entire file, creating it if needed.
func otherWriteFile(
    _ path: String,
    _ content: String
) -> Bool {
    (try? content.write(toFile: path, atomically: true, encoding: .utf8)) != nil
}

/// Return yesterday's date in dd.MM format
func otherYesterdayDate() -> String {
    let cal = Calendar.current
    let yesterday = cal.date(byAdding: .day, value: -1, to: Date())!
    let parts = cal.dateComponents([.day, .month], from: yesterday)
    return String(format: "%02d.%02d", parts.day!, parts.month!)
}
