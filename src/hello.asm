OPTION CASEMAP:NONE

EXTERN MessageBoxA: PROC
EXTERN ExitProcess: PROC

.DATA
    msg db "Hello, Assembly!", 0
    caption db "x86-64 Assembly", 0

.CODE
mainCRTStartup PROC
    sub rsp, 28h

    ; MessageBoxA(NULL, msg, caption, MB_OK)
    xor rcx, rcx
    lea rdx, msg
    lea r8, caption
    xor r9d, r9d
    call MessageBoxA

    ; ExitProcess(0)
    xor ecx, ecx
    call ExitProcess
mainCRTStartup ENDP

END
