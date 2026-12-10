#ifndef GITBRI_VM_H
#define GITBRI_VM_H

typedef struct {
    git_repository* repo;
    git_reference* head;
    git_object* target;
    git_transaction* transaction;
    const char* branch;
    const git_oid* next;

    // Commit stages also use repo.
    git_tree* base;
    git_treebuilder* builder;
    git_index* index;
    git_commit* parent;
    git_signature* signature;
    git_tree* tree;
} GitbriVM;

GitbriVM* gitbriVM(void);

#endif // GITBRI_VM_H

#if defined(GITBRI_VM_IMPLEMENTATION) && !defined(GITBRI_VM_IMPLEMENTATION_ONCE)
#define GITBRI_VM_IMPLEMENTATION_ONCE

GitbriVM* gitbriVM(void) {
    static GitbriVM vm;
    return &vm;
}

#endif // GITBRI_VM_IMPLEMENTATION
