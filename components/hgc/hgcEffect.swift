#if os(macOS)
    import GitBridge
#endif

func hgcSetupGit() {
    #if os(macOS)
        gitbriRegisterCallback { state in
            otherPrintStderr("ИГР hgcSG callback: '\(state)'")
        }
        gitbriInit()
        gitbriShutdown()
    #endif
}
