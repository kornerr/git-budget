#ifndef GITBRI_H
#define GITBRI_H

#include "DialectController.h"

// Component

typedef struct {
    DialectController* ctrl;
} GitbriComponent;

GitbriComponent* gitbriComponent(void);
void gitbriLog(DialectContext* dc);
void gitbriWillClone(DialectContext* dc);
void gitbriWillInitGit(DialectContext* dc);

#endif // GITBRI_H

#if defined(GITBRI_IMPLEMENTATION) && !defined(GITBRI_IMPLEMENTATION_ONCE)
#define GITBRI_IMPLEMENTATION_ONCE

static int gitbriCloneCertificateCheck(
    git_cert* cert,
    int valid,
    const char* host,
    void* payload
) {
    (void)valid;
    (void)host;
    (void)payload;
    return cert->cert_type == GIT_CERT_HOSTKEY_LIBSSH2 ? GIT_PASSTHROUGH : 0;
}

static int gitbriCloneCredentials(
    git_credential** out,
    const char* url,
    const char* usernameFromURL,
    unsigned int allowed,
    void* payload
) {
    (void)url;
    (void)usernameFromURL;
    if (!(allowed & GIT_CREDENTIAL_USERPASS_PLAINTEXT)) {
        return GIT_PASSTHROUGH;
    }
    var c = (const GitbriContext*)payload;
    return git_credential_userpass_plaintext_new(out, c->username, c->password ? c->password : "");
}

void gitbriWillClone(DialectContext* dc) {
    var c = (const GitbriContext*)dc;
    if (
        !c->repository || !*c->repository ||
        !c->dstDir || !*c->dstDir
    ) {
        gitbriSet(F.resultClone, dialectValueInt(GIT_EINVALIDSPEC));
        return;
    }

    git_clone_options options = GIT_CLONE_OPTIONS_INIT;
    options.fetch_opts.callbacks.payload = dc;
    if (c->username && *c->username) {
        options.fetch_opts.callbacks.credentials = gitbriCloneCredentials;
    }
    if (c->skipCertValidation) {
        options.fetch_opts.callbacks.certificate_check = gitbriCloneCertificateCheck;
    }

    git_repository* repo = NULL;
    int result = git_clone(&repo, c->repository, c->dstDir, &options);
    git_repository_free(repo);
    gitbriSet(F.resultClone, dialectValueInt(result));
}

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

void gitbriWillInitGit(DialectContext* dc) {
    (void)dc;
    int res = git_libgit2_init();
    gitbriSet(F.resultInitGit, dialectValueInt(res));
}

#endif // GITBRI_IMPLEMENTATION
