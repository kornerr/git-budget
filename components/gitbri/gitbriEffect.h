#ifndef GITBRI_EFFECT_H
#define GITBRI_EFFECT_H

#include "DialectContext.h"

void gitbriWillClone(DialectContext* dc);
void gitbriWillCommit(DialectContext* dc);
void gitbriWillInitGit(DialectContext* dc);
void gitbriWillPull(DialectContext* dc);

#endif // GITBRI_EFFECT_H

#if defined(GITBRI_EFFECT_IMPLEMENTATION) && !defined(GITBRI_EFFECT_IMPLEMENTATION_ONCE)
#define GITBRI_EFFECT_IMPLEMENTATION_ONCE

void gitbriWillClone(DialectContext* dc) {
    var c = (const GitbriContext*)dc;
    git_clone_options options = GIT_CLONE_OPTIONS_INIT;
    gitbriResetCallbacks(&options.fetch_opts.callbacks, dc);

    git_repository* repo = NULL;
    int r = git_clone(&repo, c->repository, c->dstDir, &options);
    git_repository_free(repo);
    gitbriSet(F.resultClone, dialectValueInt(r));
}

void gitbriWillCommit(DialectContext* dc) {
    var c = (const GitbriContext*)dc;
    int r = gitbriCommitLog(c->dstDir, c->willCommit);
    gitbriSet(F.resultCommit, dialectValueInt(r));
}

void gitbriWillInitGit(DialectContext* dc) {
    (void)dc;
    int res = git_libgit2_init();
    gitbriSet(F.resultInitGit, dialectValueInt(res));
}

void gitbriWillPull(DialectContext* dc) {
    var c = (const GitbriContext*)dc;
    git_fetch_options options = GIT_FETCH_OPTIONS_INIT;
    gitbriResetCallbacks(&options.callbacks, dc);

    var vm = gitbriVM();
    size_t behind = 0;
    int r = gitbriPullFetch(vm, c->dstDir, &options);
    r = r >= 0 ? gitbriPullCheckFastForward(vm, &behind) : r;
    r = r >= 0 && behind > 0 ? gitbriPullFastForward(vm) : r;

    git_transaction_free(vm->transaction);
    git_object_free(vm->target);
    git_reference_free(vm->head);
    git_repository_free(vm->repo);

    vm->repo = NULL;
    vm->head = NULL;
    vm->target = NULL;
    vm->transaction = NULL;
    vm->branch = NULL;
    vm->next = NULL;

    gitbriSet(F.resultPull, dialectValueInt(r));
}

#endif // GITBRI_EFFECT_IMPLEMENTATION
