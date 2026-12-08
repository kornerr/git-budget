// C port of core/swift/DialectContext.swift

#ifndef DIALECT_CONTEXT_H
#define DIALECT_CONTEXT_H

// Field IDs are defined by the concrete context. Zero means no field.
#define DIALECT_CONTEXT_RECENT_FIELD_NONE 0

typedef struct DialectContext DialectContext;
typedef struct DialectValue DialectValue;

struct DialectContext {
    DialectContext* (*copy)(const DialectContext* ctx);
    void (*destroy)(DialectContext* ctx);
    DialectValue (*field)(
        const DialectContext* ctx,
        int field
    );
    int (*recentField)(const DialectContext* ctx);
    void (*setField)(
        DialectContext* ctx,
        int field,
        DialectValue value
    );
    void (*setRecentField)(
        DialectContext* ctx,
        int field
    );
};

typedef void (*DialectCallback)(DialectContext* ctx);

// The consumer defines DialectValue and supplies its cleanup function.
void dialectValueFree(DialectValue* v);

#endif // DIALECT_CONTEXT_H
