// Do not sort days to keep numbers ascending
let FB_DAY_MON = 1
let FB_DAY_TUE = 2
let FB_DAY_WED = 3
let FB_DAY_THU = 4
let FB_DAY_FRI = 5
let FB_DAY_SAT = 6
let FB_DAY_SUN = 7

let FB_FILE = "fb.log"
let FB_PREFIX_DATE = "DA "
let FB_PREFIX_SPENT = "SP "

let FB_LINE_DATE_T = "\(FB_PREFIX_DATE)%DATE%"
let FB_LINE_SPENT_T = "\(FB_PREFIX_SPENT)%SPENT%"
let FB_LINE_WEEKEND_T = "Выходные: %SPENT% / %LEFT% %PERCENT%%"
let FB_LINE_WORKDAY_T = "Будни: %SPENT% / %LEFT% %PERCENT%%"
let FB_LINE_WORKDAY_OVER_T = "Будни: %LEFT% %PERCENT%%"

let FB_STORAGE_WEEK_BUDGET = "WeekBudget"
