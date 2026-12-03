ARCHS = arm64
TARGET = iphone:clang:latest:14.0

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = UnityOverlay
UnityOverlay_FILES = Tweak.xm Overlay.mm
UnityOverlay_CFLAGS = -fobjc-arc
UnityOverlay_FRAMEWORKS = UIKit Foundation

include $(THEOS_MAKE_PATH)/tweak.mk
