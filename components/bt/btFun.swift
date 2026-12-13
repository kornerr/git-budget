func btNumber(_ text: String) -> Float {
    var normalized = ""
    for ch in text {
        if ch.isNumber || ch == "." || ch == "-" {
            normalized.append(ch)
        } else if ch == "," {
            normalized.append(".")
        }
    }
    return Float(normalized) ?? 0
}
