import Foundation

func fbLoadSpents(_ fileName: String) {
    let path = fbSpentsPath(fileName)
    let contents = otherReadFile(path)
    fbSet(F.loadedSpents, fbParseSpents(contents))
}

func fbLoadWeekBudget() {
    let ud = UserDefaults.standard
    fbSet(F.loadedWeekBudget, ud.string(forKey: FB_STORAGE_WEEK_BUDGET) ?? "")
}

func fbSaveSpents(
    _ fileName: String,
    _ loadedSpents: [FBSpent],
    _ spents: [String: FBSpent]
) {
    let path = fbSpentsPath(fileName)
    let downloaded = fbParseSpents(otherReadFile(path))
    let merged = fbMergeSpents(fbSpentsMap(downloaded), fbSpentsMap(loadedSpents), spents)
    let items = fbSpentsArray(merged)
    let contents = fbSerializeSpents(items)
    let ok = otherWriteFile(path, contents)
    fbSet(F.didSaveSpents, ok)
}

func fbSaveWeekBudget(_ weekBudget: String) {
    let ud = UserDefaults.standard
    ud.set(weekBudget, forKey: FB_STORAGE_WEEK_BUDGET)
}
