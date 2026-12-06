#ifndef OTHER_H
#define OTHER_H

#include "DialectContext.h"
#include <stdlib.h>
#include <string.h>

char* otherCopyString(const char* value);
void otherLog(
    DialectContext* dc,
    const char* prefix
);
void otherReplaceString(
    char** field,
    const char* value
);

#if defined(OTHER_IMPLEMENTATION)

char* otherCopyString(const char* value) {
    return value != NULL ? strdup(value) : NULL;
}

void otherLog(
    DialectContext* dc,
    const char* prefix
) {
    int key = dc->recentField(dc);
    var value = dc->field(dc, key);
    char number[sizeof(int) * CHAR_BIT + 2];
    const char* text = "";
    if (value.kind == D_VALUE_BOOL) {
        text = value.as.boolean ? "true" : "false";
    }
    else if (value.kind == D_VALUE_INT) {
        snprintf(number, sizeof(number), "%d", value.as.integer);
        text = number;
    }
    else if (value.kind == D_VALUE_STRING) {
        text = value.as.str;
    }
    fprintf(
        stderr,
        "ИГР %s k/v: '%s'/'%s'\n",
        prefix,
        dialectFString(key),
        text ? text : ""
    );
    dialectValueFree(&value);
}

void otherReplaceString(
    char** field,
    const char* value
) {
    char* copy = otherCopyString(value);
    free(*field);
    *field = copy;
}

#endif // OTHER_IMPLEMENTATION

#endif // OTHER_H
