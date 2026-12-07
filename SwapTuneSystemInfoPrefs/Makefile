include ../SwapTuneBuild.mk
include $(THEOS)/makefiles/common.mk

BUNDLE_NAME = SwapTuneSystemInfoPrefs
SwapTuneSystemInfoPrefs_FILES = SwapTuneSystemInfoRootListController.m
SwapTuneSystemInfoPrefs_CFLAGS = -fobjc-arc -I../src/SystemInfo
SwapTuneSystemInfoPrefs_FRAMEWORKS = Foundation UIKit
SwapTuneSystemInfoPrefs_PRIVATE_FRAMEWORKS = Preferences
SwapTuneSystemInfoPrefs_INSTALL_PATH = /Library/PreferenceBundles

include $(THEOS_MAKE_PATH)/bundle.mk
