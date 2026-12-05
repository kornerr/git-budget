// Define DIALECT_STD_FUN_IMPLEMENTATION in one translation unit after defining DialectValue.
// Enable the constructors your value type supports before including this header.

#ifndef DIALECT_STD_FUN_H
#define DIALECT_STD_FUN_H

#include "DialectContext.h"
#include <stdbool.h>
#include <string.h>

#if defined(DIALECT_STD_FUN_IMPLEMENTATION_BOOL)
DialectValue dialectValueBool(bool b);
#endif
#if defined(DIALECT_STD_FUN_IMPLEMENTATION_INT)
DialectValue dialectValueInt(int i);
#endif
#if defined(DIALECT_STD_FUN_IMPLEMENTATION_NONE)
DialectValue dialectValueNone(void);
#endif
#if defined(DIALECT_STD_FUN_IMPLEMENTATION_STRING)
DialectValue dialectValueString(const char* s);
#endif

#endif // DIALECT_STD_FUN_H

#if defined(DIALECT_STD_FUN_IMPLEMENTATION) && !defined(DIALECT_STD_FUN_IMPLEMENTATION_ONCE)
#define DIALECT_STD_FUN_IMPLEMENTATION_ONCE

#if defined(DIALECT_STD_FUN_IMPLEMENTATION_BOOL)
DialectValue dialectValueBool(bool b) {
    DialectValue v;
    v.kind = D_VALUE_BOOL;
    v.as.boolean = b;
    return v;
}
#endif

#if defined(DIALECT_STD_FUN_IMPLEMENTATION_INT)
DialectValue dialectValueInt(int i) {
    DialectValue v;
    v.kind = D_VALUE_INT;
    v.as.integer = i;
    return v;
}
#endif

#if defined(DIALECT_STD_FUN_IMPLEMENTATION_NONE)
DialectValue dialectValueNone(void) {
    return (DialectValue){.kind = D_VALUE_NONE};
}
#endif

#if defined(DIALECT_STD_FUN_IMPLEMENTATION_STRING)
DialectValue dialectValueString(const char* s) {
    DialectValue v;
    v.kind = D_VALUE_STRING;
    v.as.str = s != NULL ? strdup(s) : NULL;
    return v;
}
#endif

#endif // DIALECT_STD_FUN_IMPLEMENTATION
