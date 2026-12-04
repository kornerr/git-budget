import Foundation

func hgcSaveRepoDetails(
    _ repository: String,
    _ skipCertValidation: Bool,
    _ username: String,
    _ password: String
) {
    let defaults = UserDefaults.standard
    defaults.set(repository, forKey: HGC_STORAGE_REPOSITORY)
    defaults.set(skipCertValidation, forKey: HGC_STORAGE_SKIP_CERT_VALIDATION)
    defaults.set(username, forKey: HGC_STORAGE_USERNAME)
    defaults.set(password, forKey: HGC_STORAGE_PASSWORD)
}
