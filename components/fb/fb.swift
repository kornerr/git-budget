class FixedBudgetComponent {
    let ctrl = DialectController(FixedBudgetContext())
    static private(set) weak var singleton: FixedBudgetComponent?

    init() {
        Self.singleton = self
        fixedbudgetRegisterEffects(ctrl)
        fixedbudgetRegisterShoulds(ctrl)
    }
}
