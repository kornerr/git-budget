#ifndef GITBRI_AUX_H
#define GITBRI_AUX_H

#include "gitbriVM.h"

static int gitbriCommitParent(git_commit** parent, git_repository* repo) {
    git_reference* head = NULL;
    int r = git_repository_head(&head, repo);
    if (r == 0) {
        r = git_commit_lookup(parent, repo, git_reference_target(head));
    }
    git_reference_free(head);
    return r == GIT_EUNBORNBRANCH ? 0 : r;
}

static int gitbriCommitLog(const char* dstDir, const char* fileName) {
    git_repository* repo = NULL;
    git_commit* parent = NULL;
    git_tree* base = NULL;
    git_index* index = NULL;
    git_treebuilder* builder = NULL;
    git_tree* tree = NULL;
    git_signature* signature = NULL;
    git_oid treeId;
    git_oid commitId;
    int r = git_repository_open_ext(&repo, dstDir, GIT_REPOSITORY_OPEN_NO_SEARCH, NULL);
    if (r < 0) {
        goto cleanup;
    }
    if (git_repository_state(repo) != GIT_REPOSITORY_STATE_NONE) {
        r = GIT_EUNMERGED;
        goto cleanup;
    }

    // Build from HEAD so unrelated staged changes stay out of this commit.
    if (
        (r = gitbriCommitParent(&parent, repo)) < 0 ||
        (parent && (r = git_commit_tree(&base, parent)) < 0) ||
        (r = git_treebuilder_new(&builder, repo, base)) < 0 ||
        (r = git_repository_index(&index, repo)) < 0 ||
        (r = git_index_add_bypath(index, fileName)) < 0
    ) {
        goto cleanup;
    }

    const git_index_entry* entry = git_index_get_bypath(index, fileName, 0);
    if (
        (r = git_treebuilder_insert(NULL, builder, fileName, &entry->id, entry->mode)) < 0 ||
        (r = git_treebuilder_write(&treeId, builder)) < 0 ||
        (base && git_oid_equal(&treeId, git_tree_id(base))) ||
        (r = git_tree_lookup(&tree, repo, &treeId)) < 0 ||
        (r = git_signature_default(&signature, repo)) < 0 ||
        (r = git_index_write(index)) < 0
    ) {
        goto cleanup;
    }

    const git_commit* parents[] = {parent};
    r = git_commit_create(&commitId, repo, "HEAD", signature, signature, NULL,
                          "Append log entry", tree, parent ? 1 : 0, parents);

cleanup:
    git_signature_free(signature);
    git_tree_free(tree);
    git_treebuilder_free(builder);
    git_index_free(index);
    git_tree_free(base);
    git_commit_free(parent);
    git_repository_free(repo);
    return r;
}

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

static void gitbriResetCallbacks(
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

#endif // GITBRI_AUX_H
