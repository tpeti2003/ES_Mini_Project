#include <stdint.h>
#include "cnn_weights.h"

void shape_accel(const int8_t imu_in[600], float scores[5], int *pred_class) {
#pragma HLS INTERFACE s_axilite port=return bundle=CTRL
#pragma HLS INTERFACE s_axilite port=imu_in bundle=CTRL
#pragma HLS INTERFACE s_axilite port=scores bundle=CTRL
#pragma HLS INTERFACE s_axilite port=pred_class bundle=CTRL

    // Bemenet atrendezese (6 csatorna x 100 idolepes), Q3.4 fixpontos
    int8_t in_buf[6][100];
#pragma HLS ARRAY_PARTITION variable=in_buf complete dim=1
    for (int t = 0; t < 100; t++) {
#pragma HLS PIPELINE II=1
        for (int c = 0; c < 6; c++) {
            in_buf[c][t] = imu_in[t * 6 + c];
        }
    }

    // 1. Conv1D: 6 -> 16, kernel=5, stride=2, pad=2 + ReLU -> (16, 50)
    int8_t c1_out[16][50];
    for (int oc = 0; oc < 16; oc++) {
        for (int t = 0; t < 50; t++) {
#pragma HLS PIPELINE II=1
            int32_t acc = CNN_C1_B[oc];
            int t_base = t * 2 - 2;
            for (int ic = 0; ic < 6; ic++) {
                for (int k = 0; k < 5; k++) {
                    int idx = t_base + k;
                    if (idx >= 0 && idx < 100) {
                        acc += (int32_t)in_buf[ic][idx] * (int32_t)CNN_C1_W[(oc * 6 + ic) * 5 + k];
                    }
                }
            }
            int32_t scaled = acc >> 6; // Vissza Q3.4 formatumba
            if (scaled < 0) scaled = 0;
            if (scaled > 127) scaled = 127;
            c1_out[oc][t] = (int8_t)scaled;
        }
    }

    // 2. MaxPool1D(2) -> (16, 25)
    int8_t p1_out[16][25];
    for (int oc = 0; oc < 16; oc++) {
        for (int t = 0; t < 25; t++) {
#pragma HLS PIPELINE II=1
            int8_t a = c1_out[oc][t * 2];
            int8_t b = c1_out[oc][t * 2 + 1];
            p1_out[oc][t] = (a > b) ? a : b;
        }
    }

    // 3. Conv1D: 16 -> 24, kernel=3, stride=2, pad=1 + ReLU + Global Avg Pool -> (24)
    int32_t gap_acc[24];
    for (int oc = 0; oc < 24; oc++) {
        int32_t sum_t = 0;
        for (int t = 0; t < 13; t++) {
#pragma HLS PIPELINE II=1
            int32_t acc = CNN_C2_B[oc];
            int t_base = t * 2 - 1;
            for (int ic = 0; ic < 16; ic++) {
                for (int k = 0; k < 3; k++) {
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

    // 4. Linear: 24 -> 5 + Argmax
    int best_cls = 0;
int32_t best_acc = 0;
for (int cls = 0; cls < 5; cls++) {
    int32_t acc = CNN_FC_B[cls];
    for (int i = 0; i < 24; i++) {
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
