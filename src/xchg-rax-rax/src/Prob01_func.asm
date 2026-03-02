; Prob01 from xchg rax,rax - Fibonacci using XADD
; 64-bit x86-64 assembly

OPTION CASEMAP:NONE

.CODE

; uint64_t fibonacci(uint64_t n)
; Input: RCX = n (number of iterations)
; Output: RAX = nth Fibonacci number
PUBLIC fibonacci
fibonacci PROC
    ; Initialize Fibonacci sequence: F(0)=0, F(1)=1
    xor rax, rax        ; rax = 0 (F(0))
    mov rdx, 1          ; rdx = 1 (F(1))
    
    ; If n is 0, return 0
    test rcx, rcx
    jz done
    
loop_label:
    xadd rax, rdx       ; Exchange and Add: temp=rax, rax+=rdx, rdx=temp
    loop loop_label     ; Decrement rcx and loop if rcx != 0
    
done:
    ret
fibonacci ENDP

END
