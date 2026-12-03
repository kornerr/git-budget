#include <git2/global.h>

#define GITBRI_IMPLEMENTATION
#include "gitbri.h"

static GitbriContext* gitbriCtx;

void allbriSetup(void) {
    gitbriCtx = gitbriContextCreate();
    var c = gitbriCtx;
    var dc = (DialectContext *)c;
    gitbriComponent()->ctrl = dialectControllerCreate(dc);
    var ctrl = gitbriComponent()->ctrl;
    gitbriRegisterShoulds(ctrl);
    gitbriRegisterEffects(ctrl);
    dialectControllerRegisterCallback(ctrl, gitbriLog);

    gitbriSet(F.didSetup, dialectValueBool(true));
}

void allbriTeardown(void) {
    dialectControllerDestroy(gitbriComponent()->ctrl);
    gitbriContextDestroy(gitbriCtx);
}

