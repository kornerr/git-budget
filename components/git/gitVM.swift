import Dispatch

final class GitVM {
    let queue = DispatchQueue(label: "org.gitjs.budget.gitbri", qos: .userInitiated)

    static private(set) weak var shared: GitVM?

    init() {
        Self.shared = self
    }
}

func gitVM() -> GitVM {
    return GitVM.shared!
}
