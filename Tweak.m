#import <Foundation/Foundation.h>
#import "DLGMem.h"
#import "RemoteLog.h"

bool enabledFor(NSString* appBundleID) {
	NSDictionary* prefs = [NSDictionary dictionaryWithContentsOfFile:@"/var/jb/var/mobile/Library/Preferences/dev.mineek.memedit.plist"];
	return [prefs[@"apps"] containsObject:appBundleID];
}

__attribute__((constructor))
static void entry() {
    NSString* appBundleID = [[NSBundle mainBundle] bundleIdentifier];
	if (!enabledFor(appBundleID)) {
        return;
	}
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        RLog(@"Entry with tweak built on %@", @__DATE__);
        [[[DLGMem alloc] init] launchDLGMem];
    });
}
