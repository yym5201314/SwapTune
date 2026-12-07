DEBUG = 0
FINALPACKAGE = 1

include SwapTuneBuild.mk
include $(THEOS)/makefiles/common.mk

TOOL_NAME = swaptune-system-info
swaptune-system-info_FILES = src/SystemInfo/main.c
swaptune-system-info_INSTALL_PATH = /usr/bin

include $(THEOS_MAKE_PATH)/tool.mk

SUBPROJECTS += SwapTuneSystemInfoPrefs
include $(THEOS_MAKE_PATH)/aggregate.mk
