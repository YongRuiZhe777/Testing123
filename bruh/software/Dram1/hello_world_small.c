/*
 * "Small Hello World" example.
*/

#include "sys/alt_stdio.h"

volatile int * GPIO = (int*) 0x04009030; // Check port address
volatile int * OutPort_LEDR = (int*) 0x04009040; // LEDR[7..0]
volatile int * InPort_KEY1 = (int*) 0x04009010; // Key[1]
volatile int * OutPort_LEDG = (int*) 0x04009000; // LEDR[8] - flag LED
volatile int * InPort_Counter = (int*) 0x04009020; // MSB

int main()
{
	int LEDCounter = 1;
		int prev;
		prev = *(InPort_Counter);
	alt_putstr("Hello from Nios II!\n");

  while (1)
  {
	  if(((!prev) && *(InPort_Counter) && 0x01) == 0x01)
	  {
		  *(GPIO) = 0x01;
		  *(OutPort_LEDR) = LEDCounter++;
		  *(GPIO) = 0x00;
	  }
	  prev = *(InPort_Counter);

	  if((*InPort_KEY1 && 0x01) == 0x00)
	  {
		  *(OutPort_LEDG) = 0x01;
	  }
	  else
	  {
		  *(OutPort_LEDG) = 0x00;
	  }
  }
  return 0;
}
