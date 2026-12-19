import WinSDK

func hfbConfirmDeleteLocalRepoDir() {
    _ = MessageBoxA(
        GetActiveWindow(),
        "Delete local repository? This will remove local changes and unpushed commits. The remote repository will be unaffected.",
        "Local repository",
        UINT(MB_YESNO | MB_DEFBUTTON2 | MB_ICONWARNING)
    )
}
