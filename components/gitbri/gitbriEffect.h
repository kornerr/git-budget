#ifndef GITBRI_EFFECT_H
#define GITBRI_EFFECT_H

#include "gitbriVM.h"

static int gitbriPullFetch(
    GitbriVM* vm,
    const char* dstDir,
    const git_fetch_options* options
) {
    git_buf remoteName = GIT_BUF_INIT;
    git_reference* upstream = NULL;
    git_remote* remote = NULL;
    int r;
    if (
        (r = git_repository_open_ext(&vm->repo, dstDir, GIT_REPOSITORY_OPEN_NO_SEARCH, NULL)) >= 0 &&
        (r = git_repository_head(&vm->head, vm->repo)) >= 0 &&
        (r = git_branch_upstream_remote(&remoteName, vm->repo, git_reference_name(vm->head))) >= 0 &&
        (r = git_remote_lookup(&remote, vm->repo, remoteName.ptr)) >= 0 &&
        (r = git_remote_fetch(remote, NULL, options, NULL)) >= 0 &&
        (r = git_branch_upstream(&upstream, vm->head)) >= 0
    ) {
        r = git_reference_peel(&vm->target, upstream, GIT_OBJECT_COMMIT);
    }
    git_remote_free(remote);
    git_reference_free(upstream);
    git_buf_dispose(&remoteName);
    return r;
}

static int gitbriPullCheckFastForward(
    GitbriVM* vm,
    size_t* behind
) {
    vm->branch = git_reference_name(vm->head);
    vm->next = git_object_id(vm->target);
    git_oid current;
    size_t ahead;
    int r;
    if (
        (r = git_transaction_new(&vm->transaction, vm->repo)) < 0 ||
        (r = git_transaction_lock_ref(vm->transaction, vm->branch)) < 0 ||
        (r = git_reference_name_to_id(&current, vm->repo, vm->branch)) < 0 ||
        (r = git_graph_ahead_behind(&ahead, behind, vm->repo, &current, vm->next)) < 0
    ) {
        return r;
    }
    if (*behind > 0 && ahead > 0) {
        return GIT_ENONFASTFORWARD;
    }
    return r;
}

static int gitbriPullFastForward(const GitbriVM* vm) {
    git_checkout_options checkout = GIT_CHECKOUT_OPTIONS_INIT;
    int r;
    if (
        (r = git_transaction_set_target(vm->transaction, vm->branch, vm->next, NULL, "pull: fast-forward")) < 0 ||
        (r = git_checkout_tree(vm->repo, vm->target, &checkout)) < 0
    ) {
        return r;
    }
    return git_transaction_commit(vm->transaction);
}

#endif // GITBRI_EFFECT_H
