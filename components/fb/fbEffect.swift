import Foundation

func fbLoadSpents(_ fileName: String) {
    let urls = FileManager.default.urls(
        for: .applicationSupportDirectory,
        in: .userDomainMask
    )
    let url = urls.first?
        .appendingPathComponent(GIT_APP_DIR, isDirectory: true)
        .appendingPathComponent(GIT_REPO, isDirectory: true)
        .appendingPathComponent(fileName)
    let contents = otherReadFile(url?.path ?? "")
    fbSet(F.loadedSpents, fbParseSpents(contents))
}

func fbLoadWeekBudget() {
    let ud = UserDefaults.standard
    fbSet(F.loadedWeekBudget, ud.string(forKey: FB_STORAGE_WEEK_BUDGET) ?? "")
}

func fbSaveSpents(
    _ fileName: String,
    _ spents: [String: FBSpent]
) {

    let ok = otherWriteFile()

    fbSet(F.didSaveSpents, ok)
}

func fbSaveWeekBudget(_ weekBudget: String) {
    let ud = UserDefaults.standard
    ud.set(weekBudget, forKey: FB_STORAGE_WEEK_BUDGET)
}
