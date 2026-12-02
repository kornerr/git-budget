#ifndef GITBRI_H
#define GITBRI_H

typedef struct {
    int lastOperationReturn;
} GitbriState;

typedef void (*GitbriCallback)(GitbriState state);

void gitbriInit(void);
// Report results synchronously on the calling thread. Pass NULL to unregister
void gitbriRegisterCallback(GitbriCallback callback);
void gitbriShutdown(void);

#if defined(GITBRI_IMPLEMENTATION)

#include <git2/global.h>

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

#endif // GITBRI_IMPLEMENTATION

#endif // GITBRI_H
