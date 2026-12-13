KDIR ?= /home/andreesc/linux_work/build-pac1921-iio
BUILD_DIR ?= $(CURDIR)/build

ifndef KDIR
$(error Set KDIR to the target kernel build directory)
endif

.DEFAULT_GOAL := all

.PHONY: all compdb clean

all:
	$(MAKE) -C "$(KDIR)" M="$(CURDIR)" MO="$(BUILD_DIR)" modules

compdb:
	$(MAKE) -C "$(KDIR)" M="$(CURDIR)" MO="$(BUILD_DIR)" compile_commands.json

clean:
	$(MAKE) -C "$(KDIR)" M="$(CURDIR)" MO="$(BUILD_DIR)" clean
