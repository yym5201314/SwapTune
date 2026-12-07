#import <Preferences/PSListController.h>
#import <Preferences/PSSpecifier.h>
#import "SwapTuneSystemInfo.h"

@interface SwapTuneSystemInfoRootListController : PSListController
@end

@implementation SwapTuneSystemInfoRootListController

- (NSArray *)specifiers {
    if (_specifiers == nil) {
        _specifiers = [self loadSpecifiersFromPlistName:@"SwapTuneSystemInfoRoot" target:self];
    }
    return _specifiers;
}

- (NSString *)swaptune_system_info_value:(PSSpecifier *)specifier {
    NSString *key = [specifier propertyForKey:@"key"];
    if ([key isEqualToString:@"model"] || [key isEqualToString:@"darwin"]) {
        struct utsname info;
        if (uname(&info) == 0) {
            return @([key isEqualToString:@"model"] ? info.machine : info.release);
        }
    } else if ([key isEqualToString:@"build"]) {
        char build[128];
        if (swaptune_system_info_read_build(build, sizeof(build))) {
            return @(build);
        }
    } else if ([key isEqualToString:@"memory"]) {
        unsigned long long bytes;
        if (swaptune_system_info_read_memory(&bytes)) {
            return [NSString stringWithFormat:@"%.2f GiB", (double)bytes / 1073741824.0];
        }
    } else if ([key isEqualToString:@"swapTotal"] || [key isEqualToString:@"swapUsed"] ||
               [key isEqualToString:@"swapAvailable"]) {
        struct xsw_usage swap;
        if (swaptune_system_info_read_swap(&swap)) {
            uint64_t bytes = [key isEqualToString:@"swapTotal"] ? swap.xsu_total :
                [key isEqualToString:@"swapUsed"] ? swap.xsu_used : swap.xsu_avail;
            return [NSString stringWithFormat:@"%.2f MiB", (double)bytes / 1048576.0];
        }
    }
    return @"Unavailable";
}

@end
