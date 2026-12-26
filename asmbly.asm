; Reconstructed from asmbly.hex. Numeric operands are 8051 direct or bit addresses.
; P1.0 = PWM, P1.1/P1.2 = direction inputs, P3.0/P3.1 = driver inputs.
; P2.0 = stop, P2.1 = shorter pulse, P2.5 = longer pulse (active low).
        ORG 0000H
        MOV    090H, #006H
        MOV    0A0H, #0FFH
        MOV    0B0H, #000H
        MOV    089H, #001H

poll:
        JB     091H, check_second
        JNB    092H, neutral
        SETB   0B0H
        CLR    0B1H
        SJMP   speed

check_second:
        JB     092H, neutral
        CLR    0B0H
        SETB   0B1H
        SJMP   speed

neutral:
        CLR    0B0H
        CLR    0B1H

speed:
        JB     0A0H, check_short
        CLR    090H
        SJMP   poll

check_short:
        JB     0A1H, check_long
        SETB   090H
        MOV    08CH, #0FFH
        MOV    08AH, #0DAH
        ACALL  pulse
        SJMP   poll

check_long:
        JB     0A5H, poll
        SETB   090H
        MOV    08CH, #0FEH
        MOV    08AH, #0B3H
        ACALL  pulse
        SJMP   poll

pulse:
        SETB   08CH

wait_high:
        JNB    08DH, wait_high
        CLR    08CH
        CLR    08DH
        CLR    090H
        MOV    08CH, #0FFH
        MOV    08AH, #047H
        SETB   08CH

wait_low:
        JNB    08DH, wait_low
        CLR    08CH
        CLR    08DH
        RET
        END
