# Builds a multiboot kernel image (kernel.img) bootable by `qemu -kernel`.
# Matches the seeded "xv6-boot" problem: build command `make`, artifact
# `kernel.img`, QEMU `-kernel {ARTIFACT}`.

CC      := gcc
AS      := gcc
LD      := ld
CFLAGS  := -m32 -ffreestanding -fno-stack-protector -fno-pic -nostdlib -Wall -Wextra -O2
ASFLAGS := -m32
LDFLAGS := -m elf_i386 -T linker.ld -nostdlib

OBJS := boot.o kernel.o

all: kernel.img

boot.o: boot.s
	$(AS) $(ASFLAGS) -c boot.s -o boot.o

kernel.o: kernel.c
	$(CC) $(CFLAGS) -c kernel.c -o kernel.o

kernel.img: $(OBJS) linker.ld
	$(LD) $(LDFLAGS) -o kernel.img $(OBJS)

clean:
	rm -f *.o kernel.img

.PHONY: all clean
