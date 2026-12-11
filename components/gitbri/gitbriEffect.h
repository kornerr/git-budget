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
    git_repository* repo = NULL;
    git_reference* head = NULL;
    git_reference* updated = NULL;
    git_commit* parent = NULL;
    git_tree* base = NULL;
    git_treebuilder* builder = NULL;
    git_index* index = NULL;
    git_tree* tree = NULL;
    int r = git_repository_open_ext(&repo, c->dstDir, GIT_REPOSITORY_OPEN_NO_SEARCH, NULL);
    r = r >= 0 && git_repository_state(repo) != GIT_REPOSITORY_STATE_NONE ? GIT_EUNMERGED : r;
    r = r >= 0 ? gitbriCommitParent(&parent, &head, repo) : r;
    // Build from HEAD so unrelated staged changes stay out of this commit
    r = r >= 0 && parent ? git_commit_tree(&base, parent) : r;
    r = r >= 0 ? git_treebuilder_new(&builder, repo, base) : r;
    r = r >= 0 ? gitbriCommitStageLog(&index, repo, c->fileName) : r;
    r = r >= 0 ? gitbriCommitPrepare(&tree, repo, base, builder, index, c->fileName) : r;
    // An unchanged commit tree leaves tree empty
    r = r >= 0 && tree ? gitbriCommitWrite(&updated, repo, head, parent, tree) : r;
    r = r >= 0 && updated ? gitbriCommitWriteIndex(index, head, updated) : r;

    git_reference_free(updated);
    git_reference_free(head);
    git_tree_free(tree);
    git_treebuilder_free(builder);
    git_index_free(index);
    git_tree_free(base);
    git_commit_free(parent);
    git_repository_free(repo);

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

    git_repository* repo = NULL;
    git_reference* head = NULL;
    git_object* target = NULL;
    git_transaction* transaction = NULL;
    size_t behind = 0;
    int r = git_repository_open_ext(&repo, c->dstDir, GIT_REPOSITORY_OPEN_NO_SEARCH, NULL);
    r = r >= 0 ? gitbriPullFetch(&target, repo, &head, &options) : r;
    const char* branch = r >= 0 ? git_reference_name(head) : NULL;
    const git_oid* next = r >= 0 ? git_object_id(target) : NULL;
    r = r >= 0 ? gitbriPullCheckFastForward(&transaction, repo, branch, next, &behind) : r;
    r = r >= 0 && behind > 0 ? gitbriPullFastForward(transaction, repo, branch, next, target) : r;

    git_transaction_free(transaction);
    git_object_free(target);
    git_reference_free(head);
    git_repository_free(repo);

    gitbriSet(F.resultPull, dialectValueInt(r));
}

#endif // GITBRI_EFFECT_IMPLEMENTATION
