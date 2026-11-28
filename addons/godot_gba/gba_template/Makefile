TARGET := gba_smoke_test
BUILD := build
SOURCES := source
DATA :=
INCLUDES :=

ARCH := -mthumb -mthumb-interwork
CFLAGS := -g -Wall -Wextra -O2 -ffunction-sections -fdata-sections -mcpu=arm7tdmi -mtune=arm7tdmi $(ARCH)
CXXFLAGS := $(CFLAGS) -fno-rtti -fno-exceptions
ASFLAGS := -g $(ARCH)
LDFLAGS := -g $(ARCH) -Wl,--gc-sections
LIBS := -lgba

DEVKITARM ?= $(DEVKITPRO)/devkitARM
include $(DEVKITARM)/gba_rules
