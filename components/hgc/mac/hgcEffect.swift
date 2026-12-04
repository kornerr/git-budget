import Foundation
import Security

private struct HGCRepositoryDetails: Encodable {
    let password: String
    let repository: String
    let skipCertValidation: Bool
    let username: String
}

func hgcSaveRepoDetails(
    _ repository: String,
    _ skipCertValidation: Bool,
    _ username: String,
    _ password: String
) {
    hgcStoreRepoDetails(HGCRepositoryDetails(
        password: password,
        repository: repository,
        skipCertValidation: skipCertValidation,
        username: username
    ))
}

private func hgcStoreRepoDetails(_ details: HGCRepositoryDetails) {
    guard let data = try? JSONEncoder().encode(details) else {
        otherPrintStderr("Unable to encode repository details.")
        return
    }

    let service = Bundle.main.bundleIdentifier ?? "org.opengamestudio.hello-git-clone"
    let query: [String: Any] = [
        kSecClass as String: kSecClassGenericPassword,
        kSecAttrAccount as String: "repository",
        kSecAttrService as String: service
    ]
    let attributes = [kSecValueData as String: data]
    let item = query.merging(attributes) { _, value in value }
    let added = SecItemAdd(item as CFDictionary, nil)
    let status = added == errSecDuplicateItem
        ? SecItemUpdate(query as CFDictionary, attributes as CFDictionary)
        : added

    if status != errSecSuccess {
        otherPrintStderr("Unable to save repository details (Keychain status \(status)).")
    }
}
