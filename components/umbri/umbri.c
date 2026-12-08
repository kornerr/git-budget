#include "umbri.h"

#include <git2/branch.h>
#include <git2/buffer.h>
#include <git2/cert.h>
#include <git2/checkout.h>
#include <git2/clone.h>
#include <git2/credential.h>
#include <git2/errors.h>
#include <git2/global.h>
#include <git2/graph.h>
#include <git2/object.h>
#include <git2/refs.h>
#include <git2/remote.h>
#include <git2/repository.h>
#include <git2/transaction.h>
#include <limits.h>
#include <stdio.h>

#define var __auto_type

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
