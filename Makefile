ARCHS = arm64
TARGET = iphone:clang:latest:14.0
include $(THEOS)/makefiles/common.mk

TWEAK_NAME = FFResearch
FFResearch_FILES = Tweak.xm Overlay.mm MathUtils.cpp
FFResearch_CFLAGS = -fobjc-arc
FFResearch_CCFLAGS = -std=c++11
FFResearch_FRAMEWORKS = UIKit Foundation

include $(THEOS_MAKE_PATH)/tweak.mk
