TARGET := iphone:clang:16.5:15.0
INSTALL_TARGET_PROCESSES = SpringBoard
ARCHS = arm64 arm64e
THEOS_PACKAGE_SCHEME = rootless
THEOS_DEVICE_IP = 127.0.0.1
THEOS_DEVICE_PORT = 2222

SRCS = $(shell find il2cpp mem memui -type f -name '*.m' -o -name '*.c')
SRCS_INCLUDE_DIRS = $(shell find il2cpp mem memui -type d)
SRCS_INCLUDE_FLAGS = $(addprefix -I, $(SRCS_INCLUDE_DIRS))

TBD_CFLAGS = -Wno-error

ifdef MEMEDIT_RELEASE_BUILD
	TBD_CFLAGS += -DRELEASE_BUILD
	FINALPACKAGE = 1
	DEBUG = 0
else
	TBD_CFLAGS += -DREMOTE_LOG_IP='"192.168.3.3"'
endif

$(info Building in $(if $(MEMEDIT_RELEASE_BUILD),Release,Debug) mode)

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = memedit

memedit_FILES = Tweak.m $(SRCS)
memedit_CFLAGS = -fobjc-arc $(SRCS_INCLUDE_FLAGS) $(TBD_CFLAGS)

include $(THEOS_MAKE_PATH)/tweak.mk
SUBPROJECTS += memeditPrefs
include $(THEOS_MAKE_PATH)/aggregate.mk
