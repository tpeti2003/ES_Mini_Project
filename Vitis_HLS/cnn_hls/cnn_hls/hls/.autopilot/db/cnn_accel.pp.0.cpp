# 1 "cnn_accel.cpp"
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
# 1 "cnn_accel.cpp" 2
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
# 2 "cnn_accel.cpp" 2
# 1 "/home/tpeti/V_ES_Mini_Project/cnn_weights.h" 1




static const int8_t CNN_C1_W[480] = {
    -18, -16, -28, -9, -18, 9, -5, 6, 0, 5, 24, 36, 22, 33, 28, 6, 5, 7, 12, 3, -8, 2, -11, -22, -19, 10, 22, 13, 9, 9, -5, -4, -17, -17, -4, 24, 17, 17, 13, 23, -18, -13, -4, -1, -18, -33, -28, -28, -17, -28, -8, 0, 10, -4, 11, 1, 1, -4, 0, -1, 31, 32, 21, 9, 13, -9, -19, -6, -15, -13, 13, 21, 25, 28, 14, -2, -17, -8, -8, -16, -16, -9, -14, 12, 3, 10, 3, 7, 10, 26, 1, -9, -6, 2, -14, 33, 18, 32, 31, 27, -27, -18, -33, -29, -33, -8, 4, -6, 6, -1, 12, 5, -5, -5, 5, 19, 19, 12, 17, 14, 19, 13, 25, 12, 21, 12, 10, 11, 6, -2, 7, 0, -5, 6, -5, 15, 18, 9, 11, 10, 20, 24, 24, 28, 22, -21, -21, -21, -21, -9, 8, 23, 21, 4, 19, -13, 9, -4, -7, 3, 2, -6, 5, -5, 3, 17, 1, 16, 10, 0, -19, -19, -15, -12, 0, -15, -17, 4, 2, 16, 3, 4, 21, 23, 24, 42, 31, 28, 42, 36, 8, 4, -8, -3, 12, -1, -2, -18, -20, -22, 21, 26, 24, 9, 28, -17, -16, -9, 2, -14, 23, 19, 5, 17, 19, -20, -26, -22, -30, -13, 0, 4, -16, -5, -6, 23, 17, 16, 8, 16, 1, 14, 14, -1, 1, -14, -14, -18, -15, -26, 28, 20, 24, 22, 18, 8, 13, 12, -12, -11, -8, 0, -12, -5, -13, -12, -23, -22, -22, -20, 6, 16, 26, 16, 29, 21, 11, 6, 12, 17, 34, 34, 17, 21, 19, -12, -26, -33, -36, -29, 6, -3, 8, -4, -2, -26, -31, -33, -22, -23, 3, 17, 20, 21, 27, 10, 14, 7, 10, 19, -14, -11, 1, -15, -10, -4, 12, 1, 0, 10, -26, -13, -26, -15, -18, -17, -2, -13, -18, -11, -14, -9, 6, -6, -6, 15, 14, 28, 17, 26, 21, 10, 9, 4, 20, -16, -2, -9, -6, 4, -1, -15, -7, 2, -16, 7, 17, 20, 18, 13, -22, -18, -6, -21, -8, 8, -2, -3, 4, 8, 20, 10, 15, -3, 18, -16, -21, -9, -10, -14, -19, -23, -14, -30, -31, 17, 19, 24, 26, 15, -16, -13, -13, -9, 10, -16, -15, -9, -5, -6, 11, 6, 16, 19, 19, 19, 19, 15, 18, 13, -8, 7, 3, 9, 1, -1, 7, 8, 2, -2, -23, -27, -29, -12, -18, 4, -7, 7, 11, 9, 6, -2, -5, -9, -9, 8, 7, 1, -1, 20, -24, -18, -28, -33, -17, -31, -27, -22, -17, -30, 21, 3, 13, 20, 9, 20, 21, 18, 14, 12, -3, -12, -6, -6, -7, 14, 16, 8, 2, 1, 22, 27, 36, 32, 29, -7, -21, -19, 1, 4, -19, -10, -5, -10, -22, -27, -20, -13, 6, 7
};

static const int32_t CNN_C1_B[16] = {
    338, 318, 305, 384, 38, 79, 67, -52, -186, 227, 539, 162, 385, 18, 101, 209
};

static const int8_t CNN_C2_W[1152] = {
    19, 18, 13, 7, 4, 9, 22, 19, 15, -22, -6, -15, -4, 0, -2, 1, 0, -10, -2, 4, 8, 17, 15, 11, 1, 5, -4, 13, 17, 17, -21, -14, -7, 5, 5, -9, -2, 1, -9, 8, 0, -6, -8, -18, -20, 7, 2, 17, -25, -29, -15, 3, -2, 9, -2, 1, -2, 8, 6, -2, 9, -3, 3, 11, 3, 6, 14, 13, 20, 2, -3, -2, 19, 23, 23, 16, 20, 20, -4, 0, -5, 0, -6, -5, -17, -8, -14, 18, 12, 14, 15, 14, 24, -12, -20, -17, -13, -17, -17, 1, -1, 3, -2, -8, -11, 13, 12, 20, 12, 12, 14, -2, -8, -2, 28, 23, 31, -13, -10, -11, 12, 10, 11, 0, 8, 0, -3, 0, -2, -6, -10, -10, -14, -23, -22, 6, 1, 16, 10, 11, 9, -22, -20, -7, -6, -1, -4, 9, 7, 14, -9, -2, -10, 16, 19, 30, -11, -17, -5, 15, 1, 11, -11, -18, -13, -7, -10, -10, -19, -4, -5, -22, -19, -24, 14, 20, 24, 17, 8, 7, 18, 22, 18, -13, -1, -10, 19, 17, 12, -18, -14, -14, 0, 0, 0, -2, -2, 3, 0, -2, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 3, -2, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -8, -5, 1, 15, 8, -13, -5, -3, -13, -15, -14, 11, 16, 18, 2, 1, -2, 1, 6, 15, 24, 21, 17, -3, 3, -5, -9, 1, -6, 2, 0, -8, 6, 4, 3, 19, 9, 18, -11, -9, -7, -1, -10, -4, 2, 1, 11, 11, 0, 1, -14, -16, -17, 6, -4, -1, 6, -6, -5, 8, 8, 15, 16, 13, 18, 1, 6, 1, -4, 3, 7, 8, 16, 11, -2, 7, -3, 5, -7, -11, 12, 9, 13, 10, -6, 8, 18, 11, 4, 6, 9, 5, 12, -1, 5, 8, 12, 10, 6, 9, -15, -31, -4, -12, 8, 9, -8, 11, 0, -9, 13, 6, 7, -1, -17, -40, -14, -9, 1, 1, -9, -25, -19, -7, -18, -3, -3, 0, 6, -10, 0, 0, -13, -5, 20, 8, -7, 3, -2, -3, 21, 24, 14, -16, -19, -15, 12, 20, 23, 0, -7, -19, 22, 17, 23, 9, 6, 10, -6, -10, -10, 23, 11, 24, 9, 1, 4, 15, 4, 16, 14, 8, 5, 9, 7, 18, -15, -9, -9, -8, -6, -1, 1, 4, 12, 17, 22, 10, -19, -19, -15, -13, -11, -10, 5, 4, 5, -6, -6, -12, -4, -11, -12, 7, 12, 18, 0, 3, 9, 0, 5, 3, 14, 24, 20, 3, 3, 2, 2, -8, -13, -9, -9, -3, 2, -4, 2, 20, 14, 13, -2, 2, -16, 0, -3, -8, 4, 8, -4, -6, -19, -6, 9, 18, 14, -8, -5, -9, 10, 27, 16, 3, 4, 14, -11, -3, 5, 19, 9, 17, 7, -4, -5, 2, 1, 3, 1, 7, -5, 15, 23, 17, 0, -2, 4, 7, 1, 14, -7, -3, -8, 27, 28, 18, -4, -14, -11, 7, 18, 13, -9, -3, 5, 9, 21, 15, -14, -3, -17, -5, 0, -5, 9, 5, 3, 4, 2, -6, 2, 14, 3, 13, 3, 11, 18, 20, 19, -16, -22, -20, -7, 4, -6, 10, -2, 2, 9, 18, 0, -11, -6, -4, 11, 7, 19, 9, 11, 13, -12, -13, -6, 18, 20, 8, -6, -10, -8, 2, 11, 3, 14, 4, 17, 2, 2, 1, 8, -3, 0, 7, 18, 19, 9, 19, 11, -14, -10, -13, 9, 12, 7, 9, -2, 8, 20, 19, 16, -6, -7, 0, 18, 10, 14, -7, -14, -3, 7, 15, 19, -1, -1, -12, -9, -6, -1, 18, 11, 19, 12, 7, 3, 10, 20, 21, 18, 9, 22, 0, 4, -7, -6, -19, -17, -11, -11, -4, 4, 4, 1, 9, 14, 7, -6, -9, -12, -15, -10, -16, -1, 15, 7, -12, -2, -4, 14, 16, 24, -10, 1, -8, 1, -2, 9, 13, 9, 13, 7, 12, 1, 25, 22, 18, 21, 18, 16, -1, 2, -6, -17, -20, -11, -14, -16, -4, 3, 4, 8, 1, 12, -1, -9, -11, -3, -10, -1, -12, 3, 7, 8, 21, 17, 9, 5, 8, 13, 18, 8, 17, -13, -11, -12, 10, 4, 7, 9, 4, 8, 19, 15, 15, 9, 12, 12, 21, 22, 17, 29, 18, 17, -6, -3, -7, 11, 9, 13, 2, 6, 5, 20, 12, 17, 5, 6, 4, 11, 14, 13, 6, -4, -4, 1, 4, -8, -6, 3, 2, -1, -3, -3, 9, 10, 3, 16, 15, 10, 8, 10, 0, -2, 2, 3, 8, 8, 10, -5, 5, 7, 1, -7, 3, 8, -3, 5, 0, 1, 8, 3, 16, 9, -2, 4, 8, 0, 2, 9, -1, -12, -10, -17, -5, -15, -4, 6, 4, 12, 16, 11, 5, 7, 13, 16, 13, 3, 1, -4, 6, -3, -5, 2, 11, 9, 1, -5, 2, -3, 9, 9, 7, 2, 16, 12, 5, 6, 9, 2, 15, 5, 5, 9, 14, 5, 2, -9, -9, 1, 8, 20, 15, 15, -3, 3, -5, 20, 19, 15, 3, 0, -2, -1, 3, 7, -1, -8, -6, -10, -3, 3, -21, -8, -13, -7, -2, -17, 27, 17, 28, 10, 12, 7, 25, 19, 12, -6, -13, -6, 9, 14, 20, -5, 6, -1, 18, 10, 18, 7, 10, 0, -12, -5, -4, 9, 5, 14, -4, -11, 0, 8, 15, 12, -25, -39, -36, -6, -8, 1, -11, -24, -11, -25, -18, -15, 11, 9, 13, 2, 13, 9, 12, 1, 19, 6, 14, 13, 15, 3, 5, 18, 22, 6, 3, -4, -5, -3, 7, 9, 1, -9, -3, -5, -3, -8, 15, 16, 9, -1, -3, 8, 7, 2, 18, 14, 11, 10, -2, 0, 3, -2, -8, -16, -1, -3, 0, 3, 5, 12, 18, 11, 3, -9, -11, -4, -16, -11, -10, 6, -1, 1, 2, 18, 10, 9, 5, 9, 7, 20, 17, -22, -5, -14, 6, 6, 4, -2, 12, -3, 1, 16, 8, 14, 19, 13, -6, 1, -2, 9, 15, 9, -5, -5, -4, 3, 10, 11, 5, 7, 6, 8, -3, -3, -12, -23, -14, 3, 18, 19, -19, -6, -13, 16, 13, 11, -9, -12, -2, 21, 23, 21, 5, 1, 0, -6, -12, -4, 17, 21, 10, -1, 1, 3, -6, -6, 0, 11, 11, 4, 23, 24, 11, 2, 1, 2, -1, 6, 8, -3, 2, 6, 25, 24, 25, -16, -16, -3, 6, 7, 10, 11, 22, 21, 19, 6, 16, -8, -3, -6, 8, 5, 7, 5, 7, 1, 29, 16, 29, 19, 20, 23, 19, 31, 22, 31, 24, 33, 3, -1, 6, -6, -5, -6, -9, -8, -6, 19, 15, 14, 6, 1, 7, 2, 12, 3
};

static const int32_t CNN_C2_B[24] = {
    62, -149, -153, 292, -56, 125, -39, -83, 182, -30, 289, 2, 42, -2, -42, -34, -108, 90, 312, 107, 25, -94, 36, -155
};

static const int8_t CNN_FC_W[120] = {
    -14, -15, 9, -20, -1, 25, 2, -23, -10, 27, 0, -20, -8, 31, 29, 8, -2, 0, 4, -26, 19, 8, 0, 9, 35, 1, -47, -25, -1, 6, -2, -39, -27, 14, -33, 27, 19, -11, -9, 18, -8, -8, -22, -18, -8, 21, -36, 12, -18, 22, 34, -3, 0, -26, 16, 55, -6, -20, -4, -3, 13, -28, -18, 13, 7, 13, -3, 23, -15, -12, -5, 6, -14, 33, 38, 1, 0, 0, -18, -19, 17, 0, 19, -17, -27, -14, 6, 3, -9, -11, 4, -60, -22, -31, 18, 23, -11, -16, -22, 32, 0, -22, -23, 0, 0, -19, 18, -10, -16, -9, -24, -35, -26, 8, 28, 35, -4, -9, 14, -37
};

static const int32_t CNN_FC_B[5] = {
    -256, 2, -97, 86, 85
};
# 3 "cnn_accel.cpp" 2

__attribute__((sdx_kernel("shape_accel", 0))) void shape_accel(
    const int8_t imu_in[600],
    float scores[5],
    int *pred_class
) {
#line 1 "directive"
#pragma HLSDIRECTIVE TOP name=shape_accel
# 8 "cnn_accel.cpp"

#pragma HLS INTERFACE s_axilite port=return bundle=CTRL
#pragma HLS INTERFACE s_axilite port=imu_in bundle=CTRL
#pragma HLS INTERFACE s_axilite port=scores bundle=CTRL
#pragma HLS INTERFACE s_axilite port=pred_class bundle=CTRL


    int8_t in_buf[6][100];
#pragma HLS ARRAY_PARTITION variable=in_buf complete dim=1
    VITIS_LOOP_17_1: for (int t = 0; t < 100; t++) {
#pragma HLS PIPELINE II=1
        VITIS_LOOP_19_2: for (int c = 0; c < 6; c++) {
            in_buf[c][t] = imu_in[t * 6 + c];
        }
    }


    int8_t c1_out[16][50];
    VITIS_LOOP_26_3: for (int oc = 0; oc < 16; oc++) {
        VITIS_LOOP_27_4: for (int t = 0; t < 50; t++) {
#pragma HLS PIPELINE II=1
            int32_t acc = CNN_C1_B[oc];
            int t_base = t * 2 - 2;
            VITIS_LOOP_31_5: for (int ic = 0; ic < 6; ic++) {
                VITIS_LOOP_32_6: for (int k = 0; k < 5; k++) {
                    int idx = t_base + k;
                    if (idx >= 0 && idx < 100) {
                        acc += (int32_t)in_buf[ic][idx] * (int32_t)CNN_C1_W[(oc * 6 + ic) * 5 + k];
                    }
                }
            }
            int32_t scaled = acc >> 6;
            if (scaled < 0) scaled = 0;
            if (scaled > 127) scaled = 127;
            c1_out[oc][t] = (int8_t)scaled;
        }
    }


    int8_t p1_out[16][25];
    VITIS_LOOP_48_7: for (int oc = 0; oc < 16; oc++) {
        VITIS_LOOP_49_8: for (int t = 0; t < 25; t++) {
#pragma HLS PIPELINE II=1
            int8_t a = c1_out[oc][t * 2];
            int8_t b = c1_out[oc][t * 2 + 1];
            p1_out[oc][t] = (a > b) ? a : b;
        }
    }


    int32_t gap_acc[24];
    VITIS_LOOP_59_9: for (int oc = 0; oc < 24; oc++) {
        int32_t sum_t = 0;
        VITIS_LOOP_61_10: for (int t = 0; t < 13; t++) {
#pragma HLS PIPELINE II=1
            int32_t acc = CNN_C2_B[oc];
            int t_base = t * 2 - 1;
            VITIS_LOOP_65_11: for (int ic = 0; ic < 16; ic++) {
                VITIS_LOOP_66_12: for (int k = 0; k < 3; k++) {
                    int idx = t_base + k;
                    if (idx >= 0 && idx < 25) {
                        acc += (int32_t)p1_out[ic][idx] * (int32_t)CNN_C2_W[(oc * 16 + ic) * 3 + k];
                    }
                }
            }
            int32_t scaled = acc >> 6;
            if (scaled < 0) scaled = 0;
            if (scaled > 127) scaled = 127;
            sum_t += scaled;
        }
        gap_acc[oc] = (sum_t * 158) >> 11;
    }


    int best_cls = 0;
int32_t best_acc = 0;
VITIS_LOOP_84_13: for (int cls = 0; cls < 5; cls++) {
    int32_t acc = CNN_FC_B[cls];
    VITIS_LOOP_86_14: for (int i = 0; i < 24; i++) {
#pragma HLS PIPELINE II=1
        acc += gap_acc[i] * (int32_t)CNN_FC_W[cls * 24 + i];
    }
    scores[cls] = (float)acc * (1.0f / 1024.0f);
    if (cls == 0 || acc > best_acc) {
        best_acc = acc;
        best_cls = cls;
    }
}
*pred_class = best_cls;
}
