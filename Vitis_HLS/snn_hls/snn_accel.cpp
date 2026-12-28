#include <stdint.h>
#include "snn_weights.h"

void shape_accel(
    const int8_t imu_in[600],
    float scores[5],
    int *pred_class
) {
#pragma HLS INTERFACE s_axilite port=return bundle=CTRL
#pragma HLS INTERFACE s_axilite port=imu_in bundle=CTRL
#pragma HLS INTERFACE s_axilite port=scores bundle=CTRL
#pragma HLS INTERFACE s_axilite port=pred_class bundle=CTRL

    // Q3.4 skalan (1.0 -> 16): SPIKE_THRESH = 0.35 * 16 = 6, LIF_THRESH = 1.0 * 64 = 64
    const int16_t ENC_TH = 6;
    const int16_t LIF_TH = 64;

    int16_t mem1[32] = {0};
    int16_t mem2[24] = {0};
    int32_t out_acc[5] = {0};
    int16_t prev_bin[6] = {0};

    // 20 szimulacios idolepes (5 minta atlagolasa lepesenkent)
    for (int t = 0; t < 20; t++) {
        uint8_t s0[12] = {0};
        for (int c = 0; c < 6; c++) {
#pragma HLS PIPELINE II=1
            int16_t sum5 = 0;
            for (int k = 0; k < 5; k++) {
                sum5 += (int16_t)imu_in[(t * 5 + k) * 6 + c];
            }
            int16_t cur = (sum5 * 205) >> 10;
            int16_t diff = cur - prev_bin[c];
            prev_bin[c] = cur;
            s0[c]     = (diff >  ENC_TH) ? 1 : 0; // ON tuske
            s0[c + 6] = (diff < -ENC_TH) ? 1 : 0; // OFF tuske
        }

        // 1. LIF reteg: 12 -> 32 (szorzas nelkuli esemenyvezerelt osszegzes)
        uint8_t s1[32] = {0};
        for (int j = 0; j < 32; j++) {
#pragma HLS PIPELINE II=1
            int16_t v = mem1[j] - (mem1[j] >> 3) + SNN_FC1_B[j]; // beta = 7/8 = 0.875
            for (int i = 0; i < 12; i++) {
                if (s0[i]) v += (int16_t)SNN_FC1_W[j * 12 + i];
            }
            if (v >= LIF_TH) {
                s1[j] = 1;
                v -= LIF_TH;
            }
            mem1[j] = v;
        }

        // 2. LIF reteg: 32 -> 24
        uint8_t s2[24] = {0};
        for (int j = 0; j < 24; j++) {
#pragma HLS PIPELINE II=1
            int16_t v = mem2[j] - (mem2[j] >> 3) + SNN_FC2_B[j];
            for (int i = 0; i < 32; i++) {
                if (s1[i]) v += (int16_t)SNN_FC2_W[j * 32 + i];
            }
            if (v >= LIF_TH) {
                s2[j] = 1;
                v -= LIF_TH;
            }
            mem2[j] = v;
        }

        // 3. Readout akkumulacio: 24 -> 5
        for (int cls = 0; cls < 5; cls++) {
#pragma HLS PIPELINE II=1
            int32_t v = (int32_t)SNN_OUT_B[cls];
            for (int i = 0; i < 24; i++) {
                if (s2[i]) v += (int32_t)SNN_OUT_W[cls * 24 + i];
            }
            out_acc[cls] += v;
        }
    }

    int best_cls = 0;
    int32_t best_acc = 0;
    for (int cls = 0; cls < 5; cls++) {
        int32_t cur_acc = out_acc[cls];
        scores[cls] = (float)cur_acc * (1.0f / 1280.0f);
        if (cls == 0 || cur_acc > best_acc) {
            best_acc = cur_acc;
            best_cls = cls;
        }
    }
    *pred_class = best_cls;
}