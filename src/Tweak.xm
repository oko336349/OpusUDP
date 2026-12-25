#import <Foundation/Foundation.h>
#import "SHMenuManager.h"
#import "SHAudioEngine.h"

%ctor {
    NSLog(@"[SayyidHusseinMenu] Loaded ✅");
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 1 * NSEC_PER_SEC),
                   dispatch_get_main_queue(), ^{
        [[SHMenuManager shared] showFloatingButton];
        [[SHAudioEngine shared] setup];
    });
}
