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
    git_repository* repo;
    git_reference* head;
    git_object* target;
    git_transaction* transaction;
    const char* branch;
    const git_oid* next;
} GitbriPullState;

static int gitbriPullFetch(
    GitbriPullState* st,
    const char* dstDir,
    const git_fetch_options* options
) {
    git_buf remoteName = GIT_BUF_INIT;
    git_reference* upstream = NULL;
    git_remote* remote = NULL;
    int r;
    if (
        (r = git_repository_open_ext(&st->repo, dstDir, GIT_REPOSITORY_OPEN_NO_SEARCH, NULL)) >= 0 &&
        (r = git_repository_head(&st->head, st->repo)) >= 0 &&
        (r = git_branch_upstream_remote(&remoteName, st->repo, git_reference_name(st->head))) >= 0 &&
        (r = git_remote_lookup(&remote, st->repo, remoteName.ptr)) >= 0 &&
        (r = git_remote_fetch(remote, NULL, options, NULL)) >= 0 &&
        (r = git_branch_upstream(&upstream, st->head)) >= 0
    ) {
        r = git_reference_peel(&st->target, upstream, GIT_OBJECT_COMMIT);
    }
    git_remote_free(remote);
    git_reference_free(upstream);
    git_buf_dispose(&remoteName);
    return r;
}

static int gitbriPullCheckFastForward(
    GitbriPullState* st,
    size_t* behind
) {
    st->branch = git_reference_name(st->head);
    st->next = git_object_id(st->target);
    git_oid current;
    size_t ahead;
    int r;
    if (
        (r = git_transaction_new(&st->transaction, st->repo)) < 0 ||
        (r = git_transaction_lock_ref(st->transaction, st->branch)) < 0 ||
        (r = git_reference_name_to_id(&current, st->repo, st->branch)) < 0 ||
        (r = git_graph_ahead_behind(&ahead, behind, st->repo, &current, st->next)) < 0
    ) {
        return r;
    }
    if (*behind > 0 && ahead > 0) {
        return GIT_ENONFASTFORWARD;
    }
    return r;
}

static int gitbriPullFastForward(const GitbriPullState* st) {
    git_checkout_options checkout = GIT_CHECKOUT_OPTIONS_INIT;
    int r;
    if (
        (r = git_transaction_set_target(st->transaction, st->branch, st->next, NULL, "pull: fast-forward")) < 0 ||
        (r = git_checkout_tree(st->repo, st->target, &checkout)) < 0
    ) {
        return r;
    }
    return git_transaction_commit(st->transaction);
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

    GitbriPullState st = {0};
    size_t behind = 0;
    int r = gitbriPullFetch(&st, c->dstDir, &options);
    r = r >= 0 ? gitbriPullCheckFastForward(&st, &behind) : r;
    r = r >= 0 && behind > 0 ? gitbriPullFastForward(&st) : r;

    git_transaction_free(st.transaction);
    git_object_free(st.target);
    git_reference_free(st.head);
    git_repository_free(st.repo);
    gitbriSet(F.resultPull, dialectValueInt(r));
}

#endif // GITBRI_IMPLEMENTATION
