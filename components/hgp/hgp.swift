#if os(macOS)
    import umbri
#endif

class HGPComponent {
    let ctrl = DialectController(HGPContext())
    static private(set) weak var singleton: HGPComponent?

    init() {
        Self.singleton = self
        hgpRegisterEffects(ctrl)
        hgpRegisterShoulds(ctrl)
    }

    func setup() {
        #if os(macOS)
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
        hgpSet(F.didSetup, true)
    }

    func teardown() {
        #if os(macOS)
            umbriTeardown()
        #endif
    }
}
