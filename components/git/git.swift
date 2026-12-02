class GitComponent {
    let ctrl = DialectController(GitContext())
    static private(set) weak var singleton: GitComponent?

    init() {
        Self.singleton = self
        gitRegisterShoulds(ctrl)
    }

    func setup() {
        gitSet(F.didSetup, true)
    }
}
