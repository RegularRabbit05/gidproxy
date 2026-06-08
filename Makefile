TARGET = gidproxy
OBJS = main.o exports.o

CFLAGS = -Os -G0
         
CXXFLAGS = $(CFLAGS) -fno-exceptions -fno-rtti
ASFLAGS = -Os
LDFLAGS = 

PRX_EXPORTS = exports.exp
PSP_FW_VERSION = 660
USE_KERNEL_LIBS	= 0

LIBS = -lpspsysmem_kernel_660

PSPSDK = $(shell psp-config --pspsdk-path)
include $(PSPSDK)/lib/build_prx.mak

gen_exports:
	psp-build-exports -k exports.exp
	psp-build-exports -s -k -v exports.exp
	$(CC) $(CFLAGS) $(ASFLAGS) -c $(TARGET).S -o exports.o
	
$(TARGET).o: gen_exports

realclean:
	/bin/rm -f $(OBJS) $(TARGET).elf $(TARGET).S exports.o

release:
	$(MAKE) all
	$(MAKE) realclean
