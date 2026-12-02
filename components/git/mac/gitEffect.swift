import cbri

func gitSetup() {
    gitbriRegisterCallback { state in
        otherPrintStderr("ИГР gitSetup callback: '\(state)'")
    }
    gitbriInit()
    gitbriShutdown()
}
