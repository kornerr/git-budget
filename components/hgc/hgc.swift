class HGCComponent {
    let ctrl = DialectController(HGCContext())
    var onSetupGit: (() -> Void)?

    static private(set) weak var singleton: HGCComponent?

    init() {
        Self.singleton = self
        hgcRegisterEffects(ctrl)
        hgcRegisterShoulds(ctrl)
    }

    func setup() {
        hgcSet(F.didSetup, true)
    }
}
