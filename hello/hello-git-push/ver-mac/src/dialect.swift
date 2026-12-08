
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
    public static let didClickSave = "didClickSave"
    public static let didClickSync = "didClickSync"
    public static let didCreateDstDir = "didCreateDstDir"
    public static let didLaunch = "didLaunch"
    public static let didSetup = "didSetup"
    public static let dstDir = "dstDir"
    public static let error = "error"
    public static let fileContents = "fileContents"
    public static let fileName = "fileName"
    public static let hasDstDir = "hasDstDir"
    public static let inputFileContents = "inputFileContents"
    public static let inputFileName = "inputFileName"
    public static let inputPassword = "inputPassword"
    public static let inputRepository = "inputRepository"
    public static let inputSidebarItemId = "inputSidebarItemId"
    public static let inputSkipCertValidation = "inputSkipCertValidation"
    public static let inputUsername = "inputUsername"
    public static let isDstDirEmpty = "isDstDirEmpty"
    public static let loadedPassword = "loadedPassword"
    public static let loadedRepository = "loadedRepository"
    public static let loadedSkipCertValidation = "loadedSkipCertValidation"
    public static let loadedUsername = "loadedUsername"
    public static let password = "password"
    public static let repository = "repository"
    public static let resultClone = "resultClone"
    public static let resultPull = "resultPull"
    public static let selectedSidebarItemId = "selectedSidebarItemId"
    public static let sidebarItems = "sidebarItems"
    public static let skipCertValidation = "skipCertValidation"
    public static let username = "username"
    public static let willCheckDstDir = "willCheckDstDir"
    public static let willCheckIfDstDirEmpty = "willCheckIfDstDirEmpty"
    public static let willClone = "willClone"
    public static let willCreateDstDir = "willCreateDstDir"
    public static let willLoadRepoDetails = "willLoadRepoDetails"
    public static let willPull = "willPull"
    public static let willResolveDstDir = "willResolveDstDir"
    public static let willSetupGit = "willSetupGit"
    public static let willSync = "willSync"

}
public struct GitContext: DialectContext {
    public var didCreateDstDir = Bool()
    public var didLaunch = Bool()
    public var didSetup = Bool()
    public var dstDir = String()
    public var error = String()
    public var hasDstDir = Bool()
    public var isDstDirEmpty = Bool()
    public var password = String()
    public var repository = String()
    public var resultClone = Int()
    public var resultPull = Int()
    public var skipCertValidation = Bool()
    public var username = String()
    public var willCheckDstDir = Bool()
    public var willCheckIfDstDirEmpty = Bool()
    public var willClone = Bool()
    public var willCreateDstDir = Bool()
    public var willPull = Bool()
    public var willResolveDstDir = Bool()
    public var willSetupGit = Bool()
    public var willSync = Bool()

    public var recentField = ""

    public func field<T>(_ name: String) -> T {
        if (name == "didCreateDstDir") {
            return didCreateDstDir as! T
        }
        else if (name == "didLaunch") {
            return didLaunch as! T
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
        else if (name == "resultPull") {
            return resultPull as! T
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
        else if (name == "willCreateDstDir") {
            return willCreateDstDir as! T
        }
        else if (name == "willPull") {
            return willPull as! T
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
        else if (name == "didLaunch") {
            didLaunch = value as! Bool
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
        else if (name == "resultPull") {
            resultPull = value as! Int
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
        else if (name == "willCreateDstDir") {
            willCreateDstDir = value as! Bool
        }
        else if (name == "willPull") {
            willPull = value as! Bool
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

public struct HGPContext: DialectContext {
    public var didClickSave = Bool()
    public var didClickSync = Bool()
    public var didLaunch = Bool()
    public var didSetup = Bool()
    public var fileContents = String()
    public var fileName = String()
    public var inputFileContents = String()
    public var inputFileName = String()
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
        if (name == "didClickSave") {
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
        else if (name == "fileContents") {
            return fileContents as! T
        }
        else if (name == "fileName") {
            return fileName as! T
        }
        else if (name == "inputFileContents") {
            return inputFileContents as! T
        }
        else if (name == "inputFileName") {
            return inputFileName as! T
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
        if (name == "didClickSave") {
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
        else if (name == "fileContents") {
            fileContents = value as! String
        }
        else if (name == "fileName") {
            fileName = value as! String
        }
        else if (name == "inputFileContents") {
            inputFileContents = value as! String
        }
        else if (name == "inputFileName") {
            inputFileName = value as! String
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

public func gitSet(
    _ key: String,
    _ value: Any
) {
    GitComponent.singleton!.ctrl.set(key, value)
}

public func hgpSet(
    _ key: String,
    _ value: Any
) {
    HGPComponent.singleton!.ctrl.set(key, value)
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

    /* 1. If dst dir contains an existing checkout */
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

func hgpShouldResetDidLaunch(_ c: HGPContext) -> HGPContext {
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

func hgpShouldResetFileContents(_ c: HGPContext) -> HGPContext {
    var c = c

    /* 1. Upon editing the file contents */
    if
        c.recentField == F.inputFileContents
    {
        c.fileContents = c.inputFileContents
        c.recentField = F.fileContents
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func hgpShouldResetFileName(_ c: HGPContext) -> HGPContext {
    var c = c

    /* 1. Upon editing the file name */
    if
        c.recentField == F.inputFileName
    {
        c.fileName = c.inputFileName
        c.recentField = F.fileName
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func hgpShouldResetPassword(_ c: HGPContext) -> HGPContext {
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

func hgpShouldResetRepository(_ c: HGPContext) -> HGPContext {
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

func hgpShouldResetSelectedSidebarItemId(_ c: HGPContext) -> HGPContext {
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

func hgpShouldResetSidebarItems(_ c: HGPContext) -> HGPContext {
    var c = c

    /* 1. Upon launch */
    if
        c.recentField == F.didLaunch
    {
        c.sidebarItems = HGP_SIDEBAR_ITEMS
        c.recentField = F.sidebarItems
        return c
    }


    c.recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE
    return c
}

func hgpShouldResetSkipCertValidation(_ c: HGPContext) -> HGPContext {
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

func hgpShouldResetUsername(_ c: HGPContext) -> HGPContext {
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

func hgpShouldResetWillLoadRepoDetails(_ c: HGPContext) -> HGPContext {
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

func hgpRegisterShoulds(_ ctrl: DialectController) {
    [
        hgpShouldResetDidLaunch,
        hgpShouldResetFileContents,
        hgpShouldResetFileName,
        hgpShouldResetPassword,
        hgpShouldResetRepository,
        hgpShouldResetSelectedSidebarItemId,
        hgpShouldResetSidebarItems,
        hgpShouldResetSkipCertValidation,
        hgpShouldResetUsername,
        hgpShouldResetWillLoadRepoDetails,

    ].forEach { f in
        ctrl.registerFunction { c in f(c as! HGPContext) }
    }
}

func gitRegisterEffects(_ ctrl: DialectController) {
    let _: GitContext? = registerOneliners(ctrl, [
        F.dstDir, { (c: GitContext) in gitbriSet(umbri.F.dstDir, dialectValueString(c.dstDir)) },
        F.error, { (c: GitContext) in gitReportError(c.error) },
        F.password, { (c: GitContext) in gitbriSet(umbri.F.password, dialectValueString(c.password)) },
        F.repository, { (c: GitContext) in gitbriSet(umbri.F.repository, dialectValueString(c.repository)) },
        F.skipCertValidation, { (c: GitContext) in gitbriSet(umbri.F.skipCertValidation, dialectValueBool(c.skipCertValidation)) },
        F.username, { (c: GitContext) in gitbriSet(umbri.F.username, dialectValueString(c.username)) },
        F.willCheckDstDir, { (c: GitContext) in gitCheckDstDir(c.dstDir) },
        F.willCheckIfDstDirEmpty, { (c: GitContext) in gitCheckIfDstDirEmpty(c.dstDir) },
        F.willClone, { (c: GitContext) in gitbriSet(umbri.F.willClone, dialectValueBool(c.willClone)) },
        F.willCreateDstDir, { (c: GitContext) in gitCreateDstDir(c.dstDir) },
        F.willPull, { (c: GitContext) in gitbriSet(umbri.F.willPull, dialectValueBool(c.willPull)) },
        F.willResolveDstDir, { (c: GitContext) in gitResolveDstDir() },
        F.willSetupGit, { (c: GitContext) in gitSetup() },

    ])
}

func hgpRegisterEffects(_ ctrl: DialectController) {
    let _: HGPContext? = registerOneliners(ctrl, [
        F.didClickSave, { (c: HGPContext) in hgpSaveRepoDetails(c.repository, c.skipCertValidation, c.username, c.password) },
        F.didClickSync, { (c: HGPContext) in gitSet(F.willSync, true) },
        F.fileContents, { (c: HGPContext) in HGPVM.shared!.fileContents = c.fileContents },
        F.fileName, { (c: HGPContext) in HGPVM.shared!.fileName = c.fileName },
        F.password, { (c: HGPContext) in HGPVM.shared!.password = c.password },
        F.password, { (c: HGPContext) in gitSet(F.password, c.password) },
        F.repository, { (c: HGPContext) in HGPVM.shared!.repository = c.repository },
        F.repository, { (c: HGPContext) in gitSet(F.repository, c.repository) },
        F.selectedSidebarItemId, { (c: HGPContext) in HGPVM.shared!.selectedSidebarItemId = c.selectedSidebarItemId },
        F.sidebarItems, { (c: HGPContext) in HGPVM.shared!.sidebarItems = c.sidebarItems },
        F.skipCertValidation, { (c: HGPContext) in HGPVM.shared!.skipCertValidation = c.skipCertValidation },
        F.skipCertValidation, { (c: HGPContext) in gitSet(F.skipCertValidation, c.skipCertValidation) },
        F.username, { (c: HGPContext) in HGPVM.shared!.username = c.username },
        F.username, { (c: HGPContext) in gitSet(F.username, c.username) },
        F.willLoadRepoDetails, { (c: HGPContext) in hgpLoadRepoDetails() },

    ])
}
