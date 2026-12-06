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
    int password;
    int repository;
    int resultClone;
    int resultInitGit;
    int skipCertValidation;
    int username;
    int willClone;
    int willCloneRepository;
    int willInitGit;
} DialectFields;

extern const DialectFields F;

const char* dialectFString(int field);

// State

typedef struct {
    DialectContext base;

    bool didLaunch;
    bool didSetup;
    char* dstDir;
    char* password;
    char* repository;
    int resultClone;
    int resultInitGit;
    bool skipCertValidation;
    char* username;
    bool willClone;
    bool willCloneRepository;
    bool willInitGit;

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

DialectContext* shouldChangeDidLaunch(DialectContext* dc);
DialectContext* shouldChangeWillInitGit(DialectContext* dc);

#endif // DIALECT_H

#if defined(DIALECT_IMPLEMENTATION) && !defined(DIALECT_IMPLEMENTATION_ONCE)
#define DIALECT_IMPLEMENTATION_ONCE

static void gitbriWillCloneRepository(DialectContext* dc);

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
    .password = 6,
    .repository = 7,
    .resultClone = 8,
    .resultInitGit = 3,
    .skipCertValidation = 9,
    .username = 10,
    .willClone = 11,
    .willCloneRepository = 12,
    .willInitGit = 4,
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
    if (field == F.password) {
        return "password";
    }
    if (field == F.repository) {
        return "repository";
    }
    if (field == F.resultClone) {
        return "resultClone";
    }
    if (field == F.resultInitGit) {
        return "resultInitGit";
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
    if (field == F.willCloneRepository) {
        return "willCloneRepository";
    }
    if (field == F.willInitGit) {
        return "willInitGit";
    }
    if (field == DIALECT_CONTEXT_RECENT_FIELD_NONE) {
        return "none";
    }

    return "unknown-field-name";
}

static char* gitbriCopyString(const char* value) {
    return value != NULL ? strdup(value) : NULL;
}

static void gitbriReplaceString(
    char** field,
    const char* value
) {
    char* copy = gitbriCopyString(value);
    free(*field);
    *field = copy;
}

DialectContext* gitbriContextCopy(const DialectContext* dc) {
    var orig = (const GitbriContext*)dc;
    var copy = gitbriContextCreate();
    *copy = *orig;
    copy->dstDir = gitbriCopyString(orig->dstDir);
    copy->password = gitbriCopyString(orig->password);
    copy->repository = gitbriCopyString(orig->repository);
    copy->username = gitbriCopyString(orig->username);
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
    else if (field == F.password) {
        return dialectValueString(c->password);
    }
    else if (field == F.repository) {
        return dialectValueString(c->repository);
    }
    else if (field == F.resultClone) {
        return dialectValueInt(c->resultClone);
    }
    else if (field == F.resultInitGit) {
        return dialectValueInt(c->resultInitGit);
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
    else if (field == F.willCloneRepository) {
        return dialectValueBool(c->willCloneRepository);
    }
    else if (field == F.willInitGit) {
        return dialectValueBool(c->willInitGit);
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
        gitbriReplaceString(&c->dstDir, value.as.str);
    }
    else if (field == F.password) {
        gitbriReplaceString(&c->password, value.as.str);
    }
    else if (field == F.repository) {
        gitbriReplaceString(&c->repository, value.as.str);
    }
    else if (field == F.resultClone) {
        c->resultClone = value.as.integer;
    }
    else if (field == F.resultInitGit) {
        c->resultInitGit = value.as.integer;
    }
    else if (field == F.skipCertValidation) {
        c->skipCertValidation = value.as.boolean;
    }
    else if (field == F.username) {
        gitbriReplaceString(&c->username, value.as.str);
    }
    else if (field == F.willClone) {
        c->willClone = value.as.boolean;
    }
    else if (field == F.willCloneRepository) {
        c->willCloneRepository = value.as.boolean;
    }
    else if (field == F.willInitGit) {
        c->willInitGit = value.as.boolean;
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

static DialectContext* shouldChangeWillCloneRepository(DialectContext* dc) {
    var c = (GitbriContext*)dc;
    if (
        c->recentField == F.willClone &&
        c->willClone
    ) {
        c->willCloneRepository = true;
        c->recentField = F.willCloneRepository;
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
        {F.willCloneRepository, gitbriWillCloneRepository},
        {F.willInitGit, gitbriWillInitGit},
    };
    dialectRegisterOneliners(ctrl, oneliners, sizeof(oneliners) / sizeof(oneliners[0]));
}

void gitbriRegisterShoulds(DialectController* ctrl) {
    dialectControllerRegisterFunction(ctrl, shouldChangeDidLaunch);
    dialectControllerRegisterFunction(ctrl, shouldChangeWillCloneRepository);
    dialectControllerRegisterFunction(ctrl, shouldChangeWillInitGit);
}

#endif // DIALECT_IMPLEMENTATION
