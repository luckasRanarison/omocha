format binary as "gba"

include "../libs/consts.asm"

header:
        include "../libs/header.asm"

main:
        MOV     r0, MEM_IO
        MOV     r1, 1 shl 10              ; BG 2 flag
        ORR     r1, #3                    ; mode 3 flag
        STRH    r1, [r0, REG_DISPCNT]

init_draw:
        MOV     r0, MEM_VRAM
        MOV     r1, 0x8000
        SUB     r1, #1                    ; 0x7FFF white
        MOV     r2, #0                    ; x
        MOV     r3, #0                    ; y
        MOV     r4, LCD_WIDTH
        MOV     r5, LCD_HEIGHT

draw_pixel:
        ; offset = (y * 240 + x) * 2
        MOV     r6, r3
        MUL     r6, r4
        ADD     r6, r2
        LSL     r6, #1

        STRH    r1, [r0, r6]
        ADD     r2, #1
        CMP     r2, r4
        BNE     draw_pixel

        MOV     r2, #0
        ADD     r3, #1
        CMP     r3, r5
        BNE     draw_pixel

loop:
        B       loop
