#include <math.h>
#include <string.h>
#include "xiltimer.h"
#include "gesture_preprocess.h"
#include "preproc_params.h"

#define PRE_SAMPLES         25
#define MIN_ACTIVE_SAMPLES  10
#define MAX_ACTIVE_SAMPLES  400

#define ACC_SENS_G          0.000122f   /* +/- 4g -> g */
#define GYRO_SENS_DPS       0.0175f     /* +/- 500 dps -> deg/s */

static FilterMode_t current_filter = FILTER_IIR;

/* Nyugalmi baseline (btn == 0) puffer */
static float pre_buf[PRE_SAMPLES][NUM_CHANNELS];
static int pre_count = 0;
static int pre_idx = 0;
static float baseline[NUM_CHANNELS];

/* Kauzalis FIR es 2. rendu IIR allapotvaltozok */
static float fir_hist[NUM_CHANNELS][FIR_TAPS];
static float iir_x[NUM_CHANNELS][3];
static float iir_y[NUM_CHANNELS][3];

/* Aktiv gesztus (btn == 1) puffer */
static float act_buf[MAX_ACTIVE_SAMPLES][NUM_CHANNELS];
static int act_count = 0;
static int prev_btn = 0;
static double accum_filter_us = 0.0;

static void reset_filter_states(void)
{
    memset(fir_hist, 0, sizeof(fir_hist));
    memset(iir_x, 0, sizeof(iir_x));
    memset(iir_y, 0, sizeof(iir_y));
}

void gesture_init(void)
{
    pre_count = 0;
    pre_idx = 0;
    act_count = 0;
    prev_btn = 0;
    accum_filter_us = 0.0;
    memset(pre_buf, 0, sizeof(pre_buf));
    memset(baseline, 0, sizeof(baseline));
    reset_filter_states();
}

void gesture_set_filter(FilterMode_t mode)
{
    current_filter = mode;
    reset_filter_states();
}

FilterMode_t gesture_get_filter(void)
{
    return current_filter;
}

const char *gesture_filter_name(FilterMode_t mode)
{
    switch (mode) {
        case FILTER_RAW: return "RAW";
        case FILTER_FIR: return "FIR";
        case FILTER_IIR: return "IIR";
        default:         return "UNK";
    }
}

static void filter_sample(const float in_val[NUM_CHANNELS], float out_val[NUM_CHANNELS])
{
    if (current_filter == FILTER_RAW) {
        for (int c = 0; c < NUM_CHANNELS; c++) {
            out_val[c] = in_val[c];
        }
    } else if (current_filter == FILTER_FIR) {
        for (int c = 0; c < NUM_CHANNELS; c++) {
            for (int k = FIR_TAPS - 1; k > 0; k--) {
                fir_hist[c][k] = fir_hist[c][k - 1];
            }
            fir_hist[c][0] = in_val[c];

            float acc = 0.0f;
            for (int k = 0; k < FIR_TAPS; k++) {
                acc += FIR_B[k] * fir_hist[c][k];
            }
            out_val[c] = acc;
        }
    } else { /* FILTER_IIR: 2. rendu Butterworth Direct Form I */
        for (int c = 0; c < NUM_CHANNELS; c++) {
            iir_x[c][2] = iir_x[c][1];
            iir_x[c][1] = iir_x[c][0];
            iir_x[c][0] = in_val[c];

            float y0 = IIR_B[0] * iir_x[c][0]
                     + IIR_B[1] * iir_x[c][1]
                     + IIR_B[2] * iir_x[c][2]
                     - IIR_A[1] * iir_y[c][1]
                     - IIR_A[2] * iir_y[c][2];

            iir_y[c][2] = iir_y[c][1];
            iir_y[c][1] = y0;
            iir_y[c][0] = y0;
            out_val[c] = y0;
        }
    }
}

int gesture_process_sample(
    int16_t ax, int16_t ay, int16_t az,
    int16_t gx, int16_t gy, int16_t gz,
    int btn,
    int8_t imu_q_out[IMU_INPUT_BYTES],
    int *sample_count_out,
    double *filter_us_out,
    double *win_us_out
)
{
    XTime tf0, tf1, tw0, tw1;
    float phys[NUM_CHANNELS] = {
        (float)ax * ACC_SENS_G,
        (float)ay * ACC_SENS_G,
        (float)az * ACC_SENS_G,
        (float)gx * GYRO_SENS_DPS,
        (float)gy * GYRO_SENS_DPS,
        (float)gz * GYRO_SENS_DPS
    };

    /* Nyugalmi allapotban frissitjuk a gravitacios/gyro baseline atlagot */
    if (btn == 0) {
        for (int c = 0; c < NUM_CHANNELS; c++) {
            pre_buf[pre_idx][c] = phys[c];
        }
        pre_idx = (pre_idx + 1) % PRE_SAMPLES;
        if (pre_count < PRE_SAMPLES) {
            pre_count++;
        }

        if (pre_count > 0) {
            for (int c = 0; c < NUM_CHANNELS; c++) {
                float sum = 0.0f;
                for (int i = 0; i < pre_count; i++) {
                    sum += pre_buf[i][c];
                }
                baseline[c] = sum / (float)pre_count;
            }
        }
    }

    float zeroed[NUM_CHANNELS];
    float filtered[NUM_CHANNELS];
    for (int c = 0; c < NUM_CHANNELS; c++) {
        zeroed[c] = phys[c] - baseline[c];
    }

    /* Kauzalis szures minden mintan (tranziens lecseng a nyugalmi szakaszban) */
    XTime_GetTime(&tf0);
    filter_sample(zeroed, filtered);
    XTime_GetTime(&tf1);
    double step_filt_us = (double)(tf1 - tf0) * 1000000.0 / (double)COUNTS_PER_SECOND;

    if (btn == 1) {
        if (prev_btn == 0) {
            act_count = 0;
            accum_filter_us = 0.0;
        }
        if (act_count < MAX_ACTIVE_SAMPLES) {
            for (int c = 0; c < NUM_CHANNELS; c++) {
                act_buf[act_count][c] = filtered[c];
            }
            act_count++;
            accum_filter_us += step_filt_us;
        }
        prev_btn = 1;
        return 0;
    }

    /* btn == 0: ha most engedtuk el a gombot, osszeallitjuk a 100x6-os ablakot */
    int ready = 0;
    if (prev_btn == 1 && act_count >= MIN_ACTIVE_SAMPLES) {
        XTime_GetTime(&tw0);

        for (int t = 0; t < WINDOW_LEN; t++) {
            float pos = (float)t * (float)(act_count - 1) / (float)(WINDOW_LEN - 1);
            int i0 = (int)pos;
            int i1 = (i0 + 1 < act_count) ? (i0 + 1) : (act_count - 1);
            float frac = pos - (float)i0;

            for (int c = 0; c < NUM_CHANNELS; c++) {
                float interp_val = act_buf[i0][c] * (1.0f - frac) + act_buf[i1][c] * frac;
                float norm_val = (interp_val - NORM_MEAN[c]) / NORM_STD[c];

                /* Q3.4 fixpontos kvantalas (scale = 16.0) */
                int q = (int)roundf(norm_val * 16.0f);
                if (q < -128) q = -128;
                if (q > 127)  q = 127;
                imu_q_out[t * NUM_CHANNELS + c] = (int8_t)q;
            }
        }

        XTime_GetTime(&tw1);

        if (sample_count_out) *sample_count_out = act_count;
        if (filter_us_out)    *filter_us_out    = accum_filter_us;
        if (win_us_out)       *win_us_out       = (double)(tw1 - tw0) * 1000000.0 / (double)COUNTS_PER_SECOND;
        ready = 1;
    }

    prev_btn = 0;
    act_count = 0;
    return ready;
}