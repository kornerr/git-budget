import Foundation

/// Print to stderr
func otherPrintStderr(_ txt: String) {
    if let dat = "\(txt)\n".data(using: .utf8) {
        FileHandle.standardError.write(dat)
    }
}

/// Read UTF-8 text and return "ERROR" on failure.
func otherReadFile(_ path: String) -> String {
    let url = URL(fileURLWithPath: path)
    guard
        let data = try? Data(contentsOf: url),
        let contents = String(data: data, encoding: .utf8)
    else {
        return "ERROR"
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
    do {
        let url = URL(fileURLWithPath: path)
        if !FileManager.default.fileExists(atPath: path) {
            try Data().write(to: url, options: .withoutOverwriting)
        }

        let file = try FileHandle(forWritingTo: url)
        defer { try? file.close() }

        let data = Data(content.utf8)
        try file.write(contentsOf: data)
        try file.truncate(atOffset: UInt64(data.count))
        return true
    } catch {
        return false
    }
}
