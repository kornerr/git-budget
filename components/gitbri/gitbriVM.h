#ifndef GITBRI_VM_H
#define GITBRI_VM_H

typedef struct {
    git_tree* base;
    const char* branch;
    git_treebuilder* builder;
    git_index* index;
    const git_oid* next;
    git_commit* parent;
    git_signature* signature;
    git_object* target;
    git_transaction* transaction;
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
