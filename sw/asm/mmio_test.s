.section .text.init
.globl _start
_start:
    lui t0, 0xC0000
    li t1, 128
    sw t1, 0x010(t0)
    li t2, 784
    sw t2, 0x014(t0)
    lw t3, 0x010(t0)
    lw t4, 0x014(t0)
    li t5, 1
    sw t5, 0x000(t0)
wait_loop:
    lw t6, 0x004(t0)
    bnez t6, wait_loop
done:
    j done
