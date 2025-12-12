org 0x7C00
bits 16

main:
	hlt

.halt:
	jmp .halt

TIMES 510 - ($ - $$) DB 0 s
DW 0xAA55 
