#include <stdio.h>
#include <stdint.h>
#include "xil_io.h"
#include "xparameters.h"
#include "sleep.h"

#define BRAM_BASE XPAR_AXI_BRAM_CTRL_0_BASEADDR

int main() {
    uint32_t raw[12];
    while (1) {
        for (int i = 0; i < 12; i++) {
            raw[i] = Xil_In32(BRAM_BASE + (i * 4));
        }

        int16_t gx = (int16_t)(((raw[1]  & 0xFF) << 8) | (raw[0]  & 0xFF));
        int16_t gy = (int16_t)(((raw[3]  & 0xFF) << 8) | (raw[2]  & 0xFF));
        int16_t gz = (int16_t)(((raw[5]  & 0xFF) << 8) | (raw[4]  & 0xFF));
        int16_t ax = (int16_t)(((raw[7]  & 0xFF) << 8) | (raw[6]  & 0xFF));
        int16_t ay = (int16_t)(((raw[9]  & 0xFF) << 8) | (raw[8]  & 0xFF));
        int16_t az = (int16_t)(((raw[11] & 0xFF) << 8) | (raw[10] & 0xFF));
        int btn    = (raw[0] >> 16) & 0x1;
        int en     = (raw[0] >> 17) & 0x1;

        printf("%d,%d,%d,%d,%d,%d,%d,%d\n", ax, ay, az, gx, gy, gz, btn, en);
        usleep(10000); // 10 ms -> ~100 Hz
    }
    return 0;
}