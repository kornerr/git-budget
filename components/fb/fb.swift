class FBComponent {
    let ctrl = DialectController(FBContext())
    static private(set) weak var singleton: FBComponent?

    init() {
        Self.singleton = self
        fbRegisterEffects(ctrl)
        fbRegisterShoulds(ctrl)
    }
}
