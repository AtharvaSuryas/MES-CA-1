ORG 0000H
LJMP MAIN

ORG 0030H
MAIN:
    MOV 50H, #80H
    MOV 51H, #50H
    
    LCALL COMPARE
    
    SJMP $

COMPARE:
    MOV A, 50H
    MOV R1, A
    MOV R2, 51H
    
COMPARE_LOOP:
    MOV A, R1
    JZ R1_IS_ZERO
    
    MOV A, R2
    JZ R2_IS_ZERO
    
    DEC R1
    DEC R2
    SJMP COMPARE_LOOP

R1_IS_ZERO:
    MOV A, R2
    JZ BOTH_EQUAL
    
    MOV R0, #0FFH
    RET

R2_IS_ZERO:
    MOV R0, #01H
    RET

BOTH_EQUAL:
    MOV R0, #00H
    RET

END
