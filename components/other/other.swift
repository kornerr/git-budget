import Foundation

/// Print to stderr
func otherPrintStderr(_ txt: String) {
    if let dat = "\(txt)\n".data(using: .utf8) {
        FileHandle.standardError.write(dat)
    }
}

/// Read the bytes of a regular file.
func otherReadFile(_ path: String) throws -> Data {
    try otherRequireRegularFile(path)
    return try Data(contentsOf: URL(fileURLWithPath: path))
}

private func otherRequireRegularFile(_ path: String) throws {
    let attributes = try FileManager.default.attributesOfItem(atPath: path)
    guard attributes[.type] as? FileAttributeType == .typeRegular else {
        throw CocoaError(.fileReadUnknown)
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

/// Append UTF-8 text, creating the file if needed.
func otherWriteFile(
    _ path: String,
    appending content: String
) throws {
    let url = URL(fileURLWithPath: path)
    if !FileManager.default.fileExists(atPath: path) {
        try Data().write(to: url, options: .withoutOverwriting)
    }
    try otherRequireRegularFile(path)

    let file = try FileHandle(forWritingTo: url)
    defer { try? file.close() }

    try file.seekToEnd()
    try file.write(contentsOf: Data(content.utf8))
}
