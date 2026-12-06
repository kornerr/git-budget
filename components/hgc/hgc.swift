#if os(macOS)
    import umbri
#endif

class HGCComponent {
    let ctrl = DialectController(HGCContext())
    static private(set) weak var singleton: HGCComponent?

    init() {
        Self.singleton = self
        hgcRegisterEffects(ctrl)
        hgcRegisterShoulds(ctrl)
    }

    func setup() {
        #if os(macOS)
            umbriSetup()
            umbriSetupGitbriFieldCallback(umbri.F.resultClone) { c in
                let result = gitbriContextField(c, umbri.F.resultClone)
                gitSet(F.resultClone, Int(result.as.integer))
            }
        #endif
        hgcSet(F.didSetup, true)
    }

    func teardown() {
        #if os(macOS)
            umbriTeardown()
        #endif
    }
}
