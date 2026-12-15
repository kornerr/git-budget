
// Reusable "none" constant
public let DIALECT_CONTEXT_RECENT_FIELD_NONE = "none"

// Base protocol for each component's state
public protocol DialectContext {
    var recentField: String { get set }

    func field<T>(_ name: String) -> T
    func fieldAny(_ name: String) -> Any
    mutating func setField(_ name: String, _ value: Any)
}

// Default implementation of `fieldAny` method for the protocol
public extension DialectContext {
    func fieldAny(_ name: String) -> Any {
        return field(name)
    }
}

// The engine of the dialect components
public class DialectController {
    var callbacks = [(DialectContext) -> Void]()
    var context: DialectContext
    var functions = [(DialectContext) -> DialectContext]()
    var isProcessingQueue = false
    var queue = [DialectContext]()

    public init(_ context: DialectContext) {
        self.context = context
    }

    func executeFunctions() {
        let c = queue.removeFirst()
        // Keep SSOT: Only allow single field change per should-function
        context.recentField = c.recentField
        context.setField(c.recentField, c.fieldAny(c.recentField))
      
        for f in functions {
            let ctx = f(context)
            if ctx.recentField != DIALECT_CONTEXT_RECENT_FIELD_NONE {
                queue.append(ctx)
            }
        }
      
        reportContext()
    }

    func processQueue() {
        // Prevent recursion.
        if isProcessingQueue {
            return
        }
      
        isProcessingQueue = true
      
        while (queue.count > 0) {
            executeFunctions()
        }
      
        isProcessingQueue = false
    }

    public func registerCallback(_ cb: @escaping (DialectContext) -> Void) {
        callbacks.append(cb)
    }

    public func registerFieldCallback(
        _ fieldName: String,
        _ cb: @escaping (DialectContext) -> Void
    ) {
        callbacks.append({ c in
            if c.recentField == fieldName {
                cb(c)
            }
        })
    }

    public func registerFunction(_ f: @escaping (DialectContext) -> DialectContext) {
        functions.append(f)
    }

    func reportContext() {
        for cb in callbacks {
            cb(context)
        }
    }

    public func set(
        _ fieldName: String,
        _ value: Any
    ) {
        var c = context
        c.setField(fieldName, value)
        c.recentField = fieldName
        queue.append(c)
        processQueue()
    }
}

// Register several oneliner callbacks to a controller
func registerOneliners<T>(
    _ ctrl: DialectController,
    _ items: [Any]
) -> T? {
    let halfCount = items.count / 2
    for i in 0..<halfCount {
        let field = items[i * 2] as! String
        let callback = items[i * 2 + 1] as! (T) -> Void
        ctrl.registerFieldCallback(field) { cc in
            let c = cc as! T
            callback(c)
        }
    }

    // A hack for generics to operate
    return nil
}

// Context field names for static type check
public struct F {
    public static let didAppendLogLine = "didAppendLogLine"
    public static let didClickAddLine = "didClickAddLine"
    public static let didClickCommit = "didClickCommit"
    public static let didClickOpenLocalRepoDir = "didClickOpenLocalRepoDir"
    public static let didClickPush = "didClickPush"
    public static let didClickSave = "didClickSave"
    public static let didClickSync = "didClickSync"
    public static let didCreateDstDir = "didCreateDstDir"
    public static let didLaunch = "didLaunch"
    public static let didOpenLocalRepoDir = "didOpenLocalRepoDir"
    public static let didSetup = "didSetup"
    public static let dstDir = "dstDir"
    public static let error = "error"
    public static let fileName = "fileName"
    public static let hasDstDir = "hasDstDir"
    public static let inputPassword = "inputPassword"
    public static let inputReportedDayMonth = "inputReportedDayMonth"
    public static let inputRepository = "inputRepository"
    public static let inputSidebarItemId = "inputSidebarItemId"
    public static let inputSkipCertValidation = "inputSkipCertValidation"
    public static let inputSpent = "inputSpent"
    public static let inputSumBefore = "inputSumBefore"
    public static let inputUsername = "inputUsername"
    public static let inputWeekBudget = "inputWeekBudget"
    public static let isDstDirEmpty = "isDstDirEmpty"
    public static let left = "left"
    public static let leftPercent = "leftPercent"
    public static let lineDay = "lineDay"
    public static let lineDayMonth = "lineDayMonth"
    public static let lineWeekend = "lineWeekend"
    public static let lineWorkday = "lineWorkday"
    public static let loadedPassword = "loadedPassword"
    public static let loadedRepository = "loadedRepository"
    public static let loadedSkipCertValidation = "loadedSkipCertValidation"
    public static let loadedUsername = "loadedUsername"
    public static let loadedWeekBudget = "loadedWeekBudget"
    public static let password = "password"
    public static let reported = "reported"
    public static let reportedDayMonth = "reportedDayMonth"
    public static let reportedTimestamp = "reportedTimestamp"
    public static let reportedWeekday = "reportedWeekday"
    public static let repository = "repository"
    public static let resultClone = "resultClone"
    public static let resultCommit = "resultCommit"
    public static let resultPull = "resultPull"
    public static let resultPush = "resultPush"
    public static let selectedSidebarItemId = "selectedSidebarItemId"
    public static let sidebarItems = "sidebarItems"
    public static let skipCertValidation = "skipCertValidation"
    public static let spent = "spent"
    public static let spentBefore = "spentBefore"
    public static let sumBefore = "sumBefore"
    public static let summary = "summary"
    public static let summaryIn = "summaryIn"
    public static let summaryOut = "summaryOut"
    public static let username = "username"
    public static let weekBudget = "weekBudget"
    public static let weeklyBudget = "weeklyBudget"
    public static let willAppendLogLine = "willAppendLogLine"
    public static let willCheckDstDir = "willCheckDstDir"
    public static let willCheckIfDstDirEmpty = "willCheckIfDstDirEmpty"
    public static let willClone = "willClone"
    public static let willCommit = "willCommit"
    public static let willCreateDstDir = "willCreateDstDir"
    public static let willLoadRepoDetails = "willLoadRepoDetails"
    public static let willOpenLocalRepoDir = "willOpenLocalRepoDir"
    public static let willPull = "willPull"
    public static let willPush = "willPush"
    public static let willResolveDstDir = "willResolveDstDir"
    public static let willSetupGit = "willSetupGit"
    public static let willSync = "willSync"

}
public struct SummaryIn {
    public var reportedDayMonth = String()
    public var reportedTimestamp = Int()
    public var reportedWeekday = Int()
    public var spent = Float()
    public var spentBefore = Float()
    public var weeklyBudget = Float()

}


public struct SummaryOut {
    public var lineDay = String()
    public var lineWeekend = String()
    public var lineWorkday = String()

}


public struct FBContext: DialectContext {
    public var didLaunch = Bool()
    public var didSetup = Bool()
    public var inputReportedDayMonth = String()
    public var inputSpent = String()
    public var inputSumBefore = String()
    public var inputWeekBudget = String()
    public var left = Float()
    public var leftPercent = Float()
    public var lineDayMonth = String()
    public var lineWorkday = String()
    public var loadedWeekBudget = String()
    public var reported = Int()
    public var reportedDayMonth = String()
    public var reportedWeekday = Int()
    public var spent = String()
    public var sumBefore = String()
    public var summary = String()
    public var summaryIn = SummaryIn()
    public var summaryOut = SummaryOut()
    public var weekBudget = String()

    public var recentField = ""

    public func field<T>(_ name: String) -> T {
        if (name == "didLaunch") {
            return didLaunch as! T
        }
        else if (name == "didSetup") {
            return didSetup as! T
        }
        else if (name == "inputReportedDayMonth") {
            return inputReportedDayMonth as! T
        }
        else if (name == "inputSpent") {
            return inputSpent as! T
        }
        else if (name == "inputSumBefore") {
            return inputSumBefore as! T
        }
        else if (name == "inputWeekBudget") {
            return inputWeekBudget as! T
        }
        else if (name == "left") {
            return left as! T
        }
        else if (name == "leftPercent") {
            return leftPercent as! T
        }
        else if (name == "lineDayMonth") {
            return lineDayMonth as! T
        }
        else if (name == "lineWorkday") {
            return lineWorkday as! T
        }
        else if (name == "loadedWeekBudget") {
            return loadedWeekBudget as! T
        }
        else if (name == "reported") {
            return reported as! T
        }
        else if (name == "reportedDayMonth") {
            return reportedDayMonth as! T
        }
        else if (name == "reportedWeekday") {
            return reportedWeekday as! T
        }
        else if (name == "spent") {
            return spent as! T
        }
        else if (name == "sumBefore") {
            return sumBefore as! T
        }
        else if (name == "summary") {
            return summary as! T
        }
        else if (name == "summaryIn") {
            return summaryIn as! T
        }
        else if (name == "summaryOut") {
            return summaryOut as! T
        }
        else if (name == "weekBudget") {
            return weekBudget as! T
        }

        return "unknown-field-name" as! T
    }

    public mutating func setField(
        _ name: String,
        _ value: Any
    ) {
        if (name == "didLaunch") {
            didLaunch = value as! Bool
        }
        else if (name == "didSetup") {
            didSetup = value as! Bool
        }
        else if (name == "inputReportedDayMonth") {
            inputReportedDayMonth = value as! String
        }
        else if (name == "inputSpent") {
            inputSpent = value as! String
        }
        else if (name == "inputSumBefore") {
            inputSumBefore = value as! String
        }
        else if (name == "inputWeekBudget") {
            inputWeekBudget = value as! String
        }
        else if (name == "left") {
            left = value as! Float
        }
        else if (name == "leftPercent") {
            leftPercent = value as! Float
        }
        else if (name == "lineDayMonth") {
            lineDayMonth = value as! String
        }
        else if (name == "lineWorkday") {
            lineWorkday = value as! String
        }
        else if (name == "loadedWeekBudget") {
            loadedWeekBudget = value as! String
        }
        else if (name == "reported") {
            reported = value as! Int
        }
        else if (name == "reportedDayMonth") {
            reportedDayMonth = value as! String
        }
        else if (name == "reportedWeekday") {
            reportedWeekday = value as! Int
        }
        else if (name == "spent") {
            spent = value as! String
        }
        else if (name == "sumBefore") {
            sumBefore = value as! String
        }
        else if (name == "summary") {
            summary = value as! String
        }
        else if (name == "summaryIn") {
            summaryIn = value as! SummaryIn
        }
        else if (name == "summaryOut") {
            summaryOut = value as! SummaryOut
        }
        else if (name == "weekBudget") {
            weekBudget = value as! String
        }

    }
}

public struct GitContext: DialectContext {
    public var didAppendLogLine = Bool()
    public var didCreateDstDir = Bool()
    public var didLaunch = Bool()
    public var didOpenLocalRepoDir = Bool()
    public var didSetup = Bool()
    public var dstDir = String()
    public var error = String()
    public var fileName = String()
    public var hasDstDir = Bool()
    public var isDstDirEmpty = Bool()
    public var password = String()
    public var repository = String()
    public var resultClone = Int()
    public var resultCommit = Int()
    public var resultPull = Int()
    public var resultPush = Int()
    public var skipCertValidation = Bool()
    public var username = String()
    public var willAppendLogLine = Bool()
    public var willCheckDstDir = Bool()
    public var willCheckIfDstDirEmpty = Bool()
    public var willClone = Bool()
    public var willCommit = Bool()
    public var willCreateDstDir = Bool()
    public var willOpenLocalRepoDir = Bool()
    public var willPull = Bool()
    public var willPush = Bool()
    public var willResolveDstDir = Bool()
    public var willSetupGit = Bool()
    public var willSync = Bool()

    public var recentField = ""

    public func field<T>(_ name: String) -> T {
        if (name == "didAppendLogLine") {
            return didAppendLogLine as! T
        }
        else if (name == "didCreateDstDir") {
            return didCreateDstDir as! T
        }
        else if (name == "didLaunch") {
            return didLaunch as! T
        }
        else if (name == "didOpenLocalRepoDir") {
            return didOpenLocalRepoDir as! T
        }
        else if (name == "didSetup") {
            return didSetup as! T
        }
        else if (name == "dstDir") {
            return dstDir as! T
        }
        else if (name == "error") {
            return error as! T
        }
        else if (name == "fileName") {
            return fileName as! T
        }
        else if (name == "hasDstDir") {
            return hasDstDir as! T
        }
        else if (name == "isDstDirEmpty") {
            return isDstDirEmpty as! T
        }
        else if (name == "password") {
            return password as! T
        }
        else if (name == "repository") {
            return repository as! T
        }
        else if (name == "resultClone") {
            return resultClone as! T
        }
        else if (name == "resultCommit") {
            return resultCommit as! T
        }
        else if (name == "resultPull") {
            return resultPull as! T
        }
        else if (name == "resultPush") {
            return resultPush as! T
        }
        else if (name == "skipCertValidation") {
            return skipCertValidation as! T
        }
        else if (name == "username") {
            return username as! T
        }
        else if (name == "willAppendLogLine") {
            return willAppendLogLine as! T
        }
        else if (name == "willCheckDstDir") {
            return willCheckDstDir as! T
        }
        else if (name == "willCheckIfDstDirEmpty") {
            return willCheckIfDstDirEmpty as! T
        }
        else if (name == "willClone") {
            return willClone as! T
        }
        else if (name == "willCommit") {
            return willCommit as! T
        }
        else if (name == "willCreateDstDir") {
            return willCreateDstDir as! T
        }
        else if (name == "willOpenLocalRepoDir") {
            return willOpenLocalRepoDir as! T
        }
        else if (name == "willPull") {
            return willPull as! T
        }
        else if (name == "willPush") {
            return willPush as! T
        }
        else if (name == "willResolveDstDir") {
            return willResolveDstDir as! T
        }
        else if (name == "willSetupGit") {
            return willSetupGit as! T
        }
        else if (name == "willSync") {
            return willSync as! T
        }

        return "unknown-field-name" as! T
    }

    public mutating func setField(
        _ name: String,
        _ value: Any
    ) {
        if (name == "didAppendLogLine") {
            didAppendLogLine = value as! Bool
        }
        else if (name == "didCreateDstDir") {
            didCreateDstDir = value as! Bool
        }
        else if (name == "didLaunch") {
            didLaunch = value as! Bool
        }
        else if (name == "didOpenLocalRepoDir") {
            didOpenLocalRepoDir = value as! Bool
        }
        else if (name == "didSetup") {
            didSetup = value as! Bool
        }
        else if (name == "dstDir") {
            dstDir = value as! String
        }
        else if (name == "error") {
            error = value as! String
        }
        else if (name == "fileName") {
            fileName = value as! String
        }
        else if (name == "hasDstDir") {
            hasDstDir = value as! Bool
        }
        else if (name == "isDstDirEmpty") {
            isDstDirEmpty = value as! Bool
        }
        else if (name == "password") {
            password = value as! String
        }
        else if (name == "repository") {
            repository = value as! String
        }
        else if (name == "resultClone") {
            resultClone = value as! Int
        }
        else if (name == "resultCommit") {
            resultCommit = value as! Int
        }
        else if (name == "resultPull") {
            resultPull = value as! Int
        }
        else if (name == "resultPush") {
            resultPush = value as! Int
        }
        else if (name == "skipCertValidation") {
            skipCertValidation = value as! Bool
        }
        else if (name == "username") {
            username = value as! String
        }
        else if (name == "willAppendLogLine") {
            willAppendLogLine = value as! Bool
        }
        else if (name == "willCheckDstDir") {
            willCheckDstDir = value as! Bool
        }
        else if (name == "willCheckIfDstDirEmpty") {
            willCheckIfDstDirEmpty = value as! Bool
        }
        else if (name == "willClone") {
            willClone = value as! Bool
        }
        else if (name == "willCommit") {
            willCommit = value as! Bool
        }
        else if (name == "willCreateDstDir") {
            willCreateDstDir = value as! Bool
        }
        else if (name == "willOpenLocalRepoDir") {
            willOpenLocalRepoDir = value as! Bool
        }
        else if (name == "willPull") {
            willPull = value as! Bool
        }
        else if (name == "willPush") {
            willPush = value as! Bool
        }
        else if (name == "willResolveDstDir") {
            willResolveDstDir = value as! Bool
        }
        else if (name == "willSetupGit") {
            willSetupGit = value as! Bool
        }
        else if (name == "willSync") {
            willSync = value as! Bool
        }

    }
}

public struct HFBContext: DialectContext {
    public var didClickAddLine = Bool()
    public var didClickCommit = Bool()
    public var didClickOpenLocalRepoDir = Bool()
    public var didClickPush = Bool()
    public var didClickSave = Bool()
    public var didClickSync = Bool()
    public var didLaunch = Bool()
    public var didSetup = Bool()
    public var inputPassword = String()
    public var inputRepository = String()
    public var inputSidebarItemId = Int()
    public var inputSkipCertValidation = Bool()
    public var inputUsername = String()
    public var loadedPassword = String()
    public var loadedRepository = String()
    public var loadedSkipCertValidation = Bool()
    public var loadedUsername = String()
    public var password = String()
    public var repository = String()
    public var selectedSidebarItemId = Int()
    public var sidebarItems = [String]()
    public var skipCertValidation = Bool()
    public var username = String()
    public var willLoadRepoDetails = Bool()

    public var recentField = ""

    public func field<T>(_ name: String) -> T {
        if (name == "didClickAddLine") {
            return didClickAddLine as! T
        }
        else if (name == "didClickCommit") {
            return didClickCommit as! T
        }
        else if (name == "didClickOpenLocalRepoDir") {
            return didClickOpenLocalRepoDir as! T
        }
        else if (name == "didClickPush") {
            return didClickPush as! T
        }
        else if (name == "didClickSave") {
            return didClickSave as! T
        }
        else if (name == "didClickSync") {
            return didClickSync as! T
        }
        else if (name == "didLaunch") {
            return didLaunch as! T
        }
        else if (name == "didSetup") {
            return didSetup as! T
        }
        else if (name == "inputPassword") {
            return inputPassword as! T
        }
        else if (name == "inputRepository") {
            return inputRepository as! T
        }
        else if (name == "inputSidebarItemId") {
            return inputSidebarItemId as! T
        }
        else if (name == "inputSkipCertValidation") {
            return inputSkipCertValidation as! T
        }
        else if (name == "inputUsername") {
            return inputUsername as! T
        }
        else if (name == "loadedPassword") {
            return loadedPassword as! T
        }
        else if (name == "loadedRepository") {
            return loadedRepository as! T
        }
        else if (name == "loadedSkipCertValidation") {
            return loadedSkipCertValidation as! T
        }
        else if (name == "loadedUsername") {
            return loadedUsername as! T
        }
        else if (name == "password") {
            return password as! T
        }
        else if (name == "repository") {
            return repository as! T
        }
        else if (name == "selectedSidebarItemId") {
            return selectedSidebarItemId as! T
        }
        else if (name == "sidebarItems") {
            return sidebarItems as! T
        }
        else if (name == "skipCertValidation") {
            return skipCertValidation as! T
        }
        else if (name == "username") {
            return username as! T
        }
        else if (name == "willLoadRepoDetails") {
            return willLoadRepoDetails as! T
        }

        return "unknown-field-name" as! T
    }

    public mutating func setField(
        _ name: String,
        _ value: Any
    ) {
        if (name == "didClickAddLine") {
            didClickAddLine = value as! Bool
        }
        else if (name == "didClickCommit") {
            didClickCommit = value as! Bool
        }
        else if (name == "didClickOpenLocalRepoDir") {
            didClickOpenLocalRepoDir = value as! Bool
        }
        else if (name == "didClickPush") {
            didClickPush = value as! Bool
        }
        else if (name == "didClickSave") {
            didClickSave = value as! Bool
        }
        else if (name == "didClickSync") {
            didClickSync = value as! Bool
        }
        else if (name == "didLaunch") {
            didLaunch = value as! Bool
        }
        else if (name == "didSetup") {
            didSetup = value as! Bool
        }
        else if (name == "inputPassword") {
            inputPassword = value as! String
        }
        else if (name == "inputRepository") {
            inputRepository = value as! String
        }
        else if (name == "inputSidebarItemId") {
            inputSidebarItemId = value as! Int
        }
        else if (name == "inputSkipCertValidation") {
            inputSkipCertValidation = value as! Bool
        }
        else if (name == "inputUsername") {
            inputUsername = value as! String
        }
        else if (name == "loadedPassword") {
            loadedPassword = value as! String
        }
        else if (name == "loadedRepository") {
            loadedRepository = value as! String
        }
        else if (name == "loadedSkipCertValidation") {
            loadedSkipCertValidation = value as! Bool
        }
        else if (name == "loadedUsername") {
            loadedUsername = value as! String
        }
        else if (name == "password") {
            password = value as! String
        }
        else if (name == "repository") {
            repository = value as! String
        }
        else if (name == "selectedSidebarItemId") {
            selectedSidebarItemId = value as! Int
        }
        else if (name == "sidebarItems") {
            sidebarItems = value as! [String]
        }
        else if (name == "skipCertValidation") {
            skipCertValidation = value as! Bool
        }
        else if (name == "username") {
            username = value as! String
        }
        else if (name == "willLoadRepoDetails") {
            willLoadRepoDetails = value as! Bool
        }

    }
}

public func fbSet(
    _ key: String,
    _ value: Any
) {
    FBComponent.singleton!.ctrl.set(key, value)
}

public func gitSet(
    _ key: String,
    _ value: Any
) {
    GitComponent.singleton!.ctrl.set(key, value)
}

public func hfbSet(
    _ key: String,
    _ value: Any
) {
    HFBComponent.singleton!.ctrl.set(key, value)
}

func fbShouldResetDidLaunch(_ c: FBContext) -> FBContext {
    var c = c

    /* 1. Only once during the first setup */
    if
        c.recentField == F.didSetup &&
        c.didLaunch == false
    {
        c.didLaunch = true
        c.recentField = F.didLaunch
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func fbShouldResetLeft(_ c: FBContext) -> FBContext {
    var c = c

    /* 1. Upon changes to the reported weekday, spending, prior sum, or weekly budget */
    if
        c.recentField == F.reportedWeekday ||
        c.recentField == F.spent ||
        c.recentField == F.sumBefore ||
        c.recentField == F.weekBudget
    {
        c.left = fbLeft(c.reportedWeekday, fbNumber(c.spent), c.sumBefore, fbNumber(c.weekBudget))
        c.recentField = F.left
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func fbShouldResetLeftPercent(_ c: FBContext) -> FBContext {
    var c = c

    /* 1. Upon recalculating the balance */
    if
        c.recentField == F.left
    {
        c.leftPercent = fbLeftPercent(c.left, fbNumber(c.weekBudget))
        c.recentField = F.leftPercent
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func fbShouldResetLineDayMonth(_ c: FBContext) -> FBContext {
    var c = c

    /* 1. Upon reported date change */
    if
        c.recentField == F.reported
    {
        c.lineDayMonth = fbLineDayMonth(fbDayMonth(c.reported))
        c.recentField = F.lineDayMonth
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func fbShouldResetLineWorkday(_ c: FBContext) -> FBContext {
    var c = c

    /* 1. Upon recalculating the remaining percentage */
    if
        c.recentField == F.leftPercent
    {
        c.lineWorkday = fbLineWorkday(fbString(c.left), fbString(c.leftPercent, 0), c.spent, c.reportedWeekday)
        c.recentField = F.lineWorkday
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func fbShouldResetReported(_ c: FBContext) -> FBContext {
    var c = c

    /* 1. Upon entering a valid day and month */
    if
        c.recentField == F.inputReportedDayMonth &&
        fbIsValidDayMonth(c.inputReportedDayMonth)
    {
        c.reported = fbDayMonthToTimestamp(c.inputReportedDayMonth)
        c.recentField = F.reported
        return c
    }

    /* 2. Upon launching */
    if
        c.recentField == F.didLaunch
    {
        c.reported = fbYesterday()
        c.recentField = F.reported
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func fbShouldResetReportedDayMonth(_ c: FBContext) -> FBContext {
    var c = c

    /* 1. Upon editing the day and month */
    if
        c.recentField == F.inputReportedDayMonth
    {
        c.reportedDayMonth = c.inputReportedDayMonth
        c.recentField = F.reportedDayMonth
        return c
    }

    /* 2. Upon receiving the initial reported date */
    if
        c.recentField == F.reported &&
        c.inputReportedDayMonth.isEmpty
    {
        c.reportedDayMonth = fbDayMonth(c.reported)
        c.recentField = F.reportedDayMonth
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func fbShouldResetReportedWeekday(_ c: FBContext) -> FBContext {
    var c = c

    /* 1. Upon reported date change */
    if
        c.recentField == F.reported
    {
        c.reportedWeekday = fbWeekday(c.reported)
        c.recentField = F.reportedWeekday
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func fbShouldResetSpent(_ c: FBContext) -> FBContext {
    var c = c

    /* 1. Upon editing the amount spent on the reported date */
    if
        c.recentField == F.inputSpent
    {
        c.spent = c.inputSpent
        c.recentField = F.spent
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func fbShouldResetSumBefore(_ c: FBContext) -> FBContext {
    var c = c

    /* 1. Upon editing the sum before the reported date */
    if
        c.recentField == F.inputSumBefore
    {
        c.sumBefore = c.inputSumBefore
        c.recentField = F.sumBefore
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func fbShouldResetSummary(_ c: FBContext) -> FBContext {
    var c = c

    /* 1. Upon summary-out change */
    if
        c.recentField == F.summaryOut
    {
        c.summary =
            fbSummary(
                c.summaryOut.lineDay,
                "todo-workday" 
            )
        c.recentField = F.summary
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func fbShouldResetSummaryIn(_ c: FBContext) -> FBContext {
    var c = c

    /* 1. When any summary input changes */
    if
        (
            c.recentField == F.reportedDayMonth &&
            fbIsValidDayMonth(c.reportedDayMonth)
        ) ||
        c.recentField == F.weekBudget ||
        c.recentField == F.spent ||
        c.recentField == F.sumBefore
    {
        var s = SummaryIn()
        s.reportedDayMonth = c.reportedDayMonth
        s.reportedTimestamp = fbDayMonthToTimestamp(s.reportedDayMonth)
        s.reportedWeekday = fbWeekday(s.reportedTimestamp)
        s.spent = fbNumber(c.spent)
        s.weeklyBudget = fbNumber(c.weekBudget)
        s.spentBefore = fbSpentBefore(fbNumber(c.sumBefore), s.weeklyBudget / 2)
        c.summaryIn = s
        c.recentField = F.summaryIn
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func fbShouldResetSummaryOut(_ c: FBContext) -> FBContext {
    var c = c

    /* 1. Upon summary-in change */
    if
        c.recentField == F.summaryIn
    {
        var s = SummaryOut()
        s.lineDay = fbLineDayMonth(c.summaryIn.reportedDayMonth)
        /*
        let input = c.summaryIn
        let left = fbLeft(input.reportedWeekday, input.spent, c.sumBefore, input.weeklyBudget)
        let percent = fbLeftPercent(left, input.weeklyBudget)
        s.lineWorkday = fbLineWorkday(fbString(left), fbString(percent, 0), c.spent, input.reportedWeekday)
        */
        c.summaryOut = s
        c.recentField = F.summaryOut
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func fbShouldResetWeekBudget(_ c: FBContext) -> FBContext {
    var c = c

    /* 1. Upon editing the week budget */
    if
        c.recentField == F.inputWeekBudget
    {
        c.weekBudget = c.inputWeekBudget
        c.recentField = F.weekBudget
        return c
    }

    /* 2. Upon loading the week budget */
    if
        c.recentField == F.loadedWeekBudget
    {
        c.weekBudget = c.loadedWeekBudget
        c.recentField = F.weekBudget
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func gitShouldResetDidLaunch(_ c: GitContext) -> GitContext {
    var c = c

    /* 1. Only once during the first setup */
    if
        c.recentField == F.didSetup &&
        c.didLaunch == false
    {
        c.didLaunch = true
        c.recentField = F.didLaunch
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func gitShouldResetError(_ c: GitContext) -> GitContext {
    var c = c

    /* 1. Upon dst dir creation failure */
    if
        c.recentField == F.didCreateDstDir &&
        !c.didCreateDstDir
    {
        c.error = "Could not create destination directory"
        c.recentField = F.error
        return c
    }

    /* 2. Upon clone failure */
    if
        c.recentField == F.resultClone &&
        c.resultClone != 0
    {
        c.error = "Could not clone repository (libgit2 error \(c.resultClone))"
        c.recentField = F.error
        return c
    }

    /* 3. Upon pull failure */
    if
        c.recentField == F.resultPull &&
        c.resultPull != 0
    {
        c.error = "Could not pull repository (libgit2 error \(c.resultPull))"
        c.recentField = F.error
        return c
    }

    /* 4. Upon log append failure */
    if
        c.recentField == F.didAppendLogLine &&
        !c.didAppendLogLine
    {
        c.error = "Could not append to \(GIT_LOG_FILE) in the local checkout"
        c.recentField = F.error
        return c
    }

    /* 5. Upon opening the local repository directory failing */
    if
        c.recentField == F.didOpenLocalRepoDir &&
        !c.didOpenLocalRepoDir
    {
        c.error = "Could not open the local repository directory"
        c.recentField = F.error
        return c
    }

    /* 6. Upon commit failure */
    if
        c.recentField == F.resultCommit &&
        c.resultCommit != 0
    {
        c.error = "Could not commit \(c.fileName) (libgit2 error \(c.resultCommit))"
        c.recentField = F.error
        return c
    }

    /* 7. Upon push failure */
    if
        c.recentField == F.resultPush &&
        c.resultPush != 0
    {
        c.error = "Could not push repository (libgit2 error \(c.resultPush))"
        c.recentField = F.error
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func gitShouldResetWillCheckDstDir(_ c: GitContext) -> GitContext {
    var c = c

    /* 1. Upon sync */
    if
        c.recentField == F.willSync
    {
        c.willCheckDstDir = true
        c.recentField = F.willCheckDstDir
        return c
    }

    /* 2. Upon dst dir creation */
    if
        c.recentField == F.didCreateDstDir &&
        c.didCreateDstDir
    {
        c.willCheckDstDir = true
        c.recentField = F.willCheckDstDir
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func gitShouldResetWillCheckIfDstDirEmpty(_ c: GitContext) -> GitContext {
    var c = c

    /* 1. Upon having dst dir */
    if
        c.recentField == F.hasDstDir &&
        c.hasDstDir
    {
        c.willCheckIfDstDirEmpty = true
        c.recentField = F.willCheckIfDstDirEmpty
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func gitShouldResetWillClone(_ c: GitContext) -> GitContext {
    var c = c

    /* 1. If dst dir is empty */
    if
        c.recentField == F.isDstDirEmpty &&
        c.isDstDirEmpty
    {
        c.willClone = true
        c.recentField = F.willClone
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func gitShouldResetWillCreateDstDir(_ c: GitContext) -> GitContext {
    var c = c

    /* 1. Upon no dst dir */
    if
        c.recentField == F.hasDstDir &&
        !c.hasDstDir
    {
        c.willCreateDstDir = true
        c.recentField = F.willCreateDstDir
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func gitShouldResetWillPull(_ c: GitContext) -> GitContext {
    var c = c

    /* 1. After the directory check reports false */
    if
        c.recentField == F.isDstDirEmpty &&
        !c.isDstDirEmpty
    {
        c.willPull = true
        c.recentField = F.willPull
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func gitShouldResetWillResolveDstDir(_ c: GitContext) -> GitContext {
    var c = c

    /* 1. Upon launch */
    if
        c.recentField == F.didLaunch
    {
        c.willResolveDstDir = true
        c.recentField = F.willResolveDstDir
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func gitShouldResetWillSetupGit(_ c: GitContext) -> GitContext {
    var c = c

    /* 1. Upon launch */
    if
        c.recentField == F.didLaunch
    {
        c.willSetupGit = true
        c.recentField = F.willSetupGit
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func hfbShouldResetDidLaunch(_ c: HFBContext) -> HFBContext {
    var c = c

    /* 1. Only once during the first setup */
    if
        c.recentField == F.didSetup &&
        c.didLaunch == false
    {
        c.didLaunch = true
        c.recentField = F.didLaunch
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func hfbShouldResetPassword(_ c: HFBContext) -> HFBContext {
    var c = c

    /* 1. Upon editing the password */
    if
        c.recentField == F.inputPassword
    {
        c.password = c.inputPassword
        c.recentField = F.password
        return c
    }

    /* 2. Upon loading the password */
    if
        c.recentField == F.loadedPassword
    {
        c.password = c.loadedPassword
        c.recentField = F.password
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func hfbShouldResetRepository(_ c: HFBContext) -> HFBContext {
    var c = c

    /* 1. Upon editing the repository location */
    if
        c.recentField == F.inputRepository
    {
        c.repository = c.inputRepository
        c.recentField = F.repository
        return c
    }

    /* 2. Upon loading the repository location */
    if
        c.recentField == F.loadedRepository
    {
        c.repository = c.loadedRepository
        c.recentField = F.repository
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func hfbShouldResetSelectedSidebarItemId(_ c: HFBContext) -> HFBContext {
    var c = c

    /* 1. Upon launch */
    if
        c.recentField == F.didLaunch
    {
        c.selectedSidebarItemId = 0
        c.recentField = F.selectedSidebarItemId
        return c
    }

    /* 2. Upon user selection */
    if
        c.recentField == F.inputSidebarItemId
    {
        c.selectedSidebarItemId = c.inputSidebarItemId
        c.recentField = F.selectedSidebarItemId
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func hfbShouldResetSidebarItems(_ c: HFBContext) -> HFBContext {
    var c = c

    /* 1. Upon launch */
    if
        c.recentField == F.didLaunch
    {
        c.sidebarItems = HFB_SIDEBAR_ITEMS
        c.recentField = F.sidebarItems
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func hfbShouldResetSkipCertValidation(_ c: HFBContext) -> HFBContext {
    var c = c

    /* 1. Upon toggling certificate validation */
    if
        c.recentField == F.inputSkipCertValidation
    {
        c.skipCertValidation = c.inputSkipCertValidation
        c.recentField = F.skipCertValidation
        return c
    }

    /* 2. Upon loading the certificate validation setting */
    if
        c.recentField == F.loadedSkipCertValidation
    {
        c.skipCertValidation = c.loadedSkipCertValidation
        c.recentField = F.skipCertValidation
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func hfbShouldResetUsername(_ c: HFBContext) -> HFBContext {
    var c = c

    /* 1. Upon editing the username */
    if
        c.recentField == F.inputUsername
    {
        c.username = c.inputUsername
        c.recentField = F.username
        return c
    }

    /* 2. Upon loading the username */
    if
        c.recentField == F.loadedUsername
    {
        c.username = c.loadedUsername
        c.recentField = F.username
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func hfbShouldResetWillLoadRepoDetails(_ c: HFBContext) -> HFBContext {
    var c = c

    /* 1. Upon launch */
    if
        c.recentField == F.didLaunch
    {
        c.willLoadRepoDetails = true
        c.recentField = F.willLoadRepoDetails
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func fbRegisterShoulds(_ ctrl: DialectController) {
    [
        fbShouldResetDidLaunch,
        fbShouldResetLeft,
        fbShouldResetLeftPercent,
        fbShouldResetLineDayMonth,
        fbShouldResetLineWorkday,
        fbShouldResetReported,
        fbShouldResetReportedDayMonth,
        fbShouldResetReportedWeekday,
        fbShouldResetSpent,
        fbShouldResetSumBefore,
        fbShouldResetSummary,
        fbShouldResetSummaryIn,
        fbShouldResetSummaryOut,
        fbShouldResetWeekBudget,

    ].forEach { f in
        ctrl.registerFunction { c in f(c as! FBContext) }
    }
}

func gitRegisterShoulds(_ ctrl: DialectController) {
    [
        gitShouldResetDidLaunch,
        gitShouldResetError,
        gitShouldResetWillCheckDstDir,
        gitShouldResetWillCheckIfDstDirEmpty,
        gitShouldResetWillClone,
        gitShouldResetWillCreateDstDir,
        gitShouldResetWillPull,
        gitShouldResetWillResolveDstDir,
        gitShouldResetWillSetupGit,

    ].forEach { f in
        ctrl.registerFunction { c in f(c as! GitContext) }
    }
}

func hfbRegisterShoulds(_ ctrl: DialectController) {
    [
        hfbShouldResetDidLaunch,
        hfbShouldResetPassword,
        hfbShouldResetRepository,
        hfbShouldResetSelectedSidebarItemId,
        hfbShouldResetSidebarItems,
        hfbShouldResetSkipCertValidation,
        hfbShouldResetUsername,
        hfbShouldResetWillLoadRepoDetails,

    ].forEach { f in
        ctrl.registerFunction { c in f(c as! HFBContext) }
    }
}

func fbRegisterEffects(_ ctrl: DialectController) {
    let _: FBContext? = registerOneliners(ctrl, [
        F.didLaunch, { (c: FBContext) in fbLoadWeekBudget() },
        F.inputWeekBudget, { (c: FBContext) in fbSaveWeekBudget(c.inputWeekBudget) },
        F.reportedDayMonth, { (c: FBContext) in FBVM.shared!.reportedDayMonth = c.reportedDayMonth },
        F.spent, { (c: FBContext) in FBVM.shared!.spent = c.spent },
        F.sumBefore, { (c: FBContext) in FBVM.shared!.sumBefore = c.sumBefore },
        F.summary, { (c: FBContext) in FBVM.shared!.summary = c.summary },
        F.weekBudget, { (c: FBContext) in FBVM.shared!.weekBudget = c.weekBudget },

    ])
}

func gitRegisterEffects(_ ctrl: DialectController) {
    let _: GitContext? = registerOneliners(ctrl, [
        F.dstDir, { (c: GitContext) in gitbriSet(umbri.F.dstDir, dialectValueString(c.dstDir)) },
        F.error, { (c: GitContext) in gitReportError(c.error) },
        F.fileName, { (c: GitContext) in gitbriSet(umbri.F.fileName, dialectValueString(c.fileName)) },
        F.password, { (c: GitContext) in gitbriSet(umbri.F.password, dialectValueString(c.password)) },
        F.repository, { (c: GitContext) in gitbriSet(umbri.F.repository, dialectValueString(c.repository)) },
        F.skipCertValidation, { (c: GitContext) in gitbriSet(umbri.F.skipCertValidation, dialectValueBool(c.skipCertValidation)) },
        F.username, { (c: GitContext) in gitbriSet(umbri.F.username, dialectValueString(c.username)) },
        F.willAppendLogLine, { (c: GitContext) in gitAppendLogLine(c.dstDir, F.didAppendLogLine) },
        F.willCheckDstDir, { (c: GitContext) in gitCheckDstDir(c.dstDir) },
        F.willCheckIfDstDirEmpty, { (c: GitContext) in gitCheckIfDstDirEmpty(c.dstDir) },
        F.willClone, { (c: GitContext) in gitbriSet(umbri.F.willClone, dialectValueBool(true)) },
        F.willCommit, { (c: GitContext) in gitbriSet(umbri.F.willCommit, dialectValueBool(true)) },
        F.willCreateDstDir, { (c: GitContext) in gitCreateDstDir(c.dstDir) },
        F.willOpenLocalRepoDir, { (c: GitContext) in gitOpenLocalRepoDir(c.dstDir, F.didOpenLocalRepoDir) },
        F.willPull, { (c: GitContext) in gitbriSet(umbri.F.willPull, dialectValueBool(true)) },
        F.willPush, { (c: GitContext) in gitbriSet(umbri.F.willPush, dialectValueBool(true)) },
        F.willResolveDstDir, { (c: GitContext) in gitResolveDstDir() },
        F.willSetupGit, { (c: GitContext) in gitSetup() },

    ])
}

func hfbRegisterEffects(_ ctrl: DialectController) {
    let _: HFBContext? = registerOneliners(ctrl, [
        F.didClickAddLine, { (c: HFBContext) in gitSet(F.willAppendLogLine, true) },
        F.didClickCommit, { (c: HFBContext) in gitSet(F.fileName, GIT_LOG_FILE) },
        F.didClickCommit, { (c: HFBContext) in gitSet(F.willCommit, true) },
        F.didClickOpenLocalRepoDir, { (c: HFBContext) in gitSet(F.willOpenLocalRepoDir, true) },
        F.didClickPush, { (c: HFBContext) in gitSet(F.willPush, true) },
        F.didClickSave, { (c: HFBContext) in hfbSaveRepoDetails(c.repository, c.skipCertValidation, c.username, c.password) },
        F.didClickSync, { (c: HFBContext) in gitSet(F.willSync, true) },
        F.password, { (c: HFBContext) in HFBVM.shared!.password = c.password },
        F.password, { (c: HFBContext) in gitSet(F.password, c.password) },
        F.repository, { (c: HFBContext) in HFBVM.shared!.repository = c.repository },
        F.repository, { (c: HFBContext) in gitSet(F.repository, c.repository) },
        F.selectedSidebarItemId, { (c: HFBContext) in HFBVM.shared!.selectedSidebarItemId = c.selectedSidebarItemId },
        F.sidebarItems, { (c: HFBContext) in HFBVM.shared!.sidebarItems = c.sidebarItems },
        F.skipCertValidation, { (c: HFBContext) in HFBVM.shared!.skipCertValidation = c.skipCertValidation },
        F.skipCertValidation, { (c: HFBContext) in gitSet(F.skipCertValidation, c.skipCertValidation) },
        F.username, { (c: HFBContext) in HFBVM.shared!.username = c.username },
        F.username, { (c: HFBContext) in gitSet(F.username, c.username) },
        F.willLoadRepoDetails, { (c: HFBContext) in hfbLoadRepoDetails() },

    ])
}
