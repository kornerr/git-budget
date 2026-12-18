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

    func setup() {
        #if os(macOS) || os(iOS)
            umbriSetup()
            umbriSetupGitbriFieldCallback(umbri.F.resultClone) { c in
                let result = gitbriContextField(c, umbri.F.resultClone)
                gitSet(F.resultClone, Int(result.as.integer))
            }
            umbriSetupGitbriFieldCallback(umbri.F.resultCommit) { c in
                let result = gitbriContextField(c, umbri.F.resultCommit)
                gitSet(F.resultCommit, Int(result.as.integer))
            }
            umbriSetupGitbriFieldCallback(umbri.F.resultPull) { c in
                let result = gitbriContextField(c, umbri.F.resultPull)
                gitSet(F.resultPull, Int(result.as.integer))
            }
            umbriSetupGitbriFieldCallback(umbri.F.resultPush) { c in
                let result = gitbriContextField(c, umbri.F.resultPush)
                gitSet(F.resultPush, Int(result.as.integer))
            }
        #endif
        hfbSet(F.didSetup, true)
    }

    func teardown() {
        #if os(macOS) || os(iOS)
            umbriTeardown()
        #endif
    }
}
