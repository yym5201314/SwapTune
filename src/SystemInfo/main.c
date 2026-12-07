#include <stdio.h>
#include <inttypes.h>
#include "SwapTuneSystemInfo.h"

int main(void) {
    struct utsname info;
    if (uname(&info) != 0) {
        perror("uname");
        return 1;
    }
    printf("Model: %s\nDarwin: %s\nBuild: %s\n",
           info.machine, info.release, info.version);

    char version[128];
    if (swaptune_system_info_read_build(version, sizeof(version))) {
        printf("OS build: %s\n", version);
    }

    unsigned long long memory;
    if (swaptune_system_info_read_memory(&memory)) {
        printf("Physical memory: %llu bytes\n", memory);
    }
    struct xsw_usage swap;
    if (swaptune_system_info_read_swap(&swap)) {
        printf("Swap total: %" PRIu64 " bytes\nSwap used: %" PRIu64
               " bytes\nSwap available: %" PRIu64 " bytes\n",
               (uint64_t)swap.xsu_total, (uint64_t)swap.xsu_used, (uint64_t)swap.xsu_avail);
    } else {
        puts("Swap usage: Unavailable");
    }
    int32_t swapAllApps;
    if (swaptune_system_info_read_swap_all_apps(&swapAllApps)) {
        printf("Swap all apps (readback only): %" PRId32 "\n", swapAllApps);
    } else {
        puts("Swap all apps (readback only): Unavailable");
    }
    return 0;
}
