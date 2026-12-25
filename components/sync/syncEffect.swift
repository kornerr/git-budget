import Dispatch

func syncResetTimer(
    _ vm: SyncVM,
    _ timeout: Int
) {
    let interval: DispatchTimeInterval = timeout == 0 ? .never : .milliseconds(timeout)
    vm.timer.schedule(deadline: .now() + interval, repeating: interval)
}

func syncSetupTimer(_ vm: SyncVM) {
    vm.timer.setEventHandler {
        syncSet(F.didTick, true)
    }
    vm.timer.activate()
}

func syncTeardownTimer(_ vm: SyncVM) {
    vm.timer.cancel()
}
