#include "nios2_ctrl_reg_macros.h"

/* function prototypes */
void main(void);
void interrupt_handler(void);
void the_exception(void);

/* EXTERN = declared in main.c */
extern volatile int *GPIO;
extern volatile int *Led;

/* Reset handler */
void the_reset(void) __attribute__ ((section(".reset")));
void the_reset(void)
{
    asm (".set noat");
    asm (".set nobreak");
    asm ("movia r2, main");
    asm ("jmp r2");
}

/* Exception handler (DO NOT MODIFY STRUCTURE) */
void the_exception(void) __attribute__ ((section(".exceptions")));
void the_exception(void)
{
    asm (".set noat");
    asm (".set nobreak");
    asm ("subi sp, sp, 128");
    asm ("stw et, 96(sp)");
    asm ("rdctl et, ctl4");
    asm ("beq et, r0, SKIP_EA_DEC");
    asm ("subi ea, ea, 4");
    asm ("SKIP_EA_DEC:");
    asm ("stw r1, 4(sp)");
    asm ("stw r2, 8(sp)");
    asm ("stw r3, 12(sp)");
    asm ("stw r4, 16(sp)");
    asm ("stw r5, 20(sp)");
    asm ("stw r6, 24(sp)");
    asm ("stw r7, 28(sp)");
    asm ("stw r8, 32(sp)");
    asm ("stw r9, 36(sp)");
    asm ("stw r10, 40(sp)");
    asm ("stw r11, 44(sp)");
    asm ("stw r12, 48(sp)");
    asm ("stw r13, 52(sp)");
    asm ("stw r14, 56(sp)");
    asm ("stw r15, 60(sp)");
    asm ("stw r16, 64(sp)");
    asm ("stw r17, 68(sp)");
    asm ("stw r18, 72(sp)");
    asm ("stw r19, 76(sp)");
    asm ("stw r20, 80(sp)");
    asm ("stw r21, 84(sp)");
    asm ("stw r22, 88(sp)");
    asm ("stw r23, 92(sp)");
    asm ("stw r25, 100(sp)");
    asm ("stw r26, 104(sp)");
    asm ("stw r28, 112(sp)");
    asm ("stw r29, 116(sp)");
    asm ("stw r30, 120(sp)");
    asm ("stw r31, 124(sp)");
    asm ("addi fp, sp, 128");
    asm ("call interrupt_handler");
    asm ("ldw r1, 4(sp)");
    asm ("ldw r2, 8(sp)");
    asm ("ldw r3, 12(sp)");
    asm ("ldw r4, 16(sp)");
    asm ("ldw r5, 20(sp)");
    asm ("ldw r6, 24(sp)");
    asm ("ldw r7, 28(sp)");
    asm ("ldw r8, 32(sp)");
    asm ("ldw r9, 36(sp)");
    asm ("ldw r10, 40(sp)");
    asm ("ldw r11, 44(sp)");
    asm ("ldw r12, 48(sp)");
    asm ("ldw r13, 52(sp)");
    asm ("ldw r14, 56(sp)");
    asm ("ldw r15, 60(sp)");
    asm ("ldw r16, 64(sp)");
    asm ("ldw r17, 68(sp)");
    asm ("ldw r18, 72(sp)");
    asm ("ldw r19, 76(sp)");
    asm ("ldw r20, 80(sp)");
    asm ("ldw r21, 84(sp)");
    asm ("ldw r22, 88(sp)");
    asm ("ldw r23, 92(sp)");
    asm ("ldw r24, 96(sp)");
    asm ("ldw r25, 100(sp)");
    asm ("ldw r26, 104(sp)");
    asm ("ldw r28, 112(sp)");
    asm ("ldw r29, 116(sp)");
    asm ("ldw r30, 120(sp)");
    asm ("ldw r31, 124(sp)");
    asm ("addi sp, sp, 128");
    asm ("eret");
}

/* ---------------- INTERRUPT HANDLER ---------------- */
/* EXTERN = declared in main.c */
extern volatile int *GPIO;
extern volatile int *Led;
extern volatile int *MSB;
extern volatile int *Hex0;
extern volatile int *Uart;

void interrupt_handler(void)
{
    int ipending;
    char charRec;
    NIOS2_READ_IPENDING(ipending);

    // MSB interrupt (IRQ1)
    if (ipending & 0x1)   // bit 1 = IRQ1
    {
        static int count = 0;
        *GPIO = 0x1;

        // Counter service → increment LED pattern
        count++;
        *Led = count;

        *GPIO = 0;

        *(Uart) = '9';
        // Clear MSB edge capture
        *(MSB + 3) = 0;
    }

    if (ipending & 0x2)   // bit 0 = IRQ0
        {
            charRec = *(Uart);          // read received character from UART data register
            alt_putchar(charRec);       // print character to NIOS console window

            switch (charRec)
            {
                case '0': *Hex0 = 0x40; break;  //  0  →  0b0111111  →  0x40 (segments for 0)
                case '1': *Hex0 = 0x79; break;  //  1  →  0b0000110  →  0x79 (segments for 1)
                case '2': *Hex0 = 0x24; break;  //  2  →  0b1011011  →  0x24 (segments for 2)
                case '3': *Hex0 = 0x30; break;  //  3  →  0b1001111  →  0x30 (segments for 3)
                case '4': *Hex0 = 0x19; break;  //  4  →  0b1100110  →  0x19 (segments for 4)
                case '5': *Hex0 = 0x12; break;  //  5  →  0b1101101  →  0x12 (segments for 5)
                case '6': *Hex0 = 0x02; break;  //  6  →  0b1111101  →  0x02 (segments for 6)
                case '7': *Hex0 = 0x78; break;  //  7  →  0b0000111  →  0x78 (segments for 7)
                case '8': *Hex0 = 0x00; break;  //  8  →  0b1111111  →  0x00 (segments for 8)
                case '9': *Hex0 = 0x10; break;  //  9  →  0b1101111  →  0x10 (segments for 9)
                default:  *Hex0 = 0x49; break;  //  E  →  error/unknown character
            }
        }
}
