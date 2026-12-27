//
//  CHRemote.m
//  Cyanide — compatibility shim for the Cylinder SpringBoard bridge.
//

#import "CHRemote.h"
#import "../kexploit/terminus_backend.h"

BOOL ch_remote_get_session(void) {
    return remote_call_duo_session_active() ? YES : NO;
}

int cylinder_kernel_ready(void) {
    return terminus_backend_is_ready() ? 1 : 0;
}

int cylinder_remote_ready(void) {
    return remote_call_duo_session_active() ? 1 : 0;
}
