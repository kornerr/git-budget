import Foundation

/// Print to stderr
func otherPrintStderr(_ txt: String) {
    if let dat = "\(txt)\n".data(using: .utf8) {
        FileHandle.standardError.write(dat)
    }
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
