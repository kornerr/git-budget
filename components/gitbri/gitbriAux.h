#ifndef GITBRI_AUX_H
#define GITBRI_AUX_H

int gitbriSkipCertValidation(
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
    git_tree** tree,
    git_repository* repo,
    const git_tree* base,
    git_treebuilder* builder,
    git_index* index,
    const char* fileName
) {
    const git_index_entry* entry = git_index_get_bypath(index, fileName, 0);
    git_oid treeId;
    int r = git_treebuilder_insert(NULL, builder, fileName, &entry->id, entry->mode);
    r = r < 0 ? r : git_treebuilder_write(&treeId, builder);
    if (r < 0) {
        return r;
    }
    if (base && git_oid_equal(&treeId, git_tree_id(base))) {
        return GITBRI_NOTHING_TO_COMMIT;
    }
    return git_tree_lookup(tree, repo, &treeId);
}

int gitbriCommitSignature(
    git_signature** signature,
    git_repository* repo,
    char* username
) {
    if (!username || !*username) {
        return git_signature_default(signature, repo);
    }
    if (strpbrk(username, "<>\r\n")) {
        return GIT_EINVALID;
    }
    git_signature identity = {
        .name = username,
        .email = "",
        .when = {.time = time(NULL)},
    };
    return git_signature_dup(signature, &identity);
}

int gitbriCommitStageLog(
    git_index** index,
    git_repository* repo,
    const char* fileName
) {
    int r = git_repository_index(index, repo);
    return r < 0 ? r : git_index_add_bypath(*index, fileName);
}

int gitbriCommitWrite(
    git_reference** updated,
    git_repository* repo,
    const git_reference* head,
    const git_commit* parent,
    const git_tree* tree,
    const git_signature* signature
) {
    git_oid commitId;
    const git_commit* parents[] = {parent};
    int r = git_commit_create(
        &commitId,
        repo,
        NULL,
        signature,
        signature,
        NULL,
        "Append log entry",
        tree,
        parent ? 1 : 0,
        parents
    );
    if (r < 0) {
        return r;
    }
    const char* name = parent ? git_reference_name(head) : git_reference_symbolic_target(head);
    const git_oid* previous = git_reference_target(head);
    const char* message = parent ? "commit: Append log entry" : "commit (initial): Append log entry";
    return git_reference_create_matching(updated, repo, name, &commitId, parent != NULL, previous, message);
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

int gitbriCredentials(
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
    git_transaction** transaction,
    git_repository* repo,
    const char* branch,
    const git_oid* next,
    size_t* behind
) {
    git_oid current;
    size_t ahead;
    int r;
    if (
        (r = git_transaction_new(transaction, repo)) < 0 ||
        (r = git_transaction_lock_ref(*transaction, branch)) < 0 ||
        (r = git_reference_name_to_id(&current, repo, branch)) < 0 ||
        (r = git_graph_ahead_behind(&ahead, behind, repo, &current, next)) < 0
    ) {
        return r;
    }
    if (*behind > 0 && ahead > 0) {
        return GIT_ENONFASTFORWARD;
    }
    return r;
}

int gitbriPullFastForward(
    git_transaction* transaction,
    git_repository* repo,
    const char* branch,
    const git_oid* next,
    git_object* target
) {
    git_checkout_options checkout = GIT_CHECKOUT_OPTIONS_INIT;
    int r;
    if (
        (r = git_transaction_set_target(transaction, branch, next, NULL, "pull: fast-forward")) < 0 ||
        (r = git_checkout_tree(repo, target, &checkout)) < 0
    ) {
        return r;
    }
    return git_transaction_commit(transaction);
}

int gitbriPullFetch(
    git_object** target,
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
        r = git_reference_peel(target, upstream, GIT_OBJECT_COMMIT);
    }
    git_remote_free(remote);
    git_reference_free(upstream);
    git_buf_dispose(&remoteName);
    return r;
}

int gitbriPushBranch(
    git_remote* remote,
    const char* branch,
    const char* upstream,
    const git_push_options* options
) {
    size_t size = strlen(branch) + strlen(upstream) + 2;
    char* refspec = malloc(size);
    if (!refspec) {
        return GIT_ERROR;
    }
    snprintf(refspec, size, "%s:%s", branch, upstream);
    git_strarray refs = {&refspec, 1};
    int r = git_remote_push(remote, &refs, options);
    free(refspec);
    return r;
}

int gitbriPushRemote(
    git_remote** remote,
    git_repository* repo,
    const char* branch
) {
    git_buf name = GIT_BUF_INIT;
    int r = git_branch_upstream_remote(&name, repo, branch);
    r = r >= 0 ? git_remote_lookup(remote, repo, name.ptr) : r;
    git_buf_dispose(&name);
    return r;
}

int gitbriPushUpdateReference(
    const char* ref,
    const char* status,
    void* payload
) {
    (void)ref;
    (void)payload;
    return status ? GIT_EUSER : 0;
}

void gitbriResetCallbacks(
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

int gitbriSkipCertValidation(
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
