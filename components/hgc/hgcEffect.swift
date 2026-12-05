import Foundation

func hgcLoadRepoDetails() {
    let ud = UserDefaults.standard
    hgcSet(F.inputRepository, ud.string(forKey: HGC_STORAGE_REPOSITORY) ?? "")
    hgcSet(F.inputSkipCertValidation, ud.bool(forKey: HGC_STORAGE_SKIP_CERT_VALIDATION))
    hgcSet(F.inputUsername, ud.string(forKey: HGC_STORAGE_USERNAME) ?? "")
    hgcSet(F.inputPassword, ud.string(forKey: HGC_STORAGE_PASSWORD) ?? "")
}

func hgcSaveRepoDetails(
    _ repository: String,
    _ skipCertValidation: Bool,
    _ username: String,
    _ password: String
) {
    let ud = UserDefaults.standard
    ud.set(repository, forKey: HGC_STORAGE_REPOSITORY)
    ud.set(skipCertValidation, forKey: HGC_STORAGE_SKIP_CERT_VALIDATION)
    ud.set(username, forKey: HGC_STORAGE_USERNAME)
    ud.set(password, forKey: HGC_STORAGE_PASSWORD)
}
