#ifndef UMBRI_H
#define UMBRI_H

#include "dialect.h"
#include "gitbri.h"

void umbriSetup(void);
void umbriSetupGitbriFieldCallback(
    int field,
    DialectCallback cb
);
void umbriTeardown(void);

#endif // UMBRI_H
