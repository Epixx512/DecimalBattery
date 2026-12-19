TARGET := iphone:clang:7.0:3.0
INSTALL_TARGET_PROCESSES = SpringBoard


include $(THEOS)/makefiles/common.mk

TWEAK_NAME = DecimalBattery

DecimalBattery_FILES = Tweak.x
DecimalBattery_CFLAGS = -fno-objc-arc
include $(THEOS_MAKE_PATH)/tweak.mk
