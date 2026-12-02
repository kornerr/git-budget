#ifndef GITBRI_H
#define GITBRI_H

int gitbriInit(void);
int gitbriShutdown(void);

#if defined(GITBRI_IMPLEMENTATION)

#include <git2/global.h>

int gitbriInit(void) {
    return git_libgit2_init();
}

int gitbriShutdown(void) {
    return git_libgit2_shutdown();
}

#endif // GITBRI_IMPLEMENTATION

#endif // GITBRI_H
