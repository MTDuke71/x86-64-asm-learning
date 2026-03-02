; Prob02 function wrapper: normalize nonzero to 1, zero to 0
; uint64_t prob02_bool(int64_t x)

OPTION CASEMAP:NONE

.CODE
PUBLIC prob02_bool
prob02_bool PROC
    mov rax, rcx
    neg rax
    sbb rax, rax
    neg rax
    ret
prob02_bool ENDP
END
