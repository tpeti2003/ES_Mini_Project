#include <stdio.h>
#include <string.h>
#include <stdint.h>

#include "xparameters.h"
#include "xil_io.h"
#include "xil_cache.h"
#include "xil_printf.h"
#include "xstatus.h"
#include "xiltimer.h"
#include "sleep.h"

#include "xgpio.h"
#include "xdevcfg.h"
#include "xdevcfg_hw.h"
#include "xuartps_hw.h"

#include "platform.h"
#include "gesture_preprocess.h"
#include "xshape_accel.h"

/* xxd -i paranccsal generalt partial bitstreamek */
#include "rm_cnn.h"
#include "rm_snn.h"

/******************************************************************************
 * HARDVER DEFINICIOK
 ******************************************************************************/

#define BRAM_BASE               XPAR_AXI_BRAM_CTRL_0_BASEADDR   /* 0x40000000 */
#define DFX_GPIO_BASEADDR       XPAR_DFX_DECOUPLE_BASEADDR      /* 0x41200000 */
#define PCAP_BASEADDR           XPAR_DEVCFG_BASEADDR            /* 0xF8007000 */
#define ACCEL_BASEADDR          XPAR_CNN_SHAPE_0_BASEADDR       /* 0x43C00000 */

#define GPIO_CHANNEL            1U
#define DECOUPLE_ENABLE         1U
#define DECOUPLE_DISABLE        0U

#define MAX_BITSTREAM_SIZE      2967004U
#define PCAP_TIMEOUT_MS         2000U

#define PCAP_COMPLETION_MASK \
    (XDCFG_IXR_DMA_DONE_MASK | XDCFG_IXR_D_P_DONE_MASK)

#define NUM_CLASSES             5

static const char *CLASS_NAMES[NUM_CLASSES] = {
    "Circle", "Square", "Triangle", "Stroke", "Idle"
};

/******************************************************************************
 * GLOBALIS DRIVER PELDANYOK ES DMA BUFFER
 ******************************************************************************/

static XGpio DfxGpio;
static XDcfg Dcfg;
static XShape_accel Accel;

static unsigned char DmaBuffer[MAX_BITSTREAM_SIZE]
    __attribute__((aligned(64)));

/******************************************************************************
 * DFX IDOMERO STRUKTURA ES FUGGVENYEK
 ******************************************************************************/

typedef struct {
    XTime TotalStart;
    XTime TotalEnd;
    XTime DecoupleStart;
    XTime DecoupleEnd;
    XTime CopyStart;
    XTime CopyEnd;
    XTime FlushStart;
    XTime FlushEnd;
    XTime SetupStart;
    XTime SetupEnd;
    XTime DmaStart;
    XTime DmaSubmitted;
    XTime DmaDone;
    XTime PcapDone;
    XTime RecoupleStart;
    XTime RecoupleEnd;
} DFX_Timing;

static uint64_t TimeToUs(XTime Start, XTime End)
{
    if (End < Start) return 0U;
    return ((uint64_t)(End - Start) * 1000000ULL) / (uint64_t)COUNTS_PER_SECOND;
}

static void PrintTime(const char *Name, XTime Start, XTime End)
{
    xil_printf("%s: %u us\r\n", Name, (unsigned int)TimeToUs(Start, End));
}

static void DFX_SetDecouple(unsigned int Enable)
{
    XGpio_DiscreteWrite(&DfxGpio, GPIO_CHANNEL,
                        Enable ? DECOUPLE_ENABLE : DECOUPLE_DISABLE);
}

static int DFX_InitGPIO(void)
{
    int Status = XGpio_Initialize(&DfxGpio, DFX_GPIO_BASEADDR);
    if (Status != XST_SUCCESS) {
        xil_printf("ERROR: Decoupling GPIO init failed\r\n");
        return XST_FAILURE;
    }
    XGpio_SetDataDirection(&DfxGpio, GPIO_CHANNEL, 0x00000000U);
    DFX_SetDecouple(1U);
    return XST_SUCCESS;
}

static int DFX_InitPCAP(void)
{
    XDcfg_Config *ConfigPtr = XDcfg_LookupConfig(PCAP_BASEADDR);
    if (ConfigPtr == NULL) {
        xil_printf("ERROR: DevCfg configuration not found\r\n");
        return XST_FAILURE;
    }
    int Status = XDcfg_CfgInitialize(&Dcfg, ConfigPtr, ConfigPtr->BaseAddr);
    if (Status != XST_SUCCESS) {
        xil_printf("ERROR: DevCfg initialization failed\r\n");
        return XST_FAILURE;
    }
    XDcfg_EnablePCAP(&Dcfg);
    XDcfg_SelectPcapInterface(&Dcfg);
    XDcfg_IntrClear(&Dcfg, PCAP_COMPLETION_MASK | XDCFG_IXR_ERROR_FLAGS_MASK);
    return XST_SUCCESS;
}

static int DFX_LoadPartial(
    const unsigned char *Bitstream,
    unsigned int SizeBytes,
    DFX_Timing *Timing
)
{
    int Status;
    u32 IntrStatus;
    u32 SizeWords;
    XTime CurrentTime, TimeoutStart;
    uintptr_t SourceAddress;
    int DmaFinished = 0;
    int PcapFinished = 0;

    if ((SizeBytes == 0U) ||
        (SizeBytes > MAX_BITSTREAM_SIZE) ||
        ((SizeBytes % 4U) != 0U)) {
        xil_printf("ERROR: Invalid bitstream size (%u)\r\n", SizeBytes);
        return XST_FAILURE;
    }

    SizeWords = SizeBytes / 4U;

    XTime_GetTime(&Timing->CopyStart);
    memcpy(DmaBuffer, Bitstream, SizeBytes);
    XTime_GetTime(&Timing->CopyEnd);

    XTime_GetTime(&Timing->FlushStart);
    Xil_DCacheFlushRange((INTPTR)DmaBuffer, SizeBytes);
    XTime_GetTime(&Timing->FlushEnd);

    XTime_GetTime(&Timing->SetupStart);
    if (XDcfg_IsDmaBusy(&Dcfg) == XST_SUCCESS) {
        xil_printf("ERROR: PCAP DMA busy\r\n");
        return XST_FAILURE;
    }
    XDcfg_EnablePCAP(&Dcfg);
    XDcfg_SelectPcapInterface(&Dcfg);
    XDcfg_IntrClear(&Dcfg, PCAP_COMPLETION_MASK | XDCFG_IXR_ERROR_FLAGS_MASK);
    XTime_GetTime(&Timing->SetupEnd);

    SourceAddress = ((uintptr_t)DmaBuffer) | (uintptr_t)1U;
    XTime_GetTime(&Timing->DmaStart);
    Status = XDcfg_Transfer(
        &Dcfg,
        (void *)SourceAddress,
        SizeWords,
        (void *)(uintptr_t)XDCFG_DMA_INVALID_ADDRESS,
        0U,
        XDCFG_NON_SECURE_PCAP_WRITE
    );
    XTime_GetTime(&Timing->DmaSubmitted);

    if (Status != XST_SUCCESS) {
        xil_printf("ERROR: XDcfg_Transfer failed: %d\r\n", Status);
        return XST_FAILURE;
    }

    XTime_GetTime(&TimeoutStart);
    while (1) {
        IntrStatus = XDcfg_IntrGetStatus(&Dcfg);
        if ((IntrStatus & XDCFG_IXR_ERROR_FLAGS_MASK) != 0U) {
            xil_printf("ERROR: PCAP status = 0x%08x\r\n", IntrStatus);
            return XST_FAILURE;
        }
        if (!DmaFinished && ((IntrStatus & XDCFG_IXR_DMA_DONE_MASK) != 0U)) {
            XTime_GetTime(&Timing->DmaDone);
            DmaFinished = 1;
        }
        if (!PcapFinished && ((IntrStatus & XDCFG_IXR_D_P_DONE_MASK) != 0U)) {
            XTime_GetTime(&Timing->PcapDone);
            PcapFinished = 1;
        }
        if (DmaFinished && PcapFinished) break;

        XTime_GetTime(&CurrentTime);
        if (TimeToUs(TimeoutStart, CurrentTime) >= ((uint64_t)PCAP_TIMEOUT_MS * 1000ULL)) {
            xil_printf("ERROR: PCAP timeout\r\n");
            return XST_FAILURE;
        }
    }
    return XST_SUCCESS;
}

static void DFX_PrintTiming(const char *RMName, const DFX_Timing *Timing, unsigned int SizeBytes)
{
    xil_printf("\r\n========================================\r\n");
    xil_printf(" DFX TIMING REPORT: %s (%u bytes)\r\n", RMName, SizeBytes);
    xil_printf("========================================\r\n");
    PrintTime("1. Decoupling       ", Timing->DecoupleStart, Timing->DecoupleEnd);
    PrintTime("2. Memory copy      ", Timing->CopyStart,     Timing->CopyEnd);
    PrintTime("3. Cache flush      ", Timing->FlushStart,    Timing->FlushEnd);
    PrintTime("4. PCAP setup       ", Timing->SetupStart,    Timing->SetupEnd);
    PrintTime("5. DMA submission   ", Timing->DmaStart,      Timing->DmaSubmitted);
    PrintTime("6. DMA completion   ", Timing->DmaStart,      Timing->DmaDone);
    PrintTime("7. PCAP completion  ", Timing->DmaStart,      Timing->PcapDone);
    PrintTime("8. Recoupling       ", Timing->RecoupleStart, Timing->RecoupleEnd);
    xil_printf("----------------------------------------\r\n");
    PrintTime("TOTAL DFX TIME      ", Timing->TotalStart,    Timing->TotalEnd);
    xil_printf("========================================\r\n\r\n");
}

static int Init_Accelerator(void)
{
    XShape_accel_Config cfg = {
        .Ctrl_BaseAddress = ACCEL_BASEADDR
    };
    return XShape_accel_CfgInitialize(&Accel, &cfg);
}

static int DFX_SwitchRM(const unsigned char *Bitstream, unsigned int SizeBytes, const char *RMName)
{
    DFX_Timing Timing;
    memset(&Timing, 0, sizeof(Timing));

    xil_printf("\r\n[DFX] Switching to %s...\r\n", RMName);
    XTime_GetTime(&Timing.TotalStart);

    XTime_GetTime(&Timing.DecoupleStart);
    DFX_SetDecouple(1U);
    XTime_GetTime(&Timing.DecoupleEnd);

    if (DFX_LoadPartial(Bitstream, SizeBytes, &Timing) != XST_SUCCESS) {
        xil_printf("ERROR: Failed to load %s\r\n", RMName);
        return XST_FAILURE;
    }

    XTime_GetTime(&Timing.RecoupleStart);
    DFX_SetDecouple(0U);
    XTime_GetTime(&Timing.RecoupleEnd);

    XTime_GetTime(&Timing.TotalEnd);

    Init_Accelerator();
    DFX_PrintTiming(RMName, &Timing, SizeBytes);
    return XST_SUCCESS;
}

/******************************************************************************
 * 5-OSZTALYOS HLS GYORSITO FUTTATASA (CNN / SNN)
 ******************************************************************************/

static void Run_Accel_Inference(const int8_t imu_q[IMU_INPUT_BYTES], const char *ModeName)
{
    XTime t_tx0, t_tx1, t_inf0, t_inf1, t_rx0, t_rx1;

    /* 600 db int8_t -> 150 db 32-bites AXI-Lite szo (4 csatorna/bajt per szo) */
    word_type packed_in[150];
    for (int i = 0; i < 150; i++) {
        uint8_t b0 = (uint8_t)imu_q[i * 4 + 0];
        uint8_t b1 = (uint8_t)imu_q[i * 4 + 1];
        uint8_t b2 = (uint8_t)imu_q[i * 4 + 2];
        uint8_t b3 = (uint8_t)imu_q[i * 4 + 3];
        packed_in[i] = ((word_type)b3 << 24) | ((word_type)b2 << 16) |
                       ((word_type)b1 << 8)  | (word_type)b0;
    }

    XTime_GetTime(&t_tx0);
    XShape_accel_Write_imu_in_Words(&Accel, 0, packed_in, 150);
    XTime_GetTime(&t_tx1);

    /* Hardveres inferencia inditasa es kesleltetes merese */
    XTime_GetTime(&t_inf0);
    XShape_accel_Start(&Accel);
    while (!XShape_accel_IsDone(&Accel)) {
    }
    XTime_GetTime(&t_inf1);

    /* Eredmeny es 5 osztaly pontszamanak kiolvasasa */
    XTime_GetTime(&t_rx0);
    u32 pred_class = XShape_accel_Get_pred_class(&Accel);
    word_type raw_scores[NUM_CLASSES] = {0};
    float scores_f[NUM_CLASSES] = {0.0f};
    XShape_accel_Read_scores_Words(&Accel, 0, raw_scores, NUM_CLASSES);
    XTime_GetTime(&t_rx1);

    for (int i = 0; i < NUM_CLASSES; i++) {
        memcpy(&scores_f[i], &raw_scores[i], sizeof(float));
    }

    double tx_us  = (double)(t_tx1  - t_tx0)  * 1000000.0 / (double)COUNTS_PER_SECOND;
    double inf_us = (double)(t_inf1 - t_inf0) * 1000000.0 / (double)COUNTS_PER_SECOND;
    double rx_us  = (double)(t_rx1  - t_rx0)  * 1000000.0 / (double)COUNTS_PER_SECOND;
    const char *label = (pred_class < NUM_CLASSES) ? CLASS_NAMES[pred_class] : "Unknown";

    printf("[%s | %s] Pred: %lu (%s) | HW Infer: %.2f us | AXI Tx/Rx: %.1f/%.1f us | Scores: [%.2f, %.2f, %.2f, %.2f, %.2f]\n",
           ModeName, gesture_filter_name(gesture_get_filter()),
           (unsigned long)pred_class, label, inf_us, tx_us, rx_us,
           scores_f[0], scores_f[1], scores_f[2], scores_f[3], scores_f[4]);
}

/******************************************************************************
 * FO PROGRAM
 ******************************************************************************/

int main(void)
{
    uint32_t raw[12];
    int8_t imu_q[IMU_INPUT_BYTES] = {0};
    int has_cached_window = 0;
    int active_mode = 0; /* 0 = CNN, 1 = SNN */
    uint32_t seq_id = 0;

    init_platform();

    if (DFX_InitGPIO() != XST_SUCCESS || DFX_InitPCAP() != XST_SUCCESS) {
        xil_printf("FATAL: DFX hardware init failed!\r\n");
        while (1) { sleep(1); }
    }

    gesture_init();
    gesture_set_filter(FILTER_IIR);

    /* Alapertelmezett mod: CNN betoltese */
    DFX_SwitchRM(rm_cnn_bin, rm_cnn_bin_len, "CNN");

    printf("PYNQ-Z2 5-Class IMU Gesture + DFX Pipeline Ready.\n");
    printf("Controls:\n");
    printf("  SW0 = IMU Enable | Hold BTN2 = Draw Gesture\n");
    printf("  UART 'c' = CNN, 's' = SNN, 'm' = Toggle CNN/SNN\n");
    printf("  UART '0' = RAW, '1' = FIR, '2' = IIR, 'r' = Replay last gesture\n\n");

    while (1) {
        for (int i = 0; i < 12; i++) {
            raw[i] = Xil_In32(BRAM_BASE + (i * 4));
        }

        /* Elso 6 bajt: gx, gy, gz | Kovetkezo 6 bajt: ax, ay, az */
        int16_t gx = (int16_t)(((raw[1]  & 0xFF) << 8) | (raw[0]  & 0xFF));
        int16_t gy = (int16_t)(((raw[3]  & 0xFF) << 8) | (raw[2]  & 0xFF));
        int16_t gz = (int16_t)(((raw[5]  & 0xFF) << 8) | (raw[4]  & 0xFF));
        int16_t ax = (int16_t)(((raw[7]  & 0xFF) << 8) | (raw[6]  & 0xFF));
        int16_t ay = (int16_t)(((raw[9]  & 0xFF) << 8) | (raw[8]  & 0xFF));
        int16_t az = (int16_t)(((raw[11] & 0xFF) << 8) | (raw[10] & 0xFF));

        int btn = (raw[0] >> 16) & 0x1;
        int en  = (raw[0] >> 17) & 0x1;

        /* Nem-blokkolo UART parancsok (rajzolason kivul) */
        if ((btn == 0) && XUartPs_IsReceiveData(STDIN_BASEADDRESS)) {
            char cmd = (char)XUartPs_RecvByte(STDIN_BASEADDRESS);
            int target_mode = active_mode;

            if (cmd == 'c' || cmd == 'C') {
                target_mode = 0;
            } else if (cmd == 's' || cmd == 'S') {
                target_mode = 1;
            } else if (cmd == 'm' || cmd == 'M') {
                target_mode = 1 - active_mode;
            } else if (cmd == '0') {
                gesture_set_filter(FILTER_RAW);
                printf("[FILTER] Active preprocessing: RAW\n");
            } else if (cmd == '1') {
                gesture_set_filter(FILTER_FIR);
                printf("[FILTER] Active preprocessing: FIR (15-tap)\n");
            } else if (cmd == '2') {
                gesture_set_filter(FILTER_IIR);
                printf("[FILTER] Active preprocessing: IIR (2nd-order Butterworth)\n");
            } else if ((cmd == 'r' || cmd == 'R') && has_cached_window) {
                printf("[REPLAY #%lu] Running cached window on %s...\n",
                       (unsigned long)seq_id, active_mode ? "SNN" : "CNN");
                Run_Accel_Inference(imu_q, active_mode ? "SNN" : "CNN");
            }

            if (target_mode != active_mode) {
                int sw_status = (target_mode == 0)
                    ? DFX_SwitchRM(rm_cnn_bin, rm_cnn_bin_len, "CNN")
                    : DFX_SwitchRM(rm_snn_bin, rm_snn_bin_len, "SNN");
                if (sw_status == XST_SUCCESS) {
                    active_mode = target_mode;
                }
            }
        }

        int sample_cnt = 0;
        double filter_us = 0.0, win_us = 0.0;
        int ready = gesture_process_sample(
            ax, ay, az, gx, gy, gz, btn,
            imu_q, &sample_cnt, &filter_us, &win_us
        );

        if (ready) {
            seq_id++;
            has_cached_window = 1;
            printf("\n[GESTURE #%lu] Samples=%d | SW0(en)=%d | Filter(%s)=%.1f us | Win+Norm=%.1f us\n",
                   (unsigned long)seq_id, sample_cnt, en,
                   gesture_filter_name(gesture_get_filter()), filter_us, win_us);

            Run_Accel_Inference(imu_q, active_mode ? "SNN" : "CNN");
        }

        usleep(10000); /* 10 ms -> 100 Hz */
    }

    cleanup_platform();
    return 0;
}