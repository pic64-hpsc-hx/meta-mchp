# libperf forces -Werror (override CFLAGS), so WERROR=0 does not reach it. With
# the 6.18 tools, GCC 13 at -O3 reports a false positive on the int-sized malloc
# in perf_cpu_map__merge(). This warning takes a size, so -Wno-error= cannot
# name it. CFLAGS is unset in do_compile, so pass it via CC.
TARGET_CC_ARCH += "-Wno-alloc-size-larger-than"
