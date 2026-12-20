import Dispatch

#if os(macOS) || os(iOS)
    @_exported import umbri
#endif

class GitComponent {
    let ctrl = DialectController(GitContext())
    private let queue = DispatchQueue(label: "org.gitjs.budget.gitbri", qos: .userInitiated)
    static private(set) weak var singleton: GitComponent?

    init() {
        Self.singleton = self
        gitRegisterEffects(ctrl)
        gitRegisterShoulds(ctrl)
    }

    func setup() {
        gitSet(F.didSetup, true)
    }

    func submit(_ work: @escaping @Sendable () -> Void) {
        queue.async(execute: work)
    }
}
