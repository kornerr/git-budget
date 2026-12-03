#include "allbri.h"

#include <git2/global.h>
#include <limits.h>
#include <stdio.h>

#define var __auto_type

#define DIALECT_IMPLEMENTATION
#define DIALECT_STD_FUN_IMPLEMENTATION
#include "dialect.h"
#include "dialectStdFun.h"

#define DIALECT_CONTROLLER_IMPLEMENTATION
#define REGISTER_ONELINERS_IMPLEMENTATION
#include "DialectController.h"
#include "registerOneliners.h"

#define OTHER_IMPLEMENTATION
#include "other.h"

#define GITBRI_IMPLEMENTATION
#include "gitbri.h"

void allbriSetup(void) {
    var cmp = gitbriComponent();
    if (cmp->ctrl != NULL) {
        return;
    }

    var c = gitbriContextCreate();
    var ctrl = dialectControllerCreate(&c->base);
    cmp->ctrl = ctrl;
    gitbriRegisterEffects(ctrl);
    gitbriRegisterShoulds(ctrl);
    dialectControllerRegisterCallback(ctrl, gitbriLog);

    gitbriSet(F.didSetup, dialectValueBool(true));
}

void allbriTeardown(void) {
    var cmp = gitbriComponent();
    var ctrl = cmp->ctrl;
    if (ctrl == NULL) {
        return;
    }

    var c = (GitbriContext*)ctrl->context;
    if (c->resultInitGit > 0) {
        git_libgit2_shutdown();
    }
    dialectControllerDestroy(ctrl);
    gitbriContextDestroy(c);
    cmp->ctrl = NULL;
}
