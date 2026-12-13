import Foundation

func fbLoadWeekBudget() {
    let ud = UserDefaults.standard
    fbSet(F.loadedWeekBudget, ud.string(forKey: FB_STORAGE_WEEK_BUDGET) ?? "")
}

func fbReportYesterday() {
    fbSet(F.yesterdayDate, btDayMonthString(btYesterday()))
}

func fbSaveWeekBudget(_ weekBudget: String) {
    let ud = UserDefaults.standard
    ud.set(weekBudget, forKey: FB_STORAGE_WEEK_BUDGET)
}
