#ifndef DIALECT_H
#define DIALECT_H

#include "../diabri/DialectContext.h"
#include "../diabri/DialectController.h"
#include "../diabri/registerOneliners.h"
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
#include "../diabri/dialectStdFun.h"

// F declaration

extern const struct {
    int didLaunch;
    int didSetup;
    int resultInitGit;
    int willInitGit;
} F;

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

#endif // DIALECT_H
