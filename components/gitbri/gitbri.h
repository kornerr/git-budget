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
    GitbriPullState* state,
    const char* dstDir,
    const git_fetch_options* options
) {
    int r;
    if (
        (r = git_repository_open_ext(&state->repo, dstDir, GIT_REPOSITORY_OPEN_NO_SEARCH, NULL)) < 0 ||
        (r = git_repository_head(&state->head, state->repo)) < 0 ||
        (r = git_branch_upstream_remote(&state->remoteName, state->repo, git_reference_name(state->head))) < 0 ||
        (r = git_remote_lookup(&state->remote, state->repo, state->remoteName.ptr)) < 0 ||
        (r = git_remote_fetch(state->remote, NULL, options, NULL)) < 0 ||
        (r = git_branch_upstream(&state->upstream, state->head)) < 0
    ) {
        return r;
    }
    return git_reference_peel(&state->target, state->upstream, GIT_OBJECT_COMMIT);
}

static int gitbriPullCheckFastForward(GitbriPullState* state) {
    state->branch = git_reference_name(state->head);
    state->next = git_object_id(state->target);
    git_oid current;
    size_t ahead;
    int r;
    if (
        (r = git_transaction_new(&state->transaction, state->repo)) < 0 ||
        (r = git_transaction_lock_ref(state->transaction, state->branch)) < 0 ||
        (r = git_reference_name_to_id(&current, state->repo, state->branch)) < 0 ||
        (r = git_graph_ahead_behind(&ahead, &state->behind, state->repo, &current, state->next)) < 0
    ) {
        return r;
    }
    if (state->behind > 0 && ahead > 0) {
        return GIT_ENONFASTFORWARD;
    }
    return r;
}

static int gitbriPullFastForward(const GitbriPullState* state) {
    git_checkout_options checkout = GIT_CHECKOUT_OPTIONS_INIT;
    int r;
    if (
        (r = git_transaction_set_target(state->transaction, state->branch, state->next, NULL, "pull: fast-forward")) < 0 ||
        (r = git_checkout_tree(state->repo, state->target, &checkout)) < 0
    ) {
        return r;
    }
    return git_transaction_commit(state->transaction);
}

int gitbriPull(
    const char* dstDir,
    const git_fetch_options* options
) {
    GitbriPullState state = { .remoteName = GIT_BUF_INIT };
    int r = gitbriPullFetch(&state, dstDir, options);
    if (r >= 0) {
        r = gitbriPullCheckFastForward(&state);
    }
    if (r >= 0 && state.behind > 0) {
        r = gitbriPullFastForward(&state);
    }

    git_transaction_free(state.transaction);
    git_object_free(state.target);
    git_remote_free(state.remote);
    git_reference_free(state.upstream);
    git_reference_free(state.head);
    git_buf_dispose(&state.remoteName);
    git_repository_free(state.repo);
    return r;
}

void gitbriWillClone(DialectContext* dc) {
    var c = (const GitbriContext*)dc;
    git_clone_options options = GIT_CLONE_OPTIONS_INIT;
    gitbriResetCallbacks(&options.fetch_opts.callbacks, dc);

    git_repository* repo = NULL;
    int r = git_clone(&repo, c->repository, c->dstDir, &options);
    git_repository_free(repo);
    gitbriSet(F.resultClone, dialectValueInt(r));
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

    int r = gitbriPull(c->dstDir, &options);
    gitbriSet(F.resultPull, dialectValueInt(r));
}

#endif // GITBRI_IMPLEMENTATION
