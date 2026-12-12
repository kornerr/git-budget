import Foundation

func fbLoadWeekBudget() {
    let ud = UserDefaults.standard
    fbSet(F.loadedWeekBudget, ud.float(forKey: FB_STORAGE_WEEK_BUDGET))
}

func fbReportYesterday() {
    fbSet(F.yesterdayDate, dtDayMonthString(dtYesterday()))
}

func fbSaveWeekBudget(_ weekBudget: Float) {
    let ud = UserDefaults.standard
    ud.set(weekBudget, forKey: FB_STORAGE_WEEK_BUDGET)
}
