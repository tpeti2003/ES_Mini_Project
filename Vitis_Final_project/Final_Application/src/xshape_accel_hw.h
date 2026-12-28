// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
// CTRL
// 0x000 : Control signals
//         bit 0  - ap_start (Read/Write/COH)
//         bit 1  - ap_done (Read/COR)
//         bit 2  - ap_idle (Read)
//         bit 3  - ap_ready (Read/COR)
//         bit 7  - auto_restart (Read/Write)
//         bit 9  - interrupt (Read)
//         others - reserved
// 0x004 : Global Interrupt Enable Register
//         bit 0  - Global Interrupt Enable (Read/Write)
//         others - reserved
// 0x008 : IP Interrupt Enable Register (Read/Write)
//         bit 0 - enable ap_done interrupt (Read/Write)
//         bit 1 - enable ap_ready interrupt (Read/Write)
//         others - reserved
// 0x00c : IP Interrupt Status Register (Read/TOW)
//         bit 0 - ap_done (Read/TOW)
//         bit 1 - ap_ready (Read/TOW)
//         others - reserved
// 0x010 : Data signal of pred_class
//         bit 31~0 - pred_class[31:0] (Read)
// 0x014 : Control signal of pred_class
//         bit 0  - pred_class_ap_vld (Read/COR)
//         others - reserved
// 0x020 ~
// 0x03f : Memory 'scores' (5 * 32b)
//         Word n : bit [31:0] - scores[n]
// 0x400 ~
// 0x7ff : Memory 'imu_in' (600 * 8b)
//         Word n : bit [ 7: 0] - imu_in[4n]
//                  bit [15: 8] - imu_in[4n+1]
//                  bit [23:16] - imu_in[4n+2]
//                  bit [31:24] - imu_in[4n+3]
// (SC = Self Clear, COR = Clear on Read, TOW = Toggle on Write, COH = Clear on Handshake)

#define XSHAPE_ACCEL_CTRL_ADDR_AP_CTRL         0x000
#define XSHAPE_ACCEL_CTRL_ADDR_GIE             0x004
#define XSHAPE_ACCEL_CTRL_ADDR_IER             0x008
#define XSHAPE_ACCEL_CTRL_ADDR_ISR             0x00c
#define XSHAPE_ACCEL_CTRL_ADDR_PRED_CLASS_DATA 0x010
#define XSHAPE_ACCEL_CTRL_BITS_PRED_CLASS_DATA 32
#define XSHAPE_ACCEL_CTRL_ADDR_PRED_CLASS_CTRL 0x014
#define XSHAPE_ACCEL_CTRL_ADDR_SCORES_BASE     0x020
#define XSHAPE_ACCEL_CTRL_ADDR_SCORES_HIGH     0x03f
#define XSHAPE_ACCEL_CTRL_WIDTH_SCORES         32
#define XSHAPE_ACCEL_CTRL_DEPTH_SCORES         5
#define XSHAPE_ACCEL_CTRL_ADDR_IMU_IN_BASE     0x400
#define XSHAPE_ACCEL_CTRL_ADDR_IMU_IN_HIGH     0x7ff
#define XSHAPE_ACCEL_CTRL_WIDTH_IMU_IN         8
#define XSHAPE_ACCEL_CTRL_DEPTH_IMU_IN         600

