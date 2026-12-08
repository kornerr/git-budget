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

static int gitbriSkipCertValidation(
    git_cert* cert,
    int valid,
    const char* host,
    void* payload
) {
    (void)cert;
    (void)valid;
    (void)host;
    (void)payload;
    return 0;
}

static int gitbriCredentials(
    git_credential** out,
    const char* url,
    const char* usernameFromURL,
    unsigned int allowedMask,
    void* payload
) {
    (void)url;
    (void)usernameFromURL;
    (void)allowedMask;
    var c = (const GitbriContext*)payload;
    return git_credential_userpass_plaintext_new(out, c->username, c->password);
}

static void gitbriConfigureCallbacks(
    git_remote_callbacks* callbacks,
    DialectContext* dc
) {
    var c = (const GitbriContext*)dc;
    callbacks->payload = dc;
    if (*c->username) {
        callbacks->credentials = gitbriCredentials;
    }
    if (c->skipCertValidation) {
        callbacks->certificate_check = gitbriSkipCertValidation;
    }
}

static int gitbriPull(
    const char* dstDir,
    const git_fetch_options* options
) {
    git_buf remoteName = GIT_BUF_INIT;
    git_repository* repo = NULL;
    git_reference* head = NULL;
    git_reference* upstream = NULL;
    git_remote* remote = NULL;
    git_object* target = NULL;
    git_transaction* transaction = NULL;
    git_oid current;
    size_t ahead;
    size_t behind;
    int result;

    if (
        (result = git_repository_open_ext(&repo, dstDir, GIT_REPOSITORY_OPEN_NO_SEARCH, NULL)) < 0 ||
        (result = git_repository_head(&head, repo)) < 0 ||
        (result = git_branch_upstream_remote(&remoteName, repo, git_reference_name(head))) < 0 ||
        (result = git_remote_lookup(&remote, repo, remoteName.ptr)) < 0 ||
        (result = git_remote_fetch(remote, NULL, options, NULL)) < 0 ||
        (result = git_branch_upstream(&upstream, head)) < 0 ||
        (result = git_reference_peel(&target, upstream, GIT_OBJECT_COMMIT)) < 0
    ) {
        goto cleanup;
    }

    const char* branch = git_reference_name(head);
    const git_oid* next = git_object_id(target);
    if (
        (result = git_transaction_new(&transaction, repo)) < 0 ||
        (result = git_transaction_lock_ref(transaction, branch)) < 0 ||
        (result = git_reference_name_to_id(&current, repo, branch)) < 0 ||
        (result = git_graph_ahead_behind(&ahead, &behind, repo, &current, next)) < 0 ||
        behind == 0
    ) {
        goto cleanup;
    }
    if (ahead > 0) {
        result = GIT_ENONFASTFORWARD;
        goto cleanup;
    }

    git_checkout_options checkout = GIT_CHECKOUT_OPTIONS_INIT;
    if (
        (result = git_transaction_set_target(transaction, branch, next, NULL, "pull: fast-forward")) < 0 ||
        (result = git_checkout_tree(repo, target, &checkout)) < 0
    ) {
        goto cleanup;
    }
    result = git_transaction_commit(transaction);

cleanup:
    git_transaction_free(transaction);
    git_object_free(target);
    git_remote_free(remote);
    git_reference_free(upstream);
    git_reference_free(head);
    git_buf_dispose(&remoteName);
    git_repository_free(repo);
    return result;
}

void gitbriWillClone(DialectContext* dc) {
    var c = (const GitbriContext*)dc;
    git_clone_options options = GIT_CLONE_OPTIONS_INIT;
    gitbriConfigureCallbacks(&options.fetch_opts.callbacks, dc);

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
    gitbriConfigureCallbacks(&options.callbacks, dc);

    int result = gitbriPull(c->dstDir, &options);
    gitbriSet(F.resultPull, dialectValueInt(result));
}

#endif // GITBRI_IMPLEMENTATION
