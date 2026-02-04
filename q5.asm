; Memory Compaction Program (Range 40H - 5FH)
; Removes FFH, shifts data left, pads with 00H.

ORG 0000H

; --- SETUP: Initialize Pointers ---
MOV R0, #40H        ; Write Pointer (Head of the "clean" list)
MOV R1, #40H        ; Read Pointer (Scanner)

; --- PHASE 1: SCAN AND SHIFT ---
SCAN_LOOP:
    ; Check if Read Pointer has finished the range (reached 60H)
    CJNE R1, #60H, CHECK_VAL ; If R1 != 60H, continue checking
    SJMP START_FILL          ; If R1 == 60H, scanning is done

CHECK_VAL:
    MOV A, @R1      ; Read byte from current scan position
    
    ; Check if byte is invalid (FFH)
    CJNE A, #0FFH, KEEP_BYTE ; If A != FFH, it's valid, jump to keep it
    
    ; If we are here, the byte was FFH. Skip it!
    INC R1          ; Move Read Pointer forward only
    SJMP SCAN_LOOP  ; Continue scanning

KEEP_BYTE:
    ; Found valid data. Move it to the Write Pointer location.
    MOV @R0, A      ; Copy valid byte to "clean" slot
    INC R0          ; Advance Write Pointer
    INC R1          ; Advance Read Pointer
    SJMP SCAN_LOOP  ; Continue scanning

; --- PHASE 2: ZERO FILLING ---
START_FILL:
    ; R0 now points to the first "stale" byte after valid data.
    ; We must fill from R0 up to 5FH with 00H.

FILL_LOOP:
    CJNE R0, #60H, WRITE_ZERO ; If R0 != 60H, write a zero
    SJMP STOP                 ; If R0 == 60H, we are finished

WRITE_ZERO:
    MOV @R0, #00H   ; Clear memory location
    INC R0          ; Move to next
    SJMP FILL_LOOP  ; Repeat

STOP:
    SJMP STOP       ; Program End
    END