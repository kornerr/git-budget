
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
    public static let didClick = "didClick"
    public static let didClickDeleteLocalRepoDir = "didClickDeleteLocalRepoDir"
    public static let didClickOpenLocalRepoDir = "didClickOpenLocalRepoDir"
    public static let didConfirmDeleteLocalRepoDir = "didConfirmDeleteLocalRepoDir"
    public static let didCreateDstDir = "didCreateDstDir"
    public static let didDeleteLocalRepoDir = "didDeleteLocalRepoDir"
    public static let didLaunch = "didLaunch"
    public static let didOpenLocalRepoDir = "didOpenLocalRepoDir"
    public static let didSaveSpents = "didSaveSpents"
    public static let didSetup = "didSetup"
    public static let didSyncLocal = "didSyncLocal"
    public static let didSyncRemote = "didSyncRemote"
    public static let didTick = "didTick"
    public static let dstDir = "dstDir"
    public static let dt = "dt"
    public static let error = "error"
    public static let fileName = "fileName"
    public static let hasDstDir = "hasDstDir"
    public static let hint = "hint"
    public static let iconName = "iconName"
    public static let inputPassword = "inputPassword"
    public static let inputReportedDayMonth = "inputReportedDayMonth"
    public static let inputRepository = "inputRepository"
    public static let inputSidebarItemId = "inputSidebarItemId"
    public static let inputSkipCertValidation = "inputSkipCertValidation"
    public static let inputSpent = "inputSpent"
    public static let inputUsername = "inputUsername"
    public static let inputWeekBudget = "inputWeekBudget"
    public static let isDstDirEmpty = "isDstDirEmpty"
    public static let isLoading = "isLoading"
    public static let loadedPassword = "loadedPassword"
    public static let loadedRepository = "loadedRepository"
    public static let loadedSkipCertValidation = "loadedSkipCertValidation"
    public static let loadedSpents = "loadedSpents"
    public static let loadedUsername = "loadedUsername"
    public static let loadedWeekBudget = "loadedWeekBudget"
    public static let password = "password"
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
    public static let spents = "spents"
    public static let summary = "summary"
    public static let summaryIn = "summaryIn"
    public static let timeout = "timeout"
    public static let title = "title"
    public static let titleQueue = "titleQueue"
    public static let uniqueSpent = "uniqueSpent"
    public static let username = "username"
    public static let weekBudget = "weekBudget"
    public static let weeklyBudget = "weeklyBudget"
    public static let willCheckDstDir = "willCheckDstDir"
    public static let willCheckIfDstDirEmpty = "willCheckIfDstDirEmpty"
    public static let willClone = "willClone"
    public static let willCommit = "willCommit"
    public static let willCreateDstDir = "willCreateDstDir"
    public static let willDeleteLocalRepoDir = "willDeleteLocalRepoDir"
    public static let willLoadRepoDetails = "willLoadRepoDetails"
    public static let willLoadSpents = "willLoadSpents"
    public static let willOpenLocalRepoDir = "willOpenLocalRepoDir"
    public static let willPull = "willPull"
    public static let willPush = "willPush"
    public static let willResolveDstDir = "willResolveDstDir"
    public static let willSaveRepositorySettings = "willSaveRepositorySettings"
    public static let willSetupGit = "willSetupGit"
    public static let willStop = "willStop"
    public static let willSync = "willSync"
    public static let willTeardown = "willTeardown"

}
public struct FBSpent {
    public var dt = String()
    public var spent = Float()

}


public struct SummaryIn {
    public var reportedDayMonth = String()
    public var reportedTimestamp = Int()
    public var reportedWeekday = Int()
    public var spent = Float()
    public var spents = [FBSpent]()
    public var weeklyBudget = Float()

}


public struct FBContext: DialectContext {
    public var didLaunch = Bool()
    public var didSaveSpents = Bool()
    public var didSetup = Bool()
    public var fileName = String()
    public var inputReportedDayMonth = String()
    public var inputSpent = String()
    public var inputWeekBudget = String()
    public var loadedSpents = [FBSpent]()
    public var loadedWeekBudget = String()
    public var reportedDayMonth = String()
    public var reportedTimestamp = Int()
    public var spent = String()
    public var spents = [String: FBSpent]()
    public var summary = String()
    public var summaryIn = SummaryIn()
    public var uniqueSpent = String()
    public var weekBudget = String()
    public var willCommit = Bool()
    public var willLoadSpents = Bool()

    public var recentField = ""

    public func field<T>(_ name: String) -> T {
        if (name == "didLaunch") {
            return didLaunch as! T
        }
        else if (name == "didSaveSpents") {
            return didSaveSpents as! T
        }
        else if (name == "didSetup") {
            return didSetup as! T
        }
        else if (name == "fileName") {
            return fileName as! T
        }
        else if (name == "inputReportedDayMonth") {
            return inputReportedDayMonth as! T
        }
        else if (name == "inputSpent") {
            return inputSpent as! T
        }
        else if (name == "inputWeekBudget") {
            return inputWeekBudget as! T
        }
        else if (name == "loadedSpents") {
            return loadedSpents as! T
        }
        else if (name == "loadedWeekBudget") {
            return loadedWeekBudget as! T
        }
        else if (name == "reportedDayMonth") {
            return reportedDayMonth as! T
        }
        else if (name == "reportedTimestamp") {
            return reportedTimestamp as! T
        }
        else if (name == "spent") {
            return spent as! T
        }
        else if (name == "spents") {
            return spents as! T
        }
        else if (name == "summary") {
            return summary as! T
        }
        else if (name == "summaryIn") {
            return summaryIn as! T
        }
        else if (name == "uniqueSpent") {
            return uniqueSpent as! T
        }
        else if (name == "weekBudget") {
            return weekBudget as! T
        }
        else if (name == "willCommit") {
            return willCommit as! T
        }
        else if (name == "willLoadSpents") {
            return willLoadSpents as! T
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
        else if (name == "didSaveSpents") {
            didSaveSpents = value as! Bool
        }
        else if (name == "didSetup") {
            didSetup = value as! Bool
        }
        else if (name == "fileName") {
            fileName = value as! String
        }
        else if (name == "inputReportedDayMonth") {
            inputReportedDayMonth = value as! String
        }
        else if (name == "inputSpent") {
            inputSpent = value as! String
        }
        else if (name == "inputWeekBudget") {
            inputWeekBudget = value as! String
        }
        else if (name == "loadedSpents") {
            loadedSpents = value as! [FBSpent]
        }
        else if (name == "loadedWeekBudget") {
            loadedWeekBudget = value as! String
        }
        else if (name == "reportedDayMonth") {
            reportedDayMonth = value as! String
        }
        else if (name == "reportedTimestamp") {
            reportedTimestamp = value as! Int
        }
        else if (name == "spent") {
            spent = value as! String
        }
        else if (name == "spents") {
            spents = value as! [String: FBSpent]
        }
        else if (name == "summary") {
            summary = value as! String
        }
        else if (name == "summaryIn") {
            summaryIn = value as! SummaryIn
        }
        else if (name == "uniqueSpent") {
            uniqueSpent = value as! String
        }
        else if (name == "weekBudget") {
            weekBudget = value as! String
        }
        else if (name == "willCommit") {
            willCommit = value as! Bool
        }
        else if (name == "willLoadSpents") {
            willLoadSpents = value as! Bool
        }

    }
}

public struct GitContext: DialectContext {
    public var didCreateDstDir = Bool()
    public var didDeleteLocalRepoDir = Bool()
    public var didLaunch = Bool()
    public var didOpenLocalRepoDir = Bool()
    public var didSetup = Bool()
    public var didSyncLocal = Bool()
    public var didSyncRemote = Bool()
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
    public var willCheckDstDir = Bool()
    public var willCheckIfDstDirEmpty = Bool()
    public var willClone = Bool()
    public var willCommit = Bool()
    public var willCreateDstDir = Bool()
    public var willDeleteLocalRepoDir = Bool()
    public var willOpenLocalRepoDir = Bool()
    public var willPull = Bool()
    public var willPush = Bool()
    public var willResolveDstDir = Bool()
    public var willSetupGit = Bool()
    public var willSync = Bool()

    public var recentField = ""

    public func field<T>(_ name: String) -> T {
        if (name == "didCreateDstDir") {
            return didCreateDstDir as! T
        }
        else if (name == "didDeleteLocalRepoDir") {
            return didDeleteLocalRepoDir as! T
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
        else if (name == "didSyncLocal") {
            return didSyncLocal as! T
        }
        else if (name == "didSyncRemote") {
            return didSyncRemote as! T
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
        else if (name == "willDeleteLocalRepoDir") {
            return willDeleteLocalRepoDir as! T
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
        if (name == "didCreateDstDir") {
            didCreateDstDir = value as! Bool
        }
        else if (name == "didDeleteLocalRepoDir") {
            didDeleteLocalRepoDir = value as! Bool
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
        else if (name == "didSyncLocal") {
            didSyncLocal = value as! Bool
        }
        else if (name == "didSyncRemote") {
            didSyncRemote = value as! Bool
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
        else if (name == "willDeleteLocalRepoDir") {
            willDeleteLocalRepoDir = value as! Bool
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

public struct HSContext: DialectContext {
    public var didClickDeleteLocalRepoDir = Bool()
    public var didClickOpenLocalRepoDir = Bool()
    public var didConfirmDeleteLocalRepoDir = Bool()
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
    public var willSaveRepositorySettings = Bool()

    public var recentField = ""

    public func field<T>(_ name: String) -> T {
        if (name == "didClickDeleteLocalRepoDir") {
            return didClickDeleteLocalRepoDir as! T
        }
        else if (name == "didClickOpenLocalRepoDir") {
            return didClickOpenLocalRepoDir as! T
        }
        else if (name == "didConfirmDeleteLocalRepoDir") {
            return didConfirmDeleteLocalRepoDir as! T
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
        else if (name == "willSaveRepositorySettings") {
            return willSaveRepositorySettings as! T
        }

        return "unknown-field-name" as! T
    }

    public mutating func setField(
        _ name: String,
        _ value: Any
    ) {
        if (name == "didClickDeleteLocalRepoDir") {
            didClickDeleteLocalRepoDir = value as! Bool
        }
        else if (name == "didClickOpenLocalRepoDir") {
            didClickOpenLocalRepoDir = value as! Bool
        }
        else if (name == "didConfirmDeleteLocalRepoDir") {
            didConfirmDeleteLocalRepoDir = value as! Bool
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
        else if (name == "willSaveRepositorySettings") {
            willSaveRepositorySettings = value as! Bool
        }

    }
}

public struct SyncContext: DialectContext {
    public var didClick = Bool()
    public var didLaunch = Bool()
    public var didSetup = Bool()
    public var didSyncLocal = Bool()
    public var didSyncRemote = Bool()
    public var didTick = Bool()
    public var hint = String()
    public var iconName = String()
    public var isLoading = Bool()
    public var timeout = Int()
    public var title = String()
    public var titleQueue = [String]()
    public var willClone = Bool()
    public var willCommit = Bool()
    public var willPull = Bool()
    public var willPush = Bool()
    public var willStop = Bool()
    public var willTeardown = Bool()

    public var recentField = ""

    public func field<T>(_ name: String) -> T {
        if (name == "didClick") {
            return didClick as! T
        }
        else if (name == "didLaunch") {
            return didLaunch as! T
        }
        else if (name == "didSetup") {
            return didSetup as! T
        }
        else if (name == "didSyncLocal") {
            return didSyncLocal as! T
        }
        else if (name == "didSyncRemote") {
            return didSyncRemote as! T
        }
        else if (name == "didTick") {
            return didTick as! T
        }
        else if (name == "hint") {
            return hint as! T
        }
        else if (name == "iconName") {
            return iconName as! T
        }
        else if (name == "isLoading") {
            return isLoading as! T
        }
        else if (name == "timeout") {
            return timeout as! T
        }
        else if (name == "title") {
            return title as! T
        }
        else if (name == "titleQueue") {
            return titleQueue as! T
        }
        else if (name == "willClone") {
            return willClone as! T
        }
        else if (name == "willCommit") {
            return willCommit as! T
        }
        else if (name == "willPull") {
            return willPull as! T
        }
        else if (name == "willPush") {
            return willPush as! T
        }
        else if (name == "willStop") {
            return willStop as! T
        }
        else if (name == "willTeardown") {
            return willTeardown as! T
        }

        return "unknown-field-name" as! T
    }

    public mutating func setField(
        _ name: String,
        _ value: Any
    ) {
        if (name == "didClick") {
            didClick = value as! Bool
        }
        else if (name == "didLaunch") {
            didLaunch = value as! Bool
        }
        else if (name == "didSetup") {
            didSetup = value as! Bool
        }
        else if (name == "didSyncLocal") {
            didSyncLocal = value as! Bool
        }
        else if (name == "didSyncRemote") {
            didSyncRemote = value as! Bool
        }
        else if (name == "didTick") {
            didTick = value as! Bool
        }
        else if (name == "hint") {
            hint = value as! String
        }
        else if (name == "iconName") {
            iconName = value as! String
        }
        else if (name == "isLoading") {
            isLoading = value as! Bool
        }
        else if (name == "timeout") {
            timeout = value as! Int
        }
        else if (name == "title") {
            title = value as! String
        }
        else if (name == "titleQueue") {
            titleQueue = value as! [String]
        }
        else if (name == "willClone") {
            willClone = value as! Bool
        }
        else if (name == "willCommit") {
            willCommit = value as! Bool
        }
        else if (name == "willPull") {
            willPull = value as! Bool
        }
        else if (name == "willPush") {
            willPush = value as! Bool
        }
        else if (name == "willStop") {
            willStop = value as! Bool
        }
        else if (name == "willTeardown") {
            willTeardown = value as! Bool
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

public func hsSet(
    _ key: String,
    _ value: Any
) {
    HSComponent.singleton!.ctrl.set(key, value)
}

public func syncSet(
    _ key: String,
    _ value: Any
) {
    SyncComponent.singleton!.ctrl.set(key, value)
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

func fbShouldResetReportedDayMonth(_ c: FBContext) -> FBContext {
    var c = c

    /* 1. Upon launching */
    if
        c.recentField == F.didLaunch
    {
        c.reportedDayMonth = fbDayMonth(fbYesterday())
        c.recentField = F.reportedDayMonth
        return c
    }

    /* 2. Upon editing the day and month */
    if
        c.recentField == F.inputReportedDayMonth
    {
        c.reportedDayMonth = c.inputReportedDayMonth
        c.recentField = F.reportedDayMonth
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func fbShouldResetReportedTimestamp(_ c: FBContext) -> FBContext {
    var c = c

    /* 1. Upon day-month change */
    if
        c.recentField == F.reportedDayMonth
    {
        c.reportedTimestamp = fbDayMonthToTimestamp(c.reportedDayMonth)
        c.recentField = F.reportedTimestamp
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func fbShouldResetSpent(_ c: FBContext) -> FBContext {
    var c = c

    /* 1. Upon editing the spent amount */
    if
        c.recentField == F.inputSpent
    {
        c.spent = c.inputSpent
        c.recentField = F.spent
        return c
    }

    /* 2. Upon loading spending for the reported day */
    if
        c.recentField == F.spents,
        fbDaySpent(c.spents, c.reportedTimestamp) != -1
    {
        let amount = fbDaySpent(c.spents, c.reportedTimestamp)
        c.spent = fbString(amount)
        c.recentField = F.spent
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func fbShouldResetSpents(_ c: FBContext) -> FBContext {
    var c = c

    /* 1. Upon loaded spents */
    if
        c.recentField == F.loadedSpents
    {
        c.spents = fbSpentsMap(c.loadedSpents)
        c.recentField = F.spents
        return c
    }

    /* 2. Upon unique spent change */
    if
        c.recentField == F.uniqueSpent
    {
        var f = FBSpent()
        f.dt = fbYearMonthDay(c.reportedTimestamp)
        f.spent = fbNumber(c.uniqueSpent)
        c.spents[f.dt] = f
        c.recentField = F.spents
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func fbShouldResetSummary(_ c: FBContext) -> FBContext {
    var c = c

    /* 1. Upon summary-in change */
    if
        c.recentField == F.summaryIn
    {
        c.summary = fbSummary(
            fbLineDayMonth(c.summaryIn),
            fbLineWeekend(c.summaryIn),
            fbLineWorkday(c.summaryIn)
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
            c.recentField == F.reportedTimestamp &&
            c.reportedTimestamp != -1
        ) ||
        c.recentField == F.spent ||
        c.recentField == F.spents ||
        c.recentField == F.weekBudget
    {
        var i = SummaryIn()
        i.reportedDayMonth = c.reportedDayMonth
        i.reportedTimestamp = c.reportedTimestamp
        i.reportedWeekday = fbWeekday(i.reportedTimestamp)
        i.spent = fbNumber(c.spent)
        i.spents = fbWeekSpents(c.spents, i.reportedTimestamp, i.reportedWeekday)
        i.weeklyBudget = fbNumber(c.weekBudget)
        c.summaryIn = i
        c.recentField = F.summaryIn
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func fbShouldResetUniqueSpent(_ c: FBContext) -> FBContext {
    var c = c

    /* 1. Upon changing spent to a different value */
    if
        c.recentField == F.spent &&
        c.uniqueSpent != c.spent
    {
        c.uniqueSpent = c.spent
        c.recentField = F.uniqueSpent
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

func fbShouldResetWillLoadSpents(_ c: FBContext) -> FBContext {
    var c = c

    /* 1. Upon saving spents or file name assignment */
    if
        (
            c.recentField == F.didSaveSpents &&
            c.didSaveSpents
        ) ||
        c.recentField == F.fileName
    {
        c.willLoadSpents = true
        c.recentField = F.willLoadSpents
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

func gitShouldResetDidSyncLocal(_ c: GitContext) -> GitContext {
    var c = c

    /* 1. After clone completes */
    if
        c.recentField == F.resultClone
    {
        c.didSyncLocal = c.resultClone == 0
        c.recentField = F.didSyncLocal
        return c
    }

    /* 2. After pull completes */
    if
        c.recentField == F.resultPull
    {
        c.didSyncLocal = c.resultPull == 0
        c.recentField = F.didSyncLocal
        return c
    }

    /* 3. Upon dst dir creation failure */
    if
        c.recentField == F.didCreateDstDir &&
        !c.didCreateDstDir
    {
        c.didSyncLocal = false
        c.recentField = F.didSyncLocal
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func gitShouldResetDidSyncRemote(_ c: GitContext) -> GitContext {
    var c = c

    /* 1. After push completes */
    if
        c.recentField == F.resultPush
    {
        c.didSyncRemote = c.resultPush == 0
        c.recentField = F.didSyncRemote
        return c
    }

    /* 2. Upon commit failure */
    if
        c.recentField == F.resultCommit &&
        c.resultCommit != 0
    {
        c.didSyncRemote = false
        c.recentField = F.didSyncRemote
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

    /* 4. Upon opening the local repository directory failing */
    if
        c.recentField == F.didOpenLocalRepoDir &&
        !c.didOpenLocalRepoDir
    {
        c.error = "Could not open the local repository directory"
        c.recentField = F.error
        return c
    }

    /* 5. Upon commit failure */
    if
        c.recentField == F.resultCommit &&
        c.resultCommit != 0
    {
        c.error = "Could not commit \(c.fileName) (libgit2 error \(c.resultCommit))"
        c.recentField = F.error
        return c
    }

    /* 6. Upon push failure */
    if
        c.recentField == F.resultPush &&
        c.resultPush != 0
    {
        c.error = "Could not push repository (libgit2 error \(c.resultPush))"
        c.recentField = F.error
        return c
    }

    /* 7. Upon local repository deletion failure */
    if
        c.recentField == F.didDeleteLocalRepoDir &&
        !c.didDeleteLocalRepoDir
    {
        c.error = "Could not delete the local repository directory"
        c.recentField = F.error
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func gitShouldResetFileName(_ c: GitContext) -> GitContext {
    var c = c

    /* 1. Upon launch */
    if
        c.recentField == F.didLaunch
    {
        c.fileName = FB_FILE
        c.recentField = F.fileName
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

func gitShouldResetWillCommit(_ c: GitContext) -> GitContext {
    var c = c

    /* 1. Upon successful local sync */
    if
        c.recentField == F.didSyncLocal &&
        c.didSyncLocal
    {
        c.willCommit = true
        c.recentField = F.willCommit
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

func gitShouldResetWillPush(_ c: GitContext) -> GitContext {
    var c = c

    /* 1. Upon successful commit */
    if
        c.recentField == F.resultCommit &&
        c.resultCommit == 0
    {
        c.willPush = true
        c.recentField = F.willPush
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

func hsShouldResetDidLaunch(_ c: HSContext) -> HSContext {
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

func hsShouldResetPassword(_ c: HSContext) -> HSContext {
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

func hsShouldResetRepository(_ c: HSContext) -> HSContext {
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

func hsShouldResetSelectedSidebarItemId(_ c: HSContext) -> HSContext {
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

func hsShouldResetSidebarItems(_ c: HSContext) -> HSContext {
    var c = c

    /* 1. Upon launch */
    if
        c.recentField == F.didLaunch
    {
        c.sidebarItems = HS_SIDEBAR_ITEMS
        c.recentField = F.sidebarItems
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func hsShouldResetSkipCertValidation(_ c: HSContext) -> HSContext {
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

func hsShouldResetUsername(_ c: HSContext) -> HSContext {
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

func hsShouldResetWillLoadRepoDetails(_ c: HSContext) -> HSContext {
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

func hsShouldResetWillSaveRepositorySettings(_ c: HSContext) -> HSContext {
    var c = c

    /* 1. Upon editing any repository setting */
    if
        c.recentField == F.inputPassword ||
        c.recentField == F.inputRepository ||
        c.recentField == F.inputSkipCertValidation ||
        c.recentField == F.inputUsername
    {
        c.willSaveRepositorySettings = true
        c.recentField = F.willSaveRepositorySettings
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func syncShouldResetDidLaunch(_ c: SyncContext) -> SyncContext {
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

func syncShouldResetHint(_ c: SyncContext) -> SyncContext {
    var c = c

    /* 1. Upon launch */
    if
        c.recentField == F.didLaunch
    {
        c.hint = "Sync"
        c.recentField = F.hint
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func syncShouldResetIconName(_ c: SyncContext) -> SyncContext {
    var c = c

    /* 1. Upon launch */
    if
        c.recentField == F.didLaunch
    {
        c.iconName = "SyncIcon"
        c.recentField = F.iconName
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func syncShouldResetIsLoading(_ c: SyncContext) -> SyncContext {
    var c = c

    /* 1. Upon click */
    if
        c.recentField == F.didClick
    {
        c.isLoading = true
        c.recentField = F.isLoading
        return c
    }

    /* 2. Upon titleQueue depletion */
    if
        c.recentField == F.titleQueue &&
        c.titleQueue.isEmpty
    {
        c.isLoading = false
        c.recentField = F.isLoading
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func syncShouldResetTimeout(_ c: SyncContext) -> SyncContext {
    var c = c

    /* 1. Upon click */
    if
        c.recentField == F.didClick &&
        c.timeout == 0
    {
        c.timeout = 1000
        c.recentField = F.timeout
        return c
    }

    /* 2. Upon titleQueue depletion */
    if
        c.recentField == F.titleQueue &&
        c.titleQueue.isEmpty
    {
        c.timeout = 0
        c.recentField = F.timeout
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func syncShouldResetTitle(_ c: SyncContext) -> SyncContext {
    var c = c

    /* 1. Upon titleQueue change */
    if
        c.recentField == F.titleQueue &&
        !c.titleQueue.isEmpty
    {
        c.title = c.titleQueue[0]
        c.recentField = F.title
        return c
    }

    /* 2. Upon depletion of titleQueue */
    if
        c.recentField == F.titleQueue &&
        c.titleQueue.isEmpty
    {
        c.title = "Synchronize"
        c.recentField = F.title
        return c
    }

    /* 3. Upon launch */
    if
        c.recentField == F.didLaunch
    {
        c.title = "Synchronize"
        c.recentField = F.title
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func syncShouldResetTitleQueue(_ c: SyncContext) -> SyncContext {
    var c = c

    /* 1. Upon clone */
    if
        c.recentField == F.willClone
    {
        c.titleQueue.append("Clone")
        c.recentField = F.titleQueue
        return c
    }

    /* 2. Upon pull */
    if
        c.recentField == F.willPull
    {
        c.titleQueue.append("Pull")
        c.recentField = F.titleQueue
        return c
    }

    /* 3. Upon commit */
    if
        c.recentField == F.willCommit
    {
        c.titleQueue.append("Commit")
        c.recentField = F.titleQueue
        return c
    }

    /* 4. Upon push */
    if
        c.recentField == F.willPush
    {
        c.titleQueue.append("Push")
        c.recentField = F.titleQueue
        return c
    }

    /* 5. Upon successful remote sync */
    if
        c.recentField == F.didSyncRemote &&
        c.didSyncRemote
    {
        c.titleQueue.append("Success")
        c.recentField = F.titleQueue
        return c
    }

    /* 6. Upon failed local sync */
    if
        c.recentField == F.didSyncLocal &&
        !c.didSyncLocal
    {
        c.titleQueue.append("Error")
        c.recentField = F.titleQueue
        return c
    }

    /* 7. Upon failed remote sync */
    if
        c.recentField == F.didSyncRemote &&
        !c.didSyncRemote
    {
        c.titleQueue.append("Error")
        c.recentField = F.titleQueue
        return c
    }

    /* 8. Upon timer tick remove except for the last one */
    if
        c.recentField == F.didTick &&
        c.titleQueue.count > 1
    {
        c.titleQueue.removeFirst()
        c.recentField = F.titleQueue
        return c
    }

    /* 9. Upon timer tick remove the last one if it's EOF */
    if
        c.recentField == F.didTick &&
        c.titleQueue.count == 1 &&
        c.willStop
    {
        c.titleQueue = []
        c.recentField = F.titleQueue
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func syncShouldResetWillStop(_ c: SyncContext) -> SyncContext {
    var c = c

    /* 1. Upon remote sync completion */
    if
        c.recentField == F.didSyncRemote
    {
        c.willStop = true
        c.recentField = F.willStop
        return c
    }

    /* 2. Upon failed local sync */
    if
        c.recentField == F.didSyncLocal &&
        !c.didSyncLocal
    {
        c.willStop = true
        c.recentField = F.willStop
        return c
    }

    /* 3. Upon click */
    if
        c.recentField == F.didClick
    {
        c.willStop = false
        c.recentField = F.willStop
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func fbRegisterShoulds(_ ctrl: DialectController) {
    [
        fbShouldResetDidLaunch,
        fbShouldResetReportedDayMonth,
        fbShouldResetReportedTimestamp,
        fbShouldResetSpent,
        fbShouldResetSpents,
        fbShouldResetSummary,
        fbShouldResetSummaryIn,
        fbShouldResetUniqueSpent,
        fbShouldResetWeekBudget,
        fbShouldResetWillLoadSpents,

    ].forEach { f in
        ctrl.registerFunction { c in f(c as! FBContext) }
    }
}

func gitRegisterShoulds(_ ctrl: DialectController) {
    [
        gitShouldResetDidLaunch,
        gitShouldResetDidSyncLocal,
        gitShouldResetDidSyncRemote,
        gitShouldResetError,
        gitShouldResetFileName,
        gitShouldResetWillCheckDstDir,
        gitShouldResetWillCheckIfDstDirEmpty,
        gitShouldResetWillClone,
        gitShouldResetWillCommit,
        gitShouldResetWillCreateDstDir,
        gitShouldResetWillPull,
        gitShouldResetWillPush,
        gitShouldResetWillResolveDstDir,
        gitShouldResetWillSetupGit,

    ].forEach { f in
        ctrl.registerFunction { c in f(c as! GitContext) }
    }
}

func hsRegisterShoulds(_ ctrl: DialectController) {
    [
        hsShouldResetDidLaunch,
        hsShouldResetPassword,
        hsShouldResetRepository,
        hsShouldResetSelectedSidebarItemId,
        hsShouldResetSidebarItems,
        hsShouldResetSkipCertValidation,
        hsShouldResetUsername,
        hsShouldResetWillLoadRepoDetails,
        hsShouldResetWillSaveRepositorySettings,

    ].forEach { f in
        ctrl.registerFunction { c in f(c as! HSContext) }
    }
}

func syncRegisterShoulds(_ ctrl: DialectController) {
    [
        syncShouldResetDidLaunch,
        syncShouldResetHint,
        syncShouldResetIconName,
        syncShouldResetIsLoading,
        syncShouldResetTimeout,
        syncShouldResetTitle,
        syncShouldResetTitleQueue,
        syncShouldResetWillStop,

    ].forEach { f in
        ctrl.registerFunction { c in f(c as! SyncContext) }
    }
}

func fbRegisterEffects(_ ctrl: DialectController) {
    let _: FBContext? = registerOneliners(ctrl, [
        F.didLaunch, { (c: FBContext) in fbLoadWeekBudget() },
        F.didLaunch, { (c: FBContext) in fbSet(F.fileName, FB_FILE) },
        F.inputWeekBudget, { (c: FBContext) in fbSaveWeekBudget(c.inputWeekBudget) },
        F.reportedDayMonth, { (c: FBContext) in fbVM().reportedDayMonth = c.reportedDayMonth },
        F.spent, { (c: FBContext) in fbVM().spent = c.spent },
        F.summary, { (c: FBContext) in fbVM().summary = c.summary },
        F.weekBudget, { (c: FBContext) in fbVM().weekBudget = c.weekBudget },
        F.willCommit, { (c: FBContext) in fbSaveSpents(c.fileName, c.loadedSpents, c.spents) },
        F.willLoadSpents, { (c: FBContext) in fbLoadSpents(c.fileName) },

    ])
}

func gitRegisterEffects(_ ctrl: DialectController) {
    let _: GitContext? = registerOneliners(ctrl, [
        F.didSyncLocal, { (c: GitContext) in syncSet(F.didSyncLocal, c.didSyncLocal) },
        F.didSyncRemote, { (c: GitContext) in syncSet(F.didSyncRemote, c.didSyncRemote) },
        F.dstDir, { (c: GitContext) in gitEnqueue(gitVM(), umbri.F.dstDir, c.dstDir) },
        F.error, { (c: GitContext) in gitReportError(c.error) },
        F.fileName, { (c: GitContext) in gitEnqueue(gitVM(), umbri.F.fileName, c.fileName) },
        F.password, { (c: GitContext) in gitEnqueue(gitVM(), umbri.F.password, c.password) },
        F.repository, { (c: GitContext) in gitEnqueue(gitVM(), umbri.F.repository, c.repository) },
        F.skipCertValidation, { (c: GitContext) in gitEnqueue(gitVM(), umbri.F.skipCertValidation, c.skipCertValidation) },
        F.username, { (c: GitContext) in gitEnqueue(gitVM(), umbri.F.username, c.username) },
        F.willCheckDstDir, { (c: GitContext) in gitCheckDstDir(c.dstDir) },
        F.willCheckIfDstDirEmpty, { (c: GitContext) in gitCheckIfDstDirEmpty(c.dstDir) },
        F.willClone, { (c: GitContext) in gitEnqueue(gitVM(), umbri.F.willClone, true) },
        F.willClone, { (c: GitContext) in syncSet(F.willClone, true) },
        F.willCommit, { (c: GitContext) in fbSet(F.willCommit, true) },
        F.willCommit, { (c: GitContext) in gitEnqueue(gitVM(), umbri.F.willCommit, true) },
        F.willCommit, { (c: GitContext) in syncSet(F.willCommit, true) },
        F.willCreateDstDir, { (c: GitContext) in gitCreateDstDir(c.dstDir) },
        F.willDeleteLocalRepoDir, { (c: GitContext) in gitDeleteDstDir(c.dstDir, F.didDeleteLocalRepoDir) },
        F.willOpenLocalRepoDir, { (c: GitContext) in gitOpenLocalRepoDir(c.dstDir, F.didOpenLocalRepoDir) },
        F.willPull, { (c: GitContext) in gitEnqueue(gitVM(), umbri.F.willPull, true) },
        F.willPull, { (c: GitContext) in syncSet(F.willPull, true) },
        F.willPush, { (c: GitContext) in gitEnqueue(gitVM(), umbri.F.willPush, true) },
        F.willPush, { (c: GitContext) in syncSet(F.willPush, true) },
        F.willResolveDstDir, { (c: GitContext) in gitResolveDstDir() },
        F.willSetupGit, { (c: GitContext) in gitEnqueue(gitVM(), umbri.F.didSetup, true) },

    ])
}

func hsRegisterEffects(_ ctrl: DialectController) {
    let _: HSContext? = registerOneliners(ctrl, [
        F.didClickDeleteLocalRepoDir, { (c: HSContext) in hsConfirmDeleteLocalRepoDir() },
        F.didClickOpenLocalRepoDir, { (c: HSContext) in gitSet(F.willOpenLocalRepoDir, true) },
        F.didConfirmDeleteLocalRepoDir, { (c: HSContext) in gitSet(F.willDeleteLocalRepoDir, true) },
        F.password, { (c: HSContext) in gitSet(F.password, c.password) },
        F.password, { (c: HSContext) in hsVM().password = c.password },
        F.repository, { (c: HSContext) in gitSet(F.repository, c.repository) },
        F.repository, { (c: HSContext) in hsVM().repository = c.repository },
        F.selectedSidebarItemId, { (c: HSContext) in hsVM().selectedSidebarItemId = c.selectedSidebarItemId },
        F.sidebarItems, { (c: HSContext) in hsVM().sidebarItems = c.sidebarItems },
        F.skipCertValidation, { (c: HSContext) in gitSet(F.skipCertValidation, c.skipCertValidation) },
        F.skipCertValidation, { (c: HSContext) in hsVM().skipCertValidation = c.skipCertValidation },
        F.username, { (c: HSContext) in gitSet(F.username, c.username) },
        F.username, { (c: HSContext) in hsVM().username = c.username },
        F.willLoadRepoDetails, { (c: HSContext) in hsLoadRepoDetails() },
        F.willSaveRepositorySettings, { (c: HSContext) in hsSaveRepoDetails(c.repository, c.skipCertValidation, c.username, c.password) },

    ])
}

func syncRegisterEffects(_ ctrl: DialectController) {
    let _: SyncContext? = registerOneliners(ctrl, [
        F.didClick, { (c: SyncContext) in gitSet(F.willSync, true) },
        F.didLaunch, { (c: SyncContext) in syncTimerSetup(syncVM()) },
        F.hint, { (c: SyncContext) in syncVM().hint = c.hint },
        F.iconName, { (c: SyncContext) in syncVM().iconName = c.iconName },
        F.isLoading, { (c: SyncContext) in syncVM().isLoading = c.isLoading },
        F.timeout, { (c: SyncContext) in syncTimerReset(syncVM(), c.timeout) },
        F.title, { (c: SyncContext) in syncVM().title = c.title },
        F.willTeardown, { (c: SyncContext) in syncTimerTeardown(syncVM()) },

    ])
}
