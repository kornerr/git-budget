import Dispatch

func syncTimerReset(
    _ vm: SyncVM,
    _ timeout: Int
) {
    let interval: DispatchTimeInterval = timeout == 0 ? .never : .milliseconds(timeout)
    vm.timer.schedule(deadline: .now() + interval, repeating: interval)
}

func syncTimerSetup(_ vm: SyncVM) {
    vm.timer.setEventHandler {
        syncSet(F.didTick, true)
    }
    vm.timer.activate()
}

func syncTimerTeardown(_ vm: SyncVM) {
    vm.timer.cancel()
}
