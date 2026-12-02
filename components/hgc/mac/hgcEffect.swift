import GitBridge

func hgcSetupGit() {
    gitbriRegisterCallback { state in
        otherPrintStderr("ИГР hgcSG callback: '\(state)'")
    }
    gitbriInit()
    gitbriShutdown()
}
