# Problem 1: Fibonacci with XADD

## Overview
This snippet demonstrates an elegant Fibonacci loop using `xadd` and `loop`.

## Core Idea
The loop keeps two consecutive Fibonacci values in registers:
- `rax` holds the current value
- `rdx` holds the previous value

With `xadd rax, rdx`, one instruction both:
1. Adds `rdx` into `rax` (next Fibonacci value)
2. Moves old `rax` into `rdx` (previous value for next round)

## Instructions Breakdown

### `xadd rax, rdx`
**Result**:
- `rax = old_rax + old_rdx`
- `rdx = old_rax`

This is perfect for Fibonacci state updates because it does add+swap in one instruction.

### `loop loop_label`
**Result**:
- Decrements `rcx`
- Jumps to `loop_label` while `rcx != 0`

`rcx` is the iteration count. More iterations produce later Fibonacci numbers.

## Example
Start with:
- `rax = 0`
- `rdx = 1`
- `rcx = 5`

After 5 iterations, `rax = 5`.

## Safe Equivalent Snippet (Win64 ABI)

This is a runnable version of the same idea that follows Windows x64 calling-convention rules (stack alignment, shadow space, and safe API calling).

```asm
OPTION CASEMAP:NONE
EXTERN ExitProcess: PROC

.CODE
mainCRTStartup PROC
    sub rsp, 28h            ; 32-byte shadow space + 8-byte alignment fix

    xor rax, rax            ; F(0)
    mov rdx, 1              ; F(1)
    mov rcx, 10             ; iterations

loop_label:
    xadd rax, rdx
    loop loop_label

    xor ecx, ecx            ; exit code = 0
    call ExitProcess
mainCRTStartup ENDP
END
```

Notes:
- `sub rsp, 28h` sets up a valid Win64 call frame for API calls.
- `loop` uses `rcx` as the counter.
- Avoid `loop $` here, since it can intentionally spin/hang depending on `rcx`.

## Key Insight
This problem shows how instruction selection can make algorithms very compact. `xadd` naturally matches Fibonacci state transitions and reduces instruction count compared with separate `add` + `mov` operations.
