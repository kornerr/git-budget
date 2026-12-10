#ifndef GITBRI_AUX_H
#define GITBRI_AUX_H

#include "gitbriVM.h"

static int gitbriSkipCertValidation(
    git_cert* cert,
    int valid,
    const char* host,
    void* payload
);

int gitbriCommitParent(
    git_commit** parent,
    git_reference** head,
    git_repository* repo
) {
    int r = git_repository_head(head, repo);
    if (r == GIT_EUNBORNBRANCH) {
        return git_reference_lookup(head, repo, "HEAD");
    }
    return r < 0 ? r : git_commit_lookup(parent, repo, git_reference_target(*head));
}

int gitbriCommitPrepare(
    GitbriVM* vm,
    git_repository* repo,
    const char* fileName
) {
    const git_index_entry* entry = git_index_get_bypath(vm->index, fileName, 0);
    git_oid treeId;
    int r = git_treebuilder_insert(NULL, vm->builder, fileName, &entry->id, entry->mode);
    r = r < 0 ? r : git_treebuilder_write(&treeId, vm->builder);
    if (r < 0 || (vm->base && git_oid_equal(&treeId, git_tree_id(vm->base)))) {
        return r;
    }
    r = git_tree_lookup(&vm->tree, repo, &treeId);
    return r < 0 ? r : git_signature_default(&vm->signature, repo);
}

int gitbriCommitStageLog(
    GitbriVM* vm,
    git_repository* repo,
    const char* fileName
) {
    int r;
    // Build from HEAD so unrelated staged changes stay out of this commit
    if (
        (vm->parent && (r = git_commit_tree(&vm->base, vm->parent)) < 0) ||
        (r = git_treebuilder_new(&vm->builder, repo, vm->base)) < 0 ||
        (r = git_repository_index(&vm->index, repo)) < 0
    ) {
        return r;
    }
    return git_index_add_bypath(vm->index, fileName);
}

int gitbriCommitWrite(
    const GitbriVM* vm,
    git_repository* repo,
    const git_reference* head,
    git_reference** updated
) {
    git_oid commitId;
    const git_commit* parents[] = {vm->parent};
    int r = git_commit_create(
        &commitId,
        repo,
        NULL,
        vm->signature,
        vm->signature,
        NULL,
        "Append log entry",
        vm->tree,
        vm->parent ? 1 : 0,
        parents
    );
    if (r < 0) {
        return r;
    }
    const char* name = vm->parent ? git_reference_name(head) : git_reference_symbolic_target(head);
    const git_oid* previous = git_reference_target(head);
    const char* message = vm->parent ? "commit: Append log entry" : "commit (initial): Append log entry";
    return git_reference_create_matching(updated, repo, name, &commitId, vm->parent != NULL, previous, message);
}

int gitbriCommitWriteIndex(
    git_index* index,
    const git_reference* head,
    git_reference* updated
) {
    int r = git_index_write(index);
    if (r == 0) {
        return r;
    }

    // Restore the previous tip only if the reference still holds our commit
    git_reference* restored = NULL;
    const git_oid* previous = git_reference_target(head);
    int rollback = previous
        ? git_reference_set_target(&restored, updated, previous, "rollback: failed to write index")
        : git_reference_delete(updated);
    git_reference_free(restored);
    return rollback < 0 ? rollback : r;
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

int gitbriPullCheckFastForward(
    GitbriVM* vm,
    git_repository* repo,
    const git_reference* head,
    size_t* behind
) {
    vm->branch = git_reference_name(head);
    vm->next = git_object_id(vm->target);
    git_oid current;
    size_t ahead;
    int r;
    if (
        (r = git_transaction_new(&vm->transaction, repo)) < 0 ||
        (r = git_transaction_lock_ref(vm->transaction, vm->branch)) < 0 ||
        (r = git_reference_name_to_id(&current, repo, vm->branch)) < 0 ||
        (r = git_graph_ahead_behind(&ahead, behind, repo, &current, vm->next)) < 0
    ) {
        return r;
    }
    if (*behind > 0 && ahead > 0) {
        return GIT_ENONFASTFORWARD;
    }
    return r;
}

int gitbriPullFastForward(
    const GitbriVM* vm,
    git_repository* repo
) {
    git_checkout_options checkout = GIT_CHECKOUT_OPTIONS_INIT;
    int r;
    if (
        (r = git_transaction_set_target(vm->transaction, vm->branch, vm->next, NULL, "pull: fast-forward")) < 0 ||
        (r = git_checkout_tree(repo, vm->target, &checkout)) < 0
    ) {
        return r;
    }
    return git_transaction_commit(vm->transaction);
}

int gitbriPullFetch(
    GitbriVM* vm,
    git_repository* repo,
    git_reference** head,
    const git_fetch_options* options
) {
    git_buf remoteName = GIT_BUF_INIT;
    git_reference* upstream = NULL;
    git_remote* remote = NULL;
    int r;
    if (
        (r = git_repository_head(head, repo)) >= 0 &&
        (r = git_branch_upstream_remote(&remoteName, repo, git_reference_name(*head))) >= 0 &&
        (r = git_remote_lookup(&remote, repo, remoteName.ptr)) >= 0 &&
        (r = git_remote_fetch(remote, NULL, options, NULL)) >= 0 &&
        (r = git_branch_upstream(&upstream, *head)) >= 0
    ) {
        r = git_reference_peel(&vm->target, upstream, GIT_OBJECT_COMMIT);
    }
    git_remote_free(remote);
    git_reference_free(upstream);
    git_buf_dispose(&remoteName);
    return r;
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

#endif // GITBRI_AUX_H
