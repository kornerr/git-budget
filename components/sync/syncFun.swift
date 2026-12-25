func syncPad(
    _ text: String,
    _ width: Int
) -> String {
    let spaces = max(0, width - text.count)
    return String(repeating: " ", count: spaces) + text
}
