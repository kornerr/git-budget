class HGCComponent {
    let ctrl = DialectController(HGCContext())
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
