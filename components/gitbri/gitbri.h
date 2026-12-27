#ifndef GITBRI_H
#define GITBRI_H

#include "DialectController.h"
#include "gitbriConst.h"
#include "gitbriEffect.h"

// Component

typedef struct {
    DialectController* ctrl;
} GitbriComponent;

GitbriComponent* gitbriComponent(void);
void gitbriLog(DialectContext* dc);

#endif // GITBRI_H

#if defined(GITBRI_IMPLEMENTATION) && !defined(GITBRI_IMPLEMENTATION_ONCE)
#define GITBRI_IMPLEMENTATION_ONCE

GitbriComponent* gitbriComponent(void) {
    static GitbriComponent cmp;
    return &cmp;
}

void gitbriLog(DialectContext* dc) {
    if (dc->recentField(dc) == F.password) {
        fprintf(stderr, "ИГР Gitbri k/v: 'password'/'<redacted>'\n");
        return;
    }
    otherLog(dc, "Gitbri");
}

#endif // GITBRI_IMPLEMENTATION
