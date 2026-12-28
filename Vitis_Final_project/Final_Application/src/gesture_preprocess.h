#ifndef GESTURE_PREPROCESS_H
#define GESTURE_PREPROCESS_H

#include <stdint.h>

#define NUM_CHANNELS    6
#define WINDOW_LEN      100
#define IMU_INPUT_BYTES (WINDOW_LEN * NUM_CHANNELS) /* 600 bajt */

typedef enum {
    FILTER_RAW = 0,
    FILTER_FIR = 1,
    FILTER_IIR = 2
} FilterMode_t;

void gesture_init(void);
void gesture_set_filter(FilterMode_t mode);
FilterMode_t gesture_get_filter(void);
const char *gesture_filter_name(FilterMode_t mode);

/*
 * 100 Hz-es mintavetelezes:
 * Visszateresi ertek: 1, ha a BTN2 elengedese utan elkeszult a 600 bajtos Q3.4 ablak.
 * filter_us_out: az aktiv ablak szuresenek osszesitett CPU ideje [us]
 * win_us_out:    az atmeretezes + normalizacio + Q3.4 kvantalas ideje [us]
 */
int gesture_process_sample(
    int16_t ax, int16_t ay, int16_t az,
    int16_t gx, int16_t gy, int16_t gz,
    int btn,
    int8_t imu_q_out[IMU_INPUT_BYTES],
    int *sample_count_out,
    double *filter_us_out,
    double *win_us_out
);

#endif