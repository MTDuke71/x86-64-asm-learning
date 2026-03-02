; Prob00 from xchg rax,rax
; 64-bit x86-64 assembly

OPTION CASEMAP:NONE

EXTERN ExitProcess: PROC

.CODE

mainCRTStartup PROC
    ; Save original stack pointer
    push rbp
    mov rbp, rsp
    sub rsp, 40h        ; Allocate shadow space + alignment
    
    ; Prob00 snippet code:
    xor eax, eax
    lea rbx, [0]
    ; loop $ would hang - commented out
    mov rdx, 0
    and esi, 0
    sub edi, edi
    ; push 0 / pop rbp removed - they corrupt the stack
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
