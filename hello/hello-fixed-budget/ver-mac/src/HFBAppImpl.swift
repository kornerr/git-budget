final class HFBAppImpl {
    let fixedBudget = FixedBudgetComponent()
    let fixedBudgetVM = FixedBudgetVM()
    let git = GitComponent()
    let hfb = HFBComponent()
    let hfbVM = HFBVM()

    init() {
        otherSetupConsoleLogging(fixedBudget.ctrl, "FixedBudget")
        otherSetupConsoleLogging(git.ctrl, "Git", [F.password])
        otherSetupConsoleLogging(hfb.ctrl, "HFB", [F.inputPassword, F.loadedPassword, F.password])
    }

    func setup() {
        hfb.setup()
        git.setup()
    }

    func teardown() {
        hfb.teardown()
    }
}
