#include <pspkernel.h>
#include <pspsysmem_kernel.h>
#include <string.h>

PSP_MODULE_INFO("gidproxy", PSP_MODULE_KERNEL, 1, 0);
PSP_HEAP_SIZE_KB(2);
PSP_MAIN_THREAD_STACK_SIZE_KB(1);
PSP_NO_CREATE_MAIN_THREAD();
PSP_DISABLE_NEWLIB();
#define EXPORT __attribute__((used))

EXPORT int module_start(SceSize args, void *argp) {
   return 0;
}

EXPORT int module_stop(SceSize args, void *argp) {
   return 0;
}

EXPORT int regProxyGetGameId(SceGameInfo * dst) {
   if (dst == NULL) return 1;
   SceGameInfo * gameInfo = sceKernelGetGameInfo();
   if (gameInfo == NULL) return 2;
   memcpy(dst, gameInfo, sizeof(SceGameInfo));
   return 0;
}
