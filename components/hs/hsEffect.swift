import Foundation

func hsLoadRepoDetails() {
    let ud = UserDefaults.standard
    hsSet(F.loadedRepository, ud.string(forKey: HS_STORAGE_REPOSITORY) ?? "")
    hsSet(F.loadedSkipCertValidation, ud.bool(forKey: HS_STORAGE_SKIP_CERT_VALIDATION))
    hsSet(F.loadedUsername, ud.string(forKey: HS_STORAGE_USERNAME) ?? "")
    hsSet(F.loadedPassword, ud.string(forKey: HS_STORAGE_PASSWORD) ?? "")
}

func hsSaveRepoDetails(
    _ repository: String,
    _ skipCertValidation: Bool,
    _ username: String,
    _ password: String
) {
    let ud = UserDefaults.standard
    ud.set(repository, forKey: HS_STORAGE_REPOSITORY)
    ud.set(skipCertValidation, forKey: HS_STORAGE_SKIP_CERT_VALIDATION)
    ud.set(username, forKey: HS_STORAGE_USERNAME)
    ud.set(password, forKey: HS_STORAGE_PASSWORD)
}
