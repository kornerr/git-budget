class SyncComponent {
    let ctrl = DialectController(SyncContext())
    static private(set) weak var singleton: SyncComponent?

    init() {
        Self.singleton = self
        syncRegisterEffects(ctrl)
        syncRegisterShoulds(ctrl)
    }

    func setup() {
        syncSet(F.didSetup, true)
    }
}
