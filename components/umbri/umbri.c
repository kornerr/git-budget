#include "umbri.h"

#include <git2.h>
#include <limits.h>
#include <stdio.h>

#define var __auto_type
#include "gitbriAux.h"

#define OTHER_IMPLEMENTATION
#include "other.h"

#define DIALECT_IMPLEMENTATION
#define DIALECT_STD_FUN_IMPLEMENTATION
#include "dialect.h"
#include "dialectStdFun.h"

#define DIALECT_CONTROLLER_IMPLEMENTATION
#define REGISTER_ONELINERS_IMPLEMENTATION
#include "DialectController.h"
#include "registerOneliners.h"

#define GITBRI_VM_IMPLEMENTATION
#include "gitbriVM.h"

#define GITBRI_EFFECT_IMPLEMENTATION
#include "gitbriEffect.h"

#define GITBRI_IMPLEMENTATION
#include "gitbri.h"

void umbriSetup(void) {
    var c = gitbriContextCreate();
    var ctrl = dialectControllerCreate((DialectContext*)c);
    gitbriComponent()->ctrl = ctrl;
    gitbriRegisterEffects(ctrl);
    gitbriRegisterShoulds(ctrl);
    dialectControllerRegisterCallback(ctrl, gitbriLog);
}

void umbriSetupGitbriFieldCallback(
    int field,
    DialectCallback cb
) {
    var ctrl = gitbriComponent()->ctrl;
    dialectControllerRegisterFieldCallback(ctrl, field, cb);
}

void umbriTeardown(void) {
    var cmp = gitbriComponent();
    var ctrl = cmp->ctrl;
    var c = (GitbriContext*)ctrl->context;
    git_libgit2_shutdown();
    dialectControllerDestroy(ctrl);
    gitbriContextDestroy(c);
    cmp->ctrl = NULL;
}
