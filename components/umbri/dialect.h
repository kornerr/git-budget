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
    int resultInitGit;
    int willInitGit;
} DialectFields;

extern const DialectFields F;

const char* dialectFString(int field);

// State

typedef struct {
    DialectContext base;

    bool didLaunch;
    bool didSetup;
    int resultInitGit;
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
void gitbriSet(
    int field,
    DialectValue value
);

DialectContext* shouldChangeDidLaunch(DialectContext* dc);
DialectContext* shouldChangeWillInitGit(DialectContext* dc);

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
    .resultInitGit = 3,
    .willInitGit = 4,
};

const char* dialectFString(int field) {
    if (field == F.didLaunch) {
        return "didLaunch";
    }
    if (field == F.didSetup) {
        return "didSetup";
    }
    if (field == F.resultInitGit) {
        return "resultInitGit";
    }
    if (field == F.willInitGit) {
        return "willInitGit";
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
    else if (field == F.resultInitGit) {
        return dialectValueInt(c->resultInitGit);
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
    else if (field == F.resultInitGit) {
        c->resultInitGit = value.as.integer;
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
        {F.willInitGit, gitbriWillInitGit},
    };
    dialectRegisterOneliners(ctrl, oneliners, sizeof(oneliners) / sizeof(oneliners[0]));
}

void gitbriRegisterShoulds(DialectController* ctrl) {
    dialectControllerRegisterFunction(ctrl, shouldChangeDidLaunch);
    dialectControllerRegisterFunction(ctrl, shouldChangeWillInitGit);
}

#endif // DIALECT_IMPLEMENTATION
