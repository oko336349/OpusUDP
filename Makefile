TARGET := iphone:clang:latest:14.0
ARCHS := arm64 arm64e

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := SayyidHusseinMenu

SayyidHusseinMenu_FILES := src/Tweak.xm \
                           src/SHMenuManager.m \
                           src/SHAudioEngine.m \
                           src/SHOpusDecoder.m \
                           src/fishhook.c

SayyidHusseinMenu_CFLAGS := -fobjc-arc -Wno-deprecated-declarations
SayyidHusseinMenu_FRAMEWORKS := Foundation UIKit AVFoundation AudioToolbox CoreAudio
SayyidHusseinMenu_LIBRARIES := opus

include $(THEOS_MAKE_PATH)/tweak.mk
