; Prob01 from xchg rax,rax
; 64-bit x86-64 assembly

OPTION CASEMAP:NONE

EXTERN ExitProcess: PROC

.CODE

mainCRTStartup PROC
    ; Save original stack pointer
    push rbp
    mov rbp, rsp
    sub rsp, 40h        ; Allocate shadow space + alignment
    
    ; Prob01 snippet code:
loop_label:
        xadd rax,rdx
        loop loop_label
    ; end of snippet
    
    ; Exit program
    xor ecx, ecx        ; exit code 0
    call ExitProcess
    
    ; Cleanup (won't reach here, but for completeness)
    add rsp, 40h
    pop rbp
    ret
mainCRTStartup ENDP

END
