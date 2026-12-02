#if canImport(GitBridge)
    import GitBridge
#endif

func hgcSetupGit() {
    #if canImport(GitBridge)
        gitbriRegisterCallback { state in
            otherPrintStderr("ИГР hgcSG callback: '\(state)'")
        }
        gitbriInit()
        gitbriShutdown()
    #endif
}
