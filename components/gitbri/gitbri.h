#ifndef GITBRI_H
#define GITBRI_H

#include "DialectController.h"

// Component

typedef struct {
    DialectController* ctrl;
} GitbriComponent;

GitbriComponent* gitbriComponent(void);
void gitbriLog(DialectContext* dc);
void gitbriWillClone(DialectContext* dc);
void gitbriWillInitGit(DialectContext* dc);
void gitbriWillPull(DialectContext* dc);

#endif // GITBRI_H

#if defined(GITBRI_IMPLEMENTATION) && !defined(GITBRI_IMPLEMENTATION_ONCE)
#define GITBRI_IMPLEMENTATION_ONCE

typedef struct {
    git_buf remoteName;
    git_repository* repo;
    git_reference* head;
    git_reference* upstream;
    git_remote* remote;
    git_object* target;
    git_transaction* transaction;
    const char* branch;
    const git_oid* next;
    size_t behind;
} GitbriPullState;

static int gitbriPullFetch(
    GitbriPullState* pull,
    const char* dstDir,
    const git_fetch_options* options
) {
    int result;
    if (
        (result = git_repository_open_ext(&pull->repo, dstDir, GIT_REPOSITORY_OPEN_NO_SEARCH, NULL)) < 0 ||
        (result = git_repository_head(&pull->head, pull->repo)) < 0 ||
        (result = git_branch_upstream_remote(&pull->remoteName, pull->repo, git_reference_name(pull->head))) < 0 ||
        (result = git_remote_lookup(&pull->remote, pull->repo, pull->remoteName.ptr)) < 0 ||
        (result = git_remote_fetch(pull->remote, NULL, options, NULL)) < 0 ||
        (result = git_branch_upstream(&pull->upstream, pull->head)) < 0
    ) {
        return result;
    }
    return git_reference_peel(&pull->target, pull->upstream, GIT_OBJECT_COMMIT);
}

static int gitbriPullCheckFastForward(GitbriPullState* pull) {
    pull->branch = git_reference_name(pull->head);
    pull->next = git_object_id(pull->target);
    git_oid current;
    size_t ahead;
    int result;
    if (
        (result = git_transaction_new(&pull->transaction, pull->repo)) < 0 ||
        (result = git_transaction_lock_ref(pull->transaction, pull->branch)) < 0 ||
        (result = git_reference_name_to_id(&current, pull->repo, pull->branch)) < 0 ||
        (result = git_graph_ahead_behind(&ahead, &pull->behind, pull->repo, &current, pull->next)) < 0
    ) {
        return result;
    }
    if (pull->behind > 0 && ahead > 0) {
        return GIT_ENONFASTFORWARD;
    }
    return result;
}

static int gitbriPullFastForward(const GitbriPullState* pull) {
    git_checkout_options checkout = GIT_CHECKOUT_OPTIONS_INIT;
    int result;
    if (
        (result = git_transaction_set_target(pull->transaction, pull->branch, pull->next, NULL, "pull: fast-forward")) < 0 ||
        (result = git_checkout_tree(pull->repo, pull->target, &checkout)) < 0
    ) {
        return result;
    }
    return git_transaction_commit(pull->transaction);
}

int gitbriPull(
    const char* dstDir,
    const git_fetch_options* options
) {
    GitbriPullState pull = { .remoteName = GIT_BUF_INIT };
    int result = gitbriPullFetch(&pull, dstDir, options);
    if (result >= 0) {
        result = gitbriPullCheckFastForward(&pull);
    }
    if (result >= 0 && pull.behind > 0) {
        result = gitbriPullFastForward(&pull);
    }

    git_transaction_free(pull.transaction);
    git_object_free(pull.target);
    git_remote_free(pull.remote);
    git_reference_free(pull.upstream);
    git_reference_free(pull.head);
    git_buf_dispose(&pull.remoteName);
    git_repository_free(pull.repo);
    return result;
}

void gitbriWillClone(DialectContext* dc) {
    var c = (const GitbriContext*)dc;
    git_clone_options options = GIT_CLONE_OPTIONS_INIT;
    gitbriResetCallbacks(&options.fetch_opts.callbacks, dc);

    git_repository* repo = NULL;
    int result = git_clone(&repo, c->repository, c->dstDir, &options);
    git_repository_free(repo);
    gitbriSet(F.resultClone, dialectValueInt(result));
}

GitbriComponent* gitbriComponent(void) {
    static GitbriComponent cmp;
    return &cmp;
}

void gitbriLog(DialectContext* dc) {
    if (dc->recentField(dc) == F.password) {
        fprintf(stderr, "ИГР Gitbri k/v: 'password'/'<redacted>'\n");
        return;
    }
    otherLog(dc, "Gitbri");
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

    int result = gitbriPull(c->dstDir, &options);
    gitbriSet(F.resultPull, dialectValueInt(result));
}

#endif // GITBRI_IMPLEMENTATION
