//
//  CHRemote.h
//  Cyanide — compatibility shim for the Cylinder SpringBoard bridge.
//
//  Maps the CHRemote helper calls used by CLSpringBoardBridge.m onto
//  Cyanide's existing RemoteCall + remote_objc helpers.
//

#ifndef CYANIDE_CYLINDER_CHREMOTE_H
#define CYANIDE_CYLINDER_CHREMOTE_H

#import <Foundation/Foundation.h>
#import "../TaskRop/RemoteCall.h"
#import "../tweaks/remote_objc.h"

#ifdef __cplusplus
extern "C" {
#endif

BOOL ch_remote_get_session(void);
int cylinder_kernel_ready(void);
int cylinder_remote_ready(void);

#ifdef __cplusplus
}
#endif

static inline void ch_remote_set_session(id proc) {
    (void)proc;
}

#endif /* CYANIDE_CYLINDER_CHREMOTE_H */
