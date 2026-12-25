import Dispatch

func syncResetTimer(
    _ vm: SyncVM,
    _ timeout: Int
) {
    let interval: DispatchTimeInterval = timeout == 0 ? .never : .milliseconds(timeout)
    vm.timer.schedule(deadline: .now() + interval, repeating: interval)
}
