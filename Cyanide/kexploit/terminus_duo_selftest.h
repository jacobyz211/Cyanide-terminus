#import <Foundation/Foundation.h>
#import <sys/types.h>

NS_ASSUME_NONNULL_BEGIN

BOOL TerminusDuoRemoteCallSupported(void);
BOOL TerminusDuoRemoteCallSelfTest(pid_t * _Nullable remotePidOut,
                                   NSString * _Nullable * _Nullable errorOut);
BOOL TerminusDuoFiveIconDemo(NSString * _Nullable * _Nullable errorOut);
BOOL TerminusDuoMemoryProbe(NSString * _Nullable * _Nullable errorOut);
BOOL TerminusDuoGeneralSessionActive(void);
BOOL TerminusDuoGeneralSessionStart(NSString * _Nullable * _Nullable errorOut);
void TerminusDuoGeneralSessionStop(void);
BOOL TerminusDuoGeneralSelfTest(NSString * _Nullable * _Nullable errorOut);

NS_ASSUME_NONNULL_END
