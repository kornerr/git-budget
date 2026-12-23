import Dispatch

#if os(macOS) || os(iOS)
    import umbri
#endif

class HSComponent {
    let ctrl = DialectController(HSContext())
    static private(set) weak var singleton: HSComponent?

    init() {
        Self.singleton = self
        hsRegisterEffects(ctrl)
        hsRegisterShoulds(ctrl)
    }

    func setup(_ queue: DispatchQueue) {
        #if os(macOS) || os(iOS)
            queue.async {
                umbriSetup()
                umbriSetupGitbriFieldCallback(umbri.F.resultClone) { c in
                    let result = gitbriContextField(c, umbri.F.resultClone)
                    gitQueueBack(F.resultClone, Int(result.as.integer))
                }
                umbriSetupGitbriFieldCallback(umbri.F.resultCommit) { c in
                    let result = gitbriContextField(c, umbri.F.resultCommit)
                    gitQueueBack(F.resultCommit, Int(result.as.integer))
                }
                umbriSetupGitbriFieldCallback(umbri.F.resultPull) { c in
                    let result = gitbriContextField(c, umbri.F.resultPull)
                    gitQueueBack(F.resultPull, Int(result.as.integer))
                }
                umbriSetupGitbriFieldCallback(umbri.F.resultPush) { c in
                    let result = gitbriContextField(c, umbri.F.resultPush)
                    gitQueueBack(F.resultPush, Int(result.as.integer))
                }
            }
        #endif
        hsSet(F.didSetup, true)
    }

    func teardown(_ queue: DispatchQueue) {
        #if os(macOS) || os(iOS)
            queue.async { umbriTeardown() }
        #endif
    }
}
