class GitComponent {
    let ctrl = DialectController(GitContext())
    static private(set) weak var singleton: GitComponent?

    init() {
        Self.singleton = self
        gitRegisterEffects(ctrl)
        gitRegisterShoulds(ctrl)
    }

    func setup() {
        gitSet(F.didSetup, true)
    }
}
