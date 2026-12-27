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
    _ spents: [String: FBSpent]
) {
    let items = fbSpentsArray(spents)
    let contents = fbSerializeSpents(items)
    let ok = otherWriteFile(fbSpentsPath(fileName), contents)
    fbSet(F.didSaveSpents, ok)
}

func fbSaveWeekBudget(_ weekBudget: String) {
    let ud = UserDefaults.standard
    ud.set(weekBudget, forKey: FB_STORAGE_WEEK_BUDGET)
}
