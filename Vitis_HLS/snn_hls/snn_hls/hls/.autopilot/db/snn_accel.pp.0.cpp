# 1 "snn_accel.cpp"
# 1 "<built-in>" 1
# 1 "<built-in>" 3
# 405 "<built-in>" 3
# 1 "<command line>" 1
# 1 "<built-in>" 2
# 1 "/tools/2026.1/Vitis/common/technology/autopilot/etc/autopilot_ssdm_op.h" 1
# 105 "/tools/2026.1/Vitis/common/technology/autopilot/etc/autopilot_ssdm_op.h"
extern "C" {






    void _ssdm_op_IfRead(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_IfWrite(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned int __attribute__ ((bitwidth(1))) _ssdm_op_IfNbRead(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned int __attribute__ ((bitwidth(1))) _ssdm_op_IfNbWrite(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned int __attribute__ ((bitwidth(1))) _ssdm_op_IfCanRead(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned int __attribute__ ((bitwidth(1))) _ssdm_op_IfCanWrite(...) __attribute__ ((nothrow)) __attribute__((overloadable));


    void _ssdm_StreamRead(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_StreamWrite(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned int __attribute__ ((bitwidth(1))) _ssdm_StreamNbRead(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned int __attribute__ ((bitwidth(1))) _ssdm_StreamNbWrite(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned int __attribute__ ((bitwidth(1))) _ssdm_StreamCanRead(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned int __attribute__ ((bitwidth(1))) _ssdm_StreamCanWrite(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned _ssdm_StreamSize(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_ReadReq(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_Read(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_WriteReq(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_Write(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned int __attribute__ ((bitwidth(1))) _ssdm_op_NbReadReq(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned int __attribute__ ((bitwidth(1))) _ssdm_op_CanReadReq(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned int __attribute__ ((bitwidth(1))) _ssdm_op_NbWriteReq(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned int __attribute__ ((bitwidth(1))) _ssdm_op_CanWriteReq(...) __attribute__ ((nothrow)) __attribute__((overloadable));




    void _ssdm_op_MemShiftRead(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_PrintNone(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_PrintInt(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_PrintDouble(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_Wait(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_Poll(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_Return(...) __attribute__ ((nothrow)) __attribute__((overloadable));


    void _ssdm_op_SpecSynModule(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecTopModule(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecProcessDecl(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecProcessDef(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecPort(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecConnection(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecChannel(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecSensitive(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecModuleInst(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecPortMap(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecReset(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecPlatform(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecClockDomain(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecPowerDomain(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    int _ssdm_op_SpecRegionBegin(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    int _ssdm_op_SpecRegionEnd(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecLoopName(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecLoopTripCount(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    int _ssdm_op_SpecStateBegin(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    int _ssdm_op_SpecStateEnd(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecInterface(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecPipeline(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecDataflowPipeline(...) __attribute__ ((nothrow)) __attribute__((overloadable));


    void _ssdm_op_SpecLatency(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecParallel(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecProtocol(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecOccurrence(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecResource(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecResourceLimit(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecCHCore(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecFUCore(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecIFCore(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecIPCore(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecMemCore(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecExt(...) __attribute__ ((nothrow)) __attribute__((overloadable));




    void _ssdm_SpecArrayDimSize(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_RegionBegin(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_RegionEnd(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_InlineAll(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_InlineLoop(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_Inline(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_InlineSelf(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_InlineRegion(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_SpecArrayMap(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_SpecArrayPartition(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_SpecArrayReshape(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_SpecStream(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecStable(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecStableContent(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecBindPort(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecPipoDepth(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_SpecExpr(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_SpecExprBalance(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_SpecDependence(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_SpecLoopMerge(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_SpecLoopFlatten(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_SpecLoopRewind(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_SpecFuncInstantiation(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_SpecFuncBuffer(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_SpecFuncExtract(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_SpecConstant(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_DataPack(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_SpecDataPack(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecBitsMap(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecLicense(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void __xilinx_ip_top(...) __attribute__ ((nothrow)) __attribute__((overloadable));


}
# 2 "<built-in>" 2
# 1 "snn_accel.cpp" 2
# 1 "/tools/2026.1/lnx64/tools/clang-16/lib/clang/16/include/stdint.h" 1 3
# 52 "/tools/2026.1/lnx64/tools/clang-16/lib/clang/16/include/stdint.h" 3
# 1 "/usr/include/stdint.h" 1 3 4
# 26 "/usr/include/stdint.h" 3 4
# 1 "/usr/include/x86_64-linux-gnu/bits/libc-header-start.h" 1 3 4
# 33 "/usr/include/x86_64-linux-gnu/bits/libc-header-start.h" 3 4
# 1 "/usr/include/features.h" 1 3 4
# 431 "/usr/include/features.h" 3 4
# 1 "/usr/include/features-time64.h" 1 3 4
# 20 "/usr/include/features-time64.h" 3 4
# 1 "/usr/include/x86_64-linux-gnu/bits/wordsize.h" 1 3 4
# 21 "/usr/include/features-time64.h" 2 3 4
# 1 "/usr/include/x86_64-linux-gnu/bits/timesize.h" 1 3 4
# 19 "/usr/include/x86_64-linux-gnu/bits/timesize.h" 3 4
# 1 "/usr/include/x86_64-linux-gnu/bits/wordsize.h" 1 3 4
# 20 "/usr/include/x86_64-linux-gnu/bits/timesize.h" 2 3 4
# 22 "/usr/include/features-time64.h" 2 3 4
# 432 "/usr/include/features.h" 2 3 4
# 517 "/usr/include/features.h" 3 4
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 518 "/usr/include/features.h" 2 3 4
# 539 "/usr/include/features.h" 3 4
# 1 "/usr/include/x86_64-linux-gnu/sys/cdefs.h" 1 3 4
# 730 "/usr/include/x86_64-linux-gnu/sys/cdefs.h" 3 4
# 1 "/usr/include/x86_64-linux-gnu/bits/wordsize.h" 1 3 4
# 731 "/usr/include/x86_64-linux-gnu/sys/cdefs.h" 2 3 4
# 1 "/usr/include/x86_64-linux-gnu/bits/long-double.h" 1 3 4
# 732 "/usr/include/x86_64-linux-gnu/sys/cdefs.h" 2 3 4
# 540 "/usr/include/features.h" 2 3 4
# 563 "/usr/include/features.h" 3 4
# 1 "/usr/include/x86_64-linux-gnu/gnu/stubs.h" 1 3 4
# 10 "/usr/include/x86_64-linux-gnu/gnu/stubs.h" 3 4
# 1 "/usr/include/x86_64-linux-gnu/gnu/stubs-64.h" 1 3 4
# 11 "/usr/include/x86_64-linux-gnu/gnu/stubs.h" 2 3 4
# 564 "/usr/include/features.h" 2 3 4
# 34 "/usr/include/x86_64-linux-gnu/bits/libc-header-start.h" 2 3 4
# 27 "/usr/include/stdint.h" 2 3 4
# 1 "/usr/include/x86_64-linux-gnu/bits/types.h" 1 3 4
# 27 "/usr/include/x86_64-linux-gnu/bits/types.h" 3 4
# 1 "/usr/include/x86_64-linux-gnu/bits/wordsize.h" 1 3 4
# 28 "/usr/include/x86_64-linux-gnu/bits/types.h" 2 3 4
# 1 "/usr/include/x86_64-linux-gnu/bits/timesize.h" 1 3 4
# 19 "/usr/include/x86_64-linux-gnu/bits/timesize.h" 3 4
# 1 "/usr/include/x86_64-linux-gnu/bits/wordsize.h" 1 3 4
# 20 "/usr/include/x86_64-linux-gnu/bits/timesize.h" 2 3 4
# 29 "/usr/include/x86_64-linux-gnu/bits/types.h" 2 3 4


typedef unsigned char __u_char;
typedef unsigned short int __u_short;
typedef unsigned int __u_int;
typedef unsigned long int __u_long;


typedef signed char __int8_t;
typedef unsigned char __uint8_t;
typedef signed short int __int16_t;
typedef unsigned short int __uint16_t;
typedef signed int __int32_t;
typedef unsigned int __uint32_t;

typedef signed long int __int64_t;
typedef unsigned long int __uint64_t;






typedef __int8_t __int_least8_t;
typedef __uint8_t __uint_least8_t;
typedef __int16_t __int_least16_t;
typedef __uint16_t __uint_least16_t;
typedef __int32_t __int_least32_t;
typedef __uint32_t __uint_least32_t;
typedef __int64_t __int_least64_t;
typedef __uint64_t __uint_least64_t;



typedef long int __quad_t;
typedef unsigned long int __u_quad_t;







typedef long int __intmax_t;
typedef unsigned long int __uintmax_t;
# 141 "/usr/include/x86_64-linux-gnu/bits/types.h" 3 4
# 1 "/usr/include/x86_64-linux-gnu/bits/typesizes.h" 1 3 4
# 142 "/usr/include/x86_64-linux-gnu/bits/types.h" 2 3 4
# 1 "/usr/include/x86_64-linux-gnu/bits/time64.h" 1 3 4
# 143 "/usr/include/x86_64-linux-gnu/bits/types.h" 2 3 4


typedef unsigned long int __dev_t;
typedef unsigned int __uid_t;
typedef unsigned int __gid_t;
typedef unsigned long int __ino_t;
typedef unsigned long int __ino64_t;
typedef unsigned int __mode_t;
typedef unsigned long int __nlink_t;
typedef long int __off_t;
typedef long int __off64_t;
typedef int __pid_t;
typedef struct { int __val[2]; } __fsid_t;
typedef long int __clock_t;
typedef unsigned long int __rlim_t;
typedef unsigned long int __rlim64_t;
typedef unsigned int __id_t;
typedef long int __time_t;
typedef unsigned int __useconds_t;
typedef long int __suseconds_t;
typedef long int __suseconds64_t;

typedef int __daddr_t;
typedef int __key_t;


typedef int __clockid_t;


typedef void * __timer_t;


typedef long int __blksize_t;




typedef long int __blkcnt_t;
typedef long int __blkcnt64_t;


typedef unsigned long int __fsblkcnt_t;
typedef unsigned long int __fsblkcnt64_t;


typedef unsigned long int __fsfilcnt_t;
typedef unsigned long int __fsfilcnt64_t;


typedef long int __fsword_t;

typedef long int __ssize_t;


typedef long int __syscall_slong_t;

typedef unsigned long int __syscall_ulong_t;



typedef __off64_t __loff_t;
typedef char *__caddr_t;


typedef long int __intptr_t;


typedef unsigned int __socklen_t;




typedef int __sig_atomic_t;
# 28 "/usr/include/stdint.h" 2 3 4
# 1 "/usr/include/x86_64-linux-gnu/bits/wchar.h" 1 3 4
# 29 "/usr/include/stdint.h" 2 3 4
# 1 "/usr/include/x86_64-linux-gnu/bits/wordsize.h" 1 3 4
# 30 "/usr/include/stdint.h" 2 3 4








# 1 "/usr/include/x86_64-linux-gnu/bits/stdint-intn.h" 1 3 4
# 24 "/usr/include/x86_64-linux-gnu/bits/stdint-intn.h" 3 4
typedef __int8_t int8_t;
typedef __int16_t int16_t;
typedef __int32_t int32_t;
typedef __int64_t int64_t;
# 39 "/usr/include/stdint.h" 2 3 4


# 1 "/usr/include/x86_64-linux-gnu/bits/stdint-uintn.h" 1 3 4
# 24 "/usr/include/x86_64-linux-gnu/bits/stdint-uintn.h" 3 4
typedef __uint8_t uint8_t;
typedef __uint16_t uint16_t;
typedef __uint32_t uint32_t;
typedef __uint64_t uint64_t;
# 42 "/usr/include/stdint.h" 2 3 4



# 1 "/usr/include/x86_64-linux-gnu/bits/stdint-least.h" 1 3 4
# 25 "/usr/include/x86_64-linux-gnu/bits/stdint-least.h" 3 4
typedef __int_least8_t int_least8_t;
typedef __int_least16_t int_least16_t;
typedef __int_least32_t int_least32_t;
typedef __int_least64_t int_least64_t;


typedef __uint_least8_t uint_least8_t;
typedef __uint_least16_t uint_least16_t;
typedef __uint_least32_t uint_least32_t;
typedef __uint_least64_t uint_least64_t;
# 46 "/usr/include/stdint.h" 2 3 4





typedef signed char int_fast8_t;

typedef long int int_fast16_t;
typedef long int int_fast32_t;
typedef long int int_fast64_t;
# 64 "/usr/include/stdint.h" 3 4
typedef unsigned char uint_fast8_t;

typedef unsigned long int uint_fast16_t;
typedef unsigned long int uint_fast32_t;
typedef unsigned long int uint_fast64_t;
# 80 "/usr/include/stdint.h" 3 4
typedef long int intptr_t;


typedef unsigned long int uintptr_t;
# 94 "/usr/include/stdint.h" 3 4
typedef __intmax_t intmax_t;
typedef __uintmax_t uintmax_t;
# 53 "/tools/2026.1/lnx64/tools/clang-16/lib/clang/16/include/stdint.h" 2 3
# 2 "snn_accel.cpp" 2
# 1 "/home/tpeti/V_ES_Mini_Project/snn_weights.h" 1




static const int8_t SNN_FC1_W[384] = {
    52, 36, 13, 32, 27, 17, 24, -1, -11, 31, -12, 6, -49, -6, -8, 6, -22, -6, -34, 2, -3, 14, 6, -2, 36, -9, 25, -5, 37, 23, 36, -1, 18, -14, 21, -19, 8, 8, 38, -42, 41, 17, 11, -41, 5, 8, 21, -3, -15, -50, -10, 14, -59, 4, -17, 62, 22, -5, 12, 2, -20, 73, 0, 1, 28, 11, -50, -2, 11, -4, -52, -13, -29, 64, -22, -4, -7, 19, -60, -10, -7, -14, -51, 6, -9, 1, -8, 34, -22, -18, -56, 28, 8, -20, -25, 27, 60, 19, 36, 36, 13, 11, 30, 24, 11, 22, 8, 15, -4, -2, 0, -17, 40, 16, 17, -9, 25, -17, 34, 7, -55, -1, 17, 6, -11, 1, -37, 18, 8, 17, -26, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -56, -1, -17, -7, -18, 2, -32, -25, 6, -8, -10, -8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -34, -38, -16, -6, -35, -27, -22, -40, 27, -17, -43, -10, 31, -78, -36, 11, -12, 1, -45, -21, 32, -46, -66, -32, 17, 29, 19, 10, 26, 2, 11, 27, 7, 22, 22, 7, -37, 7, 20, -2, -2, 5, -42, 20, 22, 13, -25, 22, 12, 20, 9, 48, -4, -13, 11, 27, -20, 40, -26, 29, 49, 12, 28, 20, 32, 7, 21, 41, 10, 19, 10, 24, -21, -33, -14, 16, -71, 6, -8, 68, 16, 13, 7, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -35, -49, -12, 3, -32, -17, -33, 18, 16, 3, 13, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 24, 15, 14, 4, 22, 13, 13, 19, 7, 13, 19, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 29, 6, 19, 4, 42, 27, 38, 8, 10, -20, 27, -9, -20, 38, -10, 32, -18, 3, 4, 57, 0, 55, -26, 23, 17, 11, 3, 24, -19, 0, 13, -8, -11, 24, -12, 5, -30, 40, -1, 34, -29, -3, -26, 37, -5, 45, -6, 14, 35, 11, 13, 24, 16, -16, 25, -40, -8, 22, -15, 5
};

static const int16_t SNN_FC1_B[32] = {
    -9, 31, -10, 38, 4, 8, 32, 22, -11, 29, 32, 0, 48, 0, 0, 47, 41, 9, 37, -7, -5, 3, 0, 38, 0, 21, 0, -20, 15, -12, 12, -24
};

static const int8_t SNN_FC2_W[768] = {
    -15, 12, -18, -21, 66, 70, 38, 48, -4, -6, 16, 0, -3, 0, 0, -45, -48, 15, 20, 5, 6, 69, 0, 33, 0, 12, 0, -20, 24, 0, 23, -4, 3, -19, 19, 13, -74, -60, -67, -54, 15, 18, -21, 0, -18, 0, 0, 50, 51, 4, -20, -6, 15, -65, 0, -56, 0, 18, 0, 18, -22, 7, -15, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 12, -4, 6, -14, -4, -31, -60, -8, 21, 4, -18, 0, -50, 0, 0, -18, 38, 7, -28, 10, 19, 5, 0, -39, 0, 7, 0, 7, 5, 12, 8, 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -20, 35, -19, 24, -35, 15, 31, 9, -23, 8, 23, 0, 46, 0, 0, 7, -8, -11, 26, -17, -28, -31, 0, 19, 0, -6, 0, -14, 4, -18, 8, -23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -7, 3, -5, -2, -4, -22, 7, 6, -9, -7, 10, 0, 26, 0, 0, 41, 24, -28, 18, -5, -24, -7, 0, 14, 0, -27, 0, -1, -17, -3, -10, -1, -10, 33, -27, -16, 87, 57, 56, 61, -9, 5, 25, 0, 7, 0, 0, -24, -45, -4, 19, 2, -7, 80, 0, 50, 0, 0, 0, -20, 25, -3, 25, -7, 7, 2, 3, 15, 8, 10, -1, -2, 18, 15, 9, 0, -11, 0, 0, -30, -5, 25, -1, 5, 18, 11, 0, -3, 0, 11, 0, 4, 20, 12, 10, 3, 29, -24, 26, -3, 16, -5, -19, -7, 20, 5, -19, 0, -40, 0, 0, -3, 31, 6, -20, 13, 33, 15, 0, -22, 0, 10, 0, 24, 3, 10, -5, 26, -17, 22, -30, -11, 75, 59, 24, 44, -11, -1, 18, 0, -5, 0, 0, -61, -64, 12, 14, -1, -5, 80, 0, 35, 0, 16, 0, -30, 20, 6, 31, -4, -11, -3, -5, 5, -7, -29, 7, -4, -16, -5, 15, 0, 29, 0, 0, 39, 34, -38, 21, -5, -27, -9, 0, 11, 0, -14, 0, -1, -25, -3, -15, -1, -8, -3, -6, -6, -5, -26, 14, 1, -16, -4, 14, 0, 27, 0, 0, 29, 25, -31, 18, -4, -26, -9, 0, 16, 0, -15, 0, -1, -22, -7, -14, -1, 15, -22, 17, 12, -67, -52, -57, -31, 11, 1, -12, 0, -23, 0, 0, 25, 66, 8, -15, 7, 14, -52, 0, -52, 0, 9, 0, 17, 0, 12, -2, 14, -15, 9, -19, -19, 77, 56, 38, 48, -8, -9, 15, 0, -13, 0, 0, -60, -49, 6, 22, 4, 3, 76, 0, 36, 0, 6, 0, -26, 28, 9, 27, -16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -8, 5, -5, 1, -6, -14, 10, 3, -15, -9, 15, 0, 21, 0, 0, 28, 23, -28, 19, -4, -24, -9, 0, 15, 0, -4, 0, -1, -20, -2, -12, -1, -10, 21, 16, 37, -71, 70, 95, -22, -15, 29, 31, 0, 72, 0, 0, 11, -68, -9, 19, -27, -22, -81, 0, 18, 0, 9, 0, 14, -21, -6, -15, -29, -15, 29, 17, 43, -73, 52, 80, -31, -26, 31, 21, 0, 71, 0, 0, 16, -55, -6, 20, -26, -13, -71, 0, 11, 0, -4, 0, 15, -13, 2, -20, -23, -9, 1, -4, -3, -5, -23, 13, -2, -16, -3, 12, 0, 26, 0, 0, 30, 27, -32, 22, -3, -26, -8, 0, 12, 0, -10, 0, -1, -23, -3, -13, -1, -10, 30, 13, 33, -72, 56, 80, -25, -8, 28, 26, 0, 92, 0, 0, 31, -65, 5, 18, -31, -24, -71, 0, 9, 0, -14, 0, 15, -13, -7, -19, -26, 25, -13, 25, -4, 10, -24, -14, -12, 37, -4, -18, 0, -32, 0, 0, 25, 29, -6, -8, 15, 23, 7, 0, -16, 0, -5, 0, 35, 7, 14, -16, 34
};

static const int16_t SNN_FC2_B[24] = {
    -9, 16, 0, 9, 0, 0, 26, 0, 9, 9, 6, -10, 6, 7, 7, -3, 10, 0, 8, 13, 17, 5, 20, 8
};

static const int8_t SNN_OUT_W[120] = {
    75, -73, 0, 7, 0, 0, -81, 0, -113, 84, 23, 18, 85, -124, -100, -47, 92, 0, -90, -109, -115, -97, -125, 2, -35, 87, 0, 72, 0, 0, -89, 0, -90, -106, 28, 47, -78, -114, -98, 69, -56, 0, -85, -128, -113, -103, -128, 65, -34, 35, 0, -16, 0, 0, -15, 0, 3, -80, 4, 8, -86, 18, 19, 8, -57, 0, -4, 64, 65, 12, 56, 10, 23, -73, 0, -89, 0, 0, 86, 0, -38, 41, -8, -99, 49, -43, -42, -97, 50, 0, -14, 62, 72, -33, 77, -121, -79, -52, 0, -54, 0, 0, 32, 0, 97, 6, -87, -59, -73, 103, 94, -98, -71, 0, 82, 19, 30, 89, 19, -67
};

static const int16_t SNN_OUT_B[5] = {
    -10, 12, 7, -13, -18
};
# 3 "snn_accel.cpp" 2

__attribute__((sdx_kernel("shape_accel", 0))) void shape_accel(
    const int8_t imu_in[600],
    float scores[5],
    int *pred_class
) {
#line 1 "directive"
#pragma HLSDIRECTIVE TOP name=shape_accel
# 8 "snn_accel.cpp"

#pragma HLS INTERFACE s_axilite port=return bundle=CTRL
#pragma HLS INTERFACE s_axilite port=imu_in bundle=CTRL
#pragma HLS INTERFACE s_axilite port=scores bundle=CTRL
#pragma HLS INTERFACE s_axilite port=pred_class bundle=CTRL


    const int16_t ENC_TH = 6;
    const int16_t LIF_TH = 64;

    int16_t mem1[32] = {0};
    int16_t mem2[24] = {0};
    int32_t out_acc[5] = {0};
    int16_t prev_bin[6] = {0};


    VITIS_LOOP_24_1: for (int t = 0; t < 20; t++) {
        uint8_t s0[12] = {0};
        VITIS_LOOP_26_2: for (int c = 0; c < 6; c++) {
#pragma HLS PIPELINE II=1
            int16_t sum5 = 0;
            VITIS_LOOP_29_3: for (int k = 0; k < 5; k++) {
                sum5 += (int16_t)imu_in[(t * 5 + k) * 6 + c];
            }
            int16_t cur = (sum5 * 205) >> 10;
            int16_t diff = cur - prev_bin[c];
            prev_bin[c] = cur;
            s0[c] = (diff > ENC_TH) ? 1 : 0;
            s0[c + 6] = (diff < -ENC_TH) ? 1 : 0;
        }


        uint8_t s1[32] = {0};
        VITIS_LOOP_41_4: for (int j = 0; j < 32; j++) {
#pragma HLS PIPELINE II=1
            int16_t v = mem1[j] - (mem1[j] >> 3) + SNN_FC1_B[j];
            VITIS_LOOP_44_5: for (int i = 0; i < 12; i++) {
                if (s0[i]) v += (int16_t)SNN_FC1_W[j * 12 + i];
            }
            if (v >= LIF_TH) {
                s1[j] = 1;
                v -= LIF_TH;
            }
            mem1[j] = v;
        }


        uint8_t s2[24] = {0};
        VITIS_LOOP_56_6: for (int j = 0; j < 24; j++) {
#pragma HLS PIPELINE II=1
            int16_t v = mem2[j] - (mem2[j] >> 3) + SNN_FC2_B[j];
            VITIS_LOOP_59_7: for (int i = 0; i < 32; i++) {
                if (s1[i]) v += (int16_t)SNN_FC2_W[j * 32 + i];
            }
            if (v >= LIF_TH) {
                s2[j] = 1;
                v -= LIF_TH;
            }
            mem2[j] = v;
        }


        VITIS_LOOP_70_8: for (int cls = 0; cls < 5; cls++) {
#pragma HLS PIPELINE II=1
            int32_t v = (int32_t)SNN_OUT_B[cls];
            VITIS_LOOP_73_9: for (int i = 0; i < 24; i++) {
                if (s2[i]) v += (int32_t)SNN_OUT_W[cls * 24 + i];
            }
            out_acc[cls] += v;
        }
    }

    int best_cls = 0;
    int32_t best_acc = 0;
    VITIS_LOOP_82_10: for (int cls = 0; cls < 5; cls++) {
        int32_t cur_acc = out_acc[cls];
        scores[cls] = (float)cur_acc * (1.0f / 1280.0f);
        if (cls == 0 || cur_acc > best_acc) {
            best_acc = cur_acc;
            best_cls = cls;
        }
    }
    *pred_class = best_cls;
}
