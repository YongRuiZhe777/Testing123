#include "nios2_ctrl_reg_macros.h"

volatile int *Led    = (int *) 0x04009070;
volatile int *GPIO   = (int *) 0x04009030;
volatile int *Key_1  = (int *) 0x04009050;
volatile int *Led_8  = (int *) 0x04009040;
volatile int *MSB    = (int *) 0x04009060;
volatile int *Hex0   = (int *) 0x04009020;
volatile int *Uart   = (int *) 0x04009000;

int main()
{
    int sleepy;

    // -------- INTERRUPT SETUP (MSB) --------
    *(Uart + 1) = 0x1;	 // enable interrupt for uart
    *(MSB + 3) = 0;      // clear edge capture
    *(MSB + 2) = 0x1;    // enable interrupt mask

    NIOS2_WRITE_IENABLE(0x3);  // enable IRQ1 for MSB
    NIOS2_WRITE_STATUS(1);     // enable global interrupts

    while (1)
    {
        // Poll KEY1 (active low)
        if ((*Key_1 & 0x1) == 0)
        {
            *Led_8 = 0x1;   // KEY1 service
        }
        else
        {
            for (sleepy = 0; sleepy < 1000000; sleepy++);  // debounce
            *Led_8 = 0x00;   // KEY1 service
        }


    }

    return 0;
}
