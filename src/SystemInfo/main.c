#include <stdio.h>
#include <sys/sysctl.h>
#include <sys/utsname.h>

int main(void) {
    struct utsname info;
    if (uname(&info) != 0) {
        perror("uname");
        return 1;
    }
    printf("Model: %s\nDarwin: %s\nBuild: %s\n",
           info.machine, info.release, info.version);

    char version[128] = {0};
    size_t size = sizeof(version) - 1;
    if (sysctlbyname("kern.osversion", version, &size, NULL, 0) == 0) {
        printf("OS build: %s\n", version);
    }

    unsigned long long memory = 0;
    size = sizeof(memory);
    if (sysctlbyname("hw.memsize", &memory, &size, NULL, 0) == 0 &&
        size == sizeof(memory)) {
        printf("Physical memory: %llu bytes\n", memory);
    }
    return 0;
}
