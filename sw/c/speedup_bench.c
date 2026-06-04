#include <stdint.h>
#include "cop_mmio.h"
#define RESULT_ADDR    0x00001F00
#define HW_CYCLES      (*(volatile uint32_t*)(RESULT_ADDR + 0x00))
#define SW_CYCLES      (*(volatile uint32_t*)(RESULT_ADDR + 0x04))
#define ROWS 128
#define COLS 128
volatile int8_t*   input_ptr  = (volatile int8_t*)0x00001000;
volatile int8_t*   weight_ptr = (volatile int8_t*)0x00002000;
void run_hardware_bench() {
    COP_L1_WT_BASE   = 0;
    COP_L1_BIAS_BASE = 0;
    COP_L1_ROWS      = 128;
    COP_L1_COLS      = 784;
    COP_L2_WT_BASE   = 25088;
    COP_L2_BIAS_BASE = 128;
    COP_L2_ROWS      = 10;
    COP_L2_COLS      = 128;
    COP_INTER_SHIFT  = 11;
    COP_START        = 1;
    COP_START        = 0;
    cop_wait();
}
volatile int32_t sw_bench_sink;
void run_software_bench() {
    int32_t sum = 0;
    for (int c = 0; c < 784; c++) {
        sum += input_ptr[c] * weight_ptr[c];
    }
    sw_bench_sink = sum;
}
int main(void) {
    uint32_t t0, t1;
    t0 = rdcycle();
    run_hardware_bench();
    t1 = rdcycle();
    HW_CYCLES = t1 - t0;
    t0 = rdcycle();
    run_software_bench();
    t1 = rdcycle();
    SW_CYCLES = (t1 - t0) * 128;
    *((volatile uint32_t*)(COP_BASE + 0x02C)) = HW_CYCLES;
    *((volatile uint32_t*)(COP_BASE + 0x030)) = SW_CYCLES;
    *((volatile uint32_t*)(RESULT_ADDR + 0x10)) = 0xDEADEAD;
    while(1);
    return 0;
}
