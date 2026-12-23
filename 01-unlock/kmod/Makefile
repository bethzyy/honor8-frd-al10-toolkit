ifneq ($(KERNELRELEASE),)
obj-m := voldswitch.o
ccflags-y := -fno-builtin -fno-stack-protector -fno-asynchronous-unwind-tables
else
KDIR ?= $(HOME)/ksrc
CROSS ?= aarch64-linux-gnu-
all:
	$(MAKE) -C $(KDIR) ARCH=arm64 CROSS_COMPILE=$(CROSS) M=$(CURDIR) modules
clean:
	$(MAKE) -C $(KDIR) ARCH=arm64 CROSS_COMPILE=$(CROSS) M=$(CURDIR) clean
endif
