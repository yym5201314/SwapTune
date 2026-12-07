#include <stdio.h>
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
    return 0;
}
