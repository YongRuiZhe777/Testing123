.text
.global		main
main:
movia r3,0x5000 // GPIO base address
movia r5,0x5010 // LED base address
movia r4,0xFF // 8 LEDs on
movia r6,0x01
stwio r4,0(r5)
loop:
stwio r6,0(r3) // Makes GPIO bit go high
addi r8,r9,0x10
stwio r0,0(r3) // Makes GPIO bit go low - r0 register is always zero
br loop
