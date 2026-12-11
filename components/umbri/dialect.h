#ifndef DIALECT_H
#define DIALECT_H

#include "DialectContext.h"
#include "DialectController.h"
#include "registerOneliners.h"
#include <stdbool.h>
#include <stdlib.h>
#include <string.h>

typedef enum {
    D_VALUE_BOOL,
    D_VALUE_INT,
    D_VALUE_STRING,
} DialectValueKind;

struct DialectValue {
    DialectValueKind kind;
    union {
        bool boolean;
        int integer;
        char* str; // owned copy when kind == D_VALUE_STRING
    } as;
};

#define DIALECT_STD_FUN_IMPLEMENTATION_BOOL
#define DIALECT_STD_FUN_IMPLEMENTATION_INT
#define DIALECT_STD_FUN_IMPLEMENTATION_STRING
#include "dialectStdFun.h"

// F declaration

typedef struct {
    int didLaunch;
    int didSetup;
    int dstDir;
    int fileName;
    int password;
    int repository;
    int resultClone;
    int resultCommit;
    int resultInitGit;
    int resultPull;
    int resultPush;
    int skipCertValidation;
    int username;
    int willClone;
    int willCommit;
    int willInitGit;
    int willPull;
    int willPush;
} DialectFields;

extern const DialectFields F;

const char* dialectFString(int field);

// State

typedef struct {
    DialectContext base;

    bool didLaunch;
    bool didSetup;
    char* dstDir;
    char* fileName;
    char* password;
    char* repository;
    int resultClone;
    int resultCommit;
    int resultInitGit;
    int resultPull;
    int resultPush;
    bool skipCertValidation;
    char* username;
    bool willClone;
    bool willCommit;
    bool willInitGit;
    bool willPull;
    bool willPush;

    int recentField;
} GitbriContext;

// Forward declarations of "methods"

DialectContext* gitbriContextCopy(const DialectContext* dc);
GitbriContext* gitbriContextCreate(void);
void gitbriContextDestroy(GitbriContext* c);
void gitbriContextDestroyBase(DialectContext* dc);
DialectValue gitbriContextField(
    const DialectContext* dc,
    int field
);
int gitbriContextRecentField(const DialectContext* dc);
void gitbriContextSetField(
    DialectContext* dc,
    int field,
    DialectValue value
);
void gitbriContextSetRecentField(
    DialectContext* dc,
    int field
);

void gitbriRegisterEffects(DialectController* ctrl);
void gitbriRegisterShoulds(DialectController* ctrl);
// Consumes the value, including any string allocation it owns.
void gitbriSet(
    int field,
    DialectValue value
);

#endif // DIALECT_H

#if defined(DIALECT_IMPLEMENTATION) && !defined(DIALECT_IMPLEMENTATION_ONCE)
#define DIALECT_IMPLEMENTATION_ONCE

void dialectValueFree(DialectValue* v) {
    if (
        v != NULL &&
        v->kind == D_VALUE_STRING
    ) {
        free(v->as.str);
        v->as.str = NULL;
    }
}

// F implementation

const DialectFields F = {
    .didLaunch = 1,
    .didSetup = 2,
    .dstDir = 5,
    .fileName = 16,
    .password = 6,
    .repository = 7,
    .resultClone = 8,
    .resultCommit = 14,
    .resultInitGit = 3,
    .resultPull = 12,
    .resultPush = 17,
    .skipCertValidation = 9,
    .username = 10,
    .willClone = 11,
    .willCommit = 15,
    .willInitGit = 4,
    .willPull = 13,
    .willPush = 18,
};

const char* dialectFString(int field) {
    if (field == F.didLaunch) {
        return "didLaunch";
    }
    if (field == F.didSetup) {
        return "didSetup";
    }
    if (field == F.dstDir) {
        return "dstDir";
    }
    if (field == F.fileName) {
        return "fileName";
    }
    if (field == F.password) {
        return "password";
    }
    if (field == F.repository) {
        return "repository";
    }
    if (field == F.resultClone) {
        return "resultClone";
    }
    if (field == F.resultCommit) {
        return "resultCommit";
    }
    if (field == F.resultInitGit) {
        return "resultInitGit";
    }
    if (field == F.resultPull) {
        return "resultPull";
    }
    if (field == F.resultPush) {
        return "resultPush";
    }
    if (field == F.skipCertValidation) {
        return "skipCertValidation";
    }
    if (field == F.username) {
        return "username";
    }
    if (field == F.willClone) {
        return "willClone";
    }
    if (field == F.willCommit) {
        return "willCommit";
    }
    if (field == F.willInitGit) {
        return "willInitGit";
    }
    if (field == F.willPull) {
        return "willPull";
    }
    if (field == F.willPush) {
        return "willPush";
    }
    if (field == DIALECT_CONTEXT_RECENT_FIELD_NONE) {
        return "none";
    }

    return "unknown-field-name";
}

DialectContext* gitbriContextCopy(const DialectContext* dc) {
    var orig = (const GitbriContext*)dc;
    var copy = gitbriContextCreate();
    *copy = *orig;
    copy->dstDir = otherCopyString(orig->dstDir);
    copy->fileName = otherCopyString(orig->fileName);
    copy->password = otherCopyString(orig->password);
    copy->repository = otherCopyString(orig->repository);
    copy->username = otherCopyString(orig->username);
    return (DialectContext*)copy;
}

GitbriContext* gitbriContextCreate(void) {
    var inst = (GitbriContext*)malloc(sizeof(GitbriContext));
    if (inst == NULL) {
        abort();
    }
    *inst = (GitbriContext){
        .base = {
            .copy = gitbriContextCopy,
            .destroy = gitbriContextDestroyBase,
            .field = gitbriContextField,
            .recentField = gitbriContextRecentField,
            .setField = gitbriContextSetField,
            .setRecentField = gitbriContextSetRecentField,
        },
        .recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE,
    };

    return inst;
}

void gitbriContextDestroy(GitbriContext* c) {
    free(c->dstDir);
    free(c->fileName);
    free(c->password);
    free(c->repository);
    free(c->username);
    free(c);
}

void gitbriContextDestroyBase(DialectContext* dc) {
    gitbriContextDestroy((GitbriContext*)dc);
}

DialectValue gitbriContextField(
    const DialectContext* dc,
    int field
) {
    var c = (const GitbriContext*)dc;

    if (field == F.didLaunch) {
        return dialectValueBool(c->didLaunch);
    }
    else if (field == F.didSetup) {
        return dialectValueBool(c->didSetup);
    }
    else if (field == F.dstDir) {
        return dialectValueString(c->dstDir);
    }
    else if (field == F.fileName) {
        return dialectValueString(c->fileName);
    }
    else if (field == F.password) {
        return dialectValueString(c->password);
    }
    else if (field == F.repository) {
        return dialectValueString(c->repository);
    }
    else if (field == F.resultClone) {
        return dialectValueInt(c->resultClone);
    }
    else if (field == F.resultCommit) {
        return dialectValueInt(c->resultCommit);
    }
    else if (field == F.resultInitGit) {
        return dialectValueInt(c->resultInitGit);
    }
    else if (field == F.resultPull) {
        return dialectValueInt(c->resultPull);
    }
    else if (field == F.resultPush) {
        return dialectValueInt(c->resultPush);
    }
    else if (field == F.skipCertValidation) {
        return dialectValueBool(c->skipCertValidation);
    }
    else if (field == F.username) {
        return dialectValueString(c->username);
    }
    else if (field == F.willClone) {
        return dialectValueBool(c->willClone);
    }
    else if (field == F.willCommit) {
        return dialectValueBool(c->willCommit);
    }
    else if (field == F.willInitGit) {
        return dialectValueBool(c->willInitGit);
    }
    else if (field == F.willPull) {
        return dialectValueBool(c->willPull);
    }
    else if (field == F.willPush) {
        return dialectValueBool(c->willPush);
    }

    return dialectValueString("unknown-field-name");
}

int gitbriContextRecentField(const DialectContext* dc) {
    return ((const GitbriContext*)dc)->recentField;
}

void gitbriContextSetField(
    DialectContext* dc,
    int field,
    DialectValue value
) {
    var c = (GitbriContext*)dc;

    if (field == F.didLaunch) {
        c->didLaunch = value.as.boolean;
    }
    else if (field == F.didSetup) {
        c->didSetup = value.as.boolean;
    }
    else if (field == F.dstDir) {
        otherReplaceString(&c->dstDir, value.as.str);
    }
    else if (field == F.fileName) {
        otherReplaceString(&c->fileName, value.as.str);
    }
    else if (field == F.password) {
        otherReplaceString(&c->password, value.as.str);
    }
    else if (field == F.repository) {
        otherReplaceString(&c->repository, value.as.str);
    }
    else if (field == F.resultClone) {
        c->resultClone = value.as.integer;
    }
    else if (field == F.resultCommit) {
        c->resultCommit = value.as.integer;
    }
    else if (field == F.resultInitGit) {
        c->resultInitGit = value.as.integer;
    }
    else if (field == F.resultPull) {
        c->resultPull = value.as.integer;
    }
    else if (field == F.resultPush) {
        c->resultPush = value.as.integer;
    }
    else if (field == F.skipCertValidation) {
        c->skipCertValidation = value.as.boolean;
    }
    else if (field == F.username) {
        otherReplaceString(&c->username, value.as.str);
    }
    else if (field == F.willClone) {
        c->willClone = value.as.boolean;
    }
    else if (field == F.willCommit) {
        c->willCommit = value.as.boolean;
    }
    else if (field == F.willInitGit) {
        c->willInitGit = value.as.boolean;
    }
    else if (field == F.willPull) {
        c->willPull = value.as.boolean;
    }
    else if (field == F.willPush) {
        c->willPush = value.as.boolean;
    }
}

void gitbriContextSetRecentField(
    DialectContext* dc,
    int field
) {
    ((GitbriContext*)dc)->recentField = field;
}

void gitbriSet(
    int field,
    DialectValue value
) {
    var ctrl = gitbriComponent()->ctrl;
    dialectControllerSet(ctrl, field, value);
    dialectValueFree(&value);
}

// Should functions

DialectContext* shouldChangeDidLaunch(DialectContext* dc) {
    var c = (GitbriContext*)dc;
    if (
        c->recentField == F.didSetup &&
        !c->didLaunch
    ) {
        c->didLaunch = true;
        c->recentField = F.didLaunch;
        return dc;
    }

    c->recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE;
    return dc;
}

DialectContext* shouldChangeWillInitGit(DialectContext* dc) {
    var c = (GitbriContext*)dc;
    if (c->recentField == F.didLaunch) {
        c->willInitGit = true;
        c->recentField = F.willInitGit;
        return dc;
    }

    c->recentField = DIALECT_CONTEXT_RECENT_FIELD_NONE;
    return dc;
}

void gitbriRegisterEffects(DialectController* ctrl) {
    const DialectOneliner oneliners[] = {
        {F.willClone, gitbriWillClone},
        {F.willCommit, gitbriWillCommit},
        {F.willInitGit, gitbriWillInitGit},
        {F.willPull, gitbriWillPull},
        {F.willPush, gitbriWillPush},
    };
    dialectRegisterOneliners(ctrl, oneliners, sizeof(oneliners) / sizeof(oneliners[0]));
}

void gitbriRegisterShoulds(DialectController* ctrl) {
    dialectControllerRegisterFunction(ctrl, shouldChangeDidLaunch);
    dialectControllerRegisterFunction(ctrl, shouldChangeWillInitGit);
}

#endif // DIALECT_IMPLEMENTATION
