#ifndef GITBRI_AUX_H
#define GITBRI_AUX_H

static int gitbriSkipCertValidation(
    git_cert* cert,
    int valid,
    const char* host,
    void* payload
) {
    (void)cert;
    (void)valid;
    (void)host;
    (void)payload;
    return 0;
}

static int gitbriCredentials(
    git_credential** out,
    const char* url,
    const char* usernameFromURL,
    unsigned int allowedMask,
    void* payload
) {
    (void)url;
    (void)usernameFromURL;
    (void)allowedMask;
    var c = (const GitbriContext*)payload;
    return git_credential_userpass_plaintext_new(out, c->username, c->password);
}

static void gitbriResetCallbacks(
    git_remote_callbacks* callbacks,
    DialectContext* dc
) {
    var c = (const GitbriContext*)dc;
    callbacks->payload = dc;
    if (*c->username) {
        callbacks->credentials = gitbriCredentials;
    }
    if (c->skipCertValidation) {
        callbacks->certificate_check = gitbriSkipCertValidation;
    }
}

#endif // GITBRI_AUX_H
