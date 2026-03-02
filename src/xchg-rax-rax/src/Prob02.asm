; Prob02 from xchg rax,rax
; Assumption: sequence is "neg rax / sbb rax,rax / neg rax"
; This maps input RAX to boolean: RAX = (RAX != 0) ? 1 : 0

OPTION CASEMAP:NONE
EXTERN ExitProcess: PROC

.CODE
mainCRTStartup PROC
    sub rsp, 28h

    ; test input
    mov rax, 5

    ; Prob02 snippet
    neg rax
    sbb rax, rax
    neg rax

    ; return result as process exit code (0 or 1)
    mov ecx, eax
    call ExitProcess
mainCRTStartup ENDP
END
