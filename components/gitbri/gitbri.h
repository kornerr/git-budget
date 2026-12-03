#ifndef GITBRI_H
#define GITBRI_H

#define var __auto_type

// Component

typedef struct {
    DialectController* ctrl;
} GitbriComponent;

GitbriComponent* gitbriComponent(void) {
    static GitbriComponent cmp;
    return &cmp;
}

// Effects

void gitbriLog(DialectContext* dc);
void gitbriWillInitGit(DialectContext* dc);

/***** v1-hdr
typedef struct {
    int lastOperationReturn;
} GitbriState;

typedef void (*GitbriCallback)(GitbriState state);

void gitbriInit(void);
// Report results synchronously on the calling thread. Pass NULL to unregister
void gitbriRegisterCallback(GitbriCallback callback);
void gitbriShutdown(void);
*/

#if defined(GITBRI_IMPLEMENTATION)

void gitbriLog(DialectContext* dc) {
    otherLog(dc, "Gitbri");
}

void gitbriWillInitGit(DialectContext* dc) {
    int res = git_libgit2_init();
    gitbriSet(F.resultInitGit, dialectValueInt(res));
}

/***** v1-impl
static GitbriCallback g_callback;

static void gitbriReportResult(int result) {
    if (g_callback) {
        GitbriState state = {.lastOperationReturn = result};
        g_callback(state);
    }
}

void gitbriInit(void) {
    gitbriReportResult(git_libgit2_init());
}

void gitbriRegisterCallback(GitbriCallback callback) {
    g_callback = callback;
}

void gitbriShutdown(void) {
    gitbriReportResult(git_libgit2_shutdown());
}
*/

#endif // GITBRI_IMPLEMENTATION

#endif // GITBRI_H
