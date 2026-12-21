import Dispatch

#if os(macOS) || os(iOS)
    import umbri
#endif

class HFBComponent {
    let ctrl = DialectController(HFBContext())
    static private(set) weak var singleton: HFBComponent?

    init() {
        Self.singleton = self
        hfbRegisterEffects(ctrl)
        hfbRegisterShoulds(ctrl)
    }

    func setup(_ gitQueue: DispatchQueue) {
        #if os(macOS) || os(iOS)
            gitQueue.async {
                umbriSetup()
                umbriSetupGitbriFieldCallback(umbri.F.resultClone) { c in
                    let result = gitbriContextField(c, umbri.F.resultClone)
                    gitReportResult(F.resultClone, Int(result.as.integer))
                }
                umbriSetupGitbriFieldCallback(umbri.F.resultCommit) { c in
                    let result = gitbriContextField(c, umbri.F.resultCommit)
                    gitReportResult(F.resultCommit, Int(result.as.integer))
                }
                umbriSetupGitbriFieldCallback(umbri.F.resultPull) { c in
                    let result = gitbriContextField(c, umbri.F.resultPull)
                    gitReportResult(F.resultPull, Int(result.as.integer))
                }
                umbriSetupGitbriFieldCallback(umbri.F.resultPush) { c in
                    let result = gitbriContextField(c, umbri.F.resultPush)
                    gitReportResult(F.resultPush, Int(result.as.integer))
                }
            }
        #endif
        hfbSet(F.didSetup, true)
    }

    func teardown(_ gitQueue: DispatchQueue) {
        #if os(macOS) || os(iOS)
            gitQueue.async { umbriTeardown() }
        #endif
    }
}
