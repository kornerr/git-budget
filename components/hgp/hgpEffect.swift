import Foundation

func hgpLoadRepoDetails() {
    let ud = UserDefaults.standard
    hgpSet(F.loadedRepository, ud.string(forKey: HGP_STORAGE_REPOSITORY) ?? "")
    hgpSet(F.loadedSkipCertValidation, ud.bool(forKey: HGP_STORAGE_SKIP_CERT_VALIDATION))
    hgpSet(F.loadedUsername, ud.string(forKey: HGP_STORAGE_USERNAME) ?? "")
    hgpSet(F.loadedPassword, ud.string(forKey: HGP_STORAGE_PASSWORD) ?? "")
}

func hgpSaveRepoDetails(
    _ repository: String,
    _ skipCertValidation: Bool,
    _ username: String,
    _ password: String
) {
    let ud = UserDefaults.standard
    ud.set(repository, forKey: HGP_STORAGE_REPOSITORY)
    ud.set(skipCertValidation, forKey: HGP_STORAGE_SKIP_CERT_VALIDATION)
    ud.set(username, forKey: HGP_STORAGE_USERNAME)
    ud.set(password, forKey: HGP_STORAGE_PASSWORD)
}
