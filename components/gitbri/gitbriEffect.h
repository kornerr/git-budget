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
    var vm = gitbriVM();
    git_repository* repo = NULL;
    git_reference* head = NULL;
    git_reference* updated = NULL;
    int r = git_repository_open_ext(&repo, c->dstDir, GIT_REPOSITORY_OPEN_NO_SEARCH, NULL);
    r = r >= 0 && git_repository_state(repo) != GIT_REPOSITORY_STATE_NONE ? GIT_EUNMERGED : r;
    r = r >= 0 ? gitbriCommitParent(&vm->parent, &head, repo) : r;
    r = r >= 0 ? gitbriCommitStageLog(vm, repo, c->willCommit) : r;
    r = r >= 0 ? gitbriCommitPrepare(vm, repo, c->willCommit) : r;
    // An unchanged commit tree leaves vm->tree empty
    r = r >= 0 && vm->tree ? gitbriCommitWrite(vm, repo, head, &updated) : r;
    r = r >= 0 && updated ? gitbriCommitWriteIndex(vm->index, head, updated) : r;

    git_reference_free(updated);
    git_reference_free(head);
    git_signature_free(vm->signature);
    git_tree_free(vm->tree);
    git_treebuilder_free(vm->builder);
    git_index_free(vm->index);
    git_tree_free(vm->base);
    git_commit_free(vm->parent);
    git_repository_free(repo);

    vm->base = NULL;
    vm->builder = NULL;
    vm->index = NULL;
    vm->parent = NULL;
    vm->signature = NULL;
    vm->tree = NULL;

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
    git_repository* repo = NULL;
    git_reference* head = NULL;
    size_t behind = 0;
    int r = git_repository_open_ext(&repo, c->dstDir, GIT_REPOSITORY_OPEN_NO_SEARCH, NULL);
    r = r >= 0 ? gitbriPullFetch(vm, repo, &head, &options) : r;
    r = r >= 0 ? gitbriPullCheckFastForward(vm, repo, head, &behind) : r;
    r = r >= 0 && behind > 0 ? gitbriPullFastForward(vm, repo) : r;

    git_transaction_free(vm->transaction);
    git_object_free(vm->target);
    git_reference_free(head);
    git_repository_free(repo);

    vm->target = NULL;
    vm->transaction = NULL;
    vm->branch = NULL;
    vm->next = NULL;

    gitbriSet(F.resultPull, dialectValueInt(r));
}

#endif // GITBRI_EFFECT_IMPLEMENTATION
