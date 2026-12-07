#import <Foundation/Foundation.h>
#import "STKernel.h"
#import "STLocate.h"
#include <unistd.h>

int main(int argc, const char *argv[]) {
    @autoreleasepool {
        if (geteuid() != 0) {
            fprintf(stderr, "This diagnostic requires root.\n");
            return 1;
        }
        if (argc != 2) {
            fprintf(stderr, "Usage: swaptune-diagnostics constants|locate|swapfind\n");
            return 1;
        }
        NSString *command = @(argv[1]);
        if ([command isEqualToString:@"locate"]) {
            return STLocateRun();
        }
        if ([command isEqualToString:@"swapfind"]) {
            return STLocateSwapRun();
        }
        if (![command isEqualToString:@"constants"]) {
            fprintf(stderr, "Unknown diagnostic command.\n");
            return 1;
        }
        NSString *error = nil;
        STKernelConstants constants;
        if (!STKernelLoad(&error) || !STKernelConstantsRead(&constants, &error)) {
            fprintf(stderr, "Kernel initialization failed: %s\n", error.UTF8String);
            return 1;
        }
        printf("Library: %s\n", STKernelLibraryPath().UTF8String);
        printf("Kernel base: 0x%llx, slide: 0x%llx\n",
               constants.kernelBase, constants.slide);
        return 0;
    }
}
