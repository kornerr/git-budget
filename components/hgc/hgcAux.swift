import Foundation

func hgcValidatedRepoURL(_ text: String) -> String {
    let candidate = text.trimmingCharacters(in: .whitespacesAndNewlines)
    guard
        let components = URLComponents(string: candidate),
        components.string == candidate,
        components.url != nil,
        let scheme = components.scheme?.lowercased(),
        candidate.dropFirst(scheme.count).hasPrefix("://")
    else {
        return ""
    }

    switch scheme {
    case "file":
        return components.path.hasPrefix("/") ? candidate : ""
    case "git", "http", "https", "ssh":
        let hasHost = components.host?.isEmpty == false
        let hasValidPort = components.port.map { (1...65535).contains($0) } ?? true
        return hasHost && hasValidPort ? candidate : ""
    default:
        return ""
    }
}
