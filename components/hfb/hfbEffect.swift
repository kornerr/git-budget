import Foundation

func hfbLoadRepoDetails() {
    let ud = UserDefaults.standard
    hfbSet(F.loadedRepository, ud.string(forKey: HFB_STORAGE_REPOSITORY) ?? "")
    hfbSet(F.loadedSkipCertValidation, ud.bool(forKey: HFB_STORAGE_SKIP_CERT_VALIDATION))
    hfbSet(F.loadedUsername, ud.string(forKey: HFB_STORAGE_USERNAME) ?? "")
    hfbSet(F.loadedPassword, ud.string(forKey: HFB_STORAGE_PASSWORD) ?? "")
}

func hfbSaveRepoDetails(
    _ repository: String,
    _ skipCertValidation: Bool,
    _ username: String,
    _ password: String
) {
    let ud = UserDefaults.standard
    ud.set(repository, forKey: HFB_STORAGE_REPOSITORY)
    ud.set(skipCertValidation, forKey: HFB_STORAGE_SKIP_CERT_VALIDATION)
    ud.set(username, forKey: HFB_STORAGE_USERNAME)
    ud.set(password, forKey: HFB_STORAGE_PASSWORD)
}
