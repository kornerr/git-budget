import Foundation

func hgcLoadRepoDetails() {
    let ud = UserDefaults.standard
    hgcSet(F.loadedRepository, ud.string(forKey: HGC_STORAGE_REPOSITORY) ?? "")
    hgcSet(F.loadedSkipCertValidation, ud.bool(forKey: HGC_STORAGE_SKIP_CERT_VALIDATION))
    hgcSet(F.loadedUsername, ud.string(forKey: HGC_STORAGE_USERNAME) ?? "")
    hgcSet(F.loadedPassword, ud.string(forKey: HGC_STORAGE_PASSWORD) ?? "")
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
