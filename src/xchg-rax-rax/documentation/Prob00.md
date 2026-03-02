# Problem 0: Zeroing Registers

## Overview
This snippet from "xchg rax,rax" demonstrates different methods to zero out (set to 0) various registers in x86-64 assembly.

## Instructions Breakdown

### `xor eax, eax`
**Result**: `eax = 0` (also zeros upper 32 bits of `rax`)

The XOR operation with the same operand always results in 0. This is the most common and efficient way to zero a register:
- Only 2 bytes of machine code
- No memory access required
- Breaks dependency chains on modern CPUs

### `lea rbx, [0]`
**Result**: `rbx = 0`

LEA (Load Effective Address) calculates the address `[0]` and loads it into `rbx`. While unconventional for zeroing, this demonstrates LEA's flexibility as an arithmetic instruction.
- 7 bytes of machine code
- Doesn't affect flags
- Less efficient than XOR

### `mov rdx, 0`
**Result**: `rdx = 0`

Direct move of immediate value 0 into `rdx`.
- 7 bytes of machine code (mov r64, imm32 with sign extension)
- Straightforward but not the most efficient
- Doesn't affect flags

### `and esi, 0`
**Result**: `esi = 0` (also zeros upper 32 bits of `rsi`)

AND operation with 0 always results in 0.
- 3 bytes of machine code
- Sets flags (ZF=1, SF=0, PF=1, CF=0, OF=0)
- Less common than XOR for zeroing

### `sub edi, edi`
**Result**: `edi = 0` (also zeros upper 32 bits of `rdi`)

Subtracting a register from itself results in 0.
- 2 bytes of machine code
- Sets flags (ZF=1, all others cleared)
- Similar efficiency to XOR

## Instructions You Asked About

### `loop $`
**Result**: Infinite loop (if `rcx` is not already 0)

`$` means "the current instruction address." So `loop $` decrements `rcx` and jumps back to itself while `rcx != 0`.
- If `rcx` starts nonzero, execution can appear to hang for a very long time (or forever in practice)
- Useful for tiny delay/spin demonstrations, but not for normal program flow

### `push 0`
**Result**: Pushes the immediate value `0` onto the stack

In x64 mode, this decreases `rsp` by 8 and stores a zero value at `[rsp]`.
- Temporarily allocates one stack slot
- Changes stack alignment

### `pop rbp`
**Result**: Pops top-of-stack into `rbp`

This loads whatever value is currently on the stack into `rbp` and increases `rsp` by 8.
- If paired with `push 0`, then `rbp` becomes `0`
- Overwriting `rbp` like this can break stack-frame assumptions and make debugging/unwinding unreliable

### Why this caused runtime problems
In the original snippet, `push 0` / `pop rbp` modified frame-related state, and the function then called Win64 API code without a proper ABI-safe setup. In Win64, call sites must preserve required conventions (including stack discipline and shadow space). Violating that can lead to crashes like the access violation you saw.

## Safe Equivalent Snippet (Win64 ABI)

```asm
OPTION CASEMAP:NONE
EXTERN ExitProcess: PROC

.CODE
mainCRTStartup PROC
	sub rsp, 28h            ; 32-byte shadow space + 8-byte alignment fix

	; demo instructions
	xor eax, eax
	lea rbx, [0]
	mov rdx, 0
	and esi, 0
	sub edi, edi

	; clean process exit
	xor ecx, ecx            ; exit code = 0
	call ExitProcess
mainCRTStartup ENDP
END
```

Notes:
- `sub rsp, 28h` prepares the stack correctly for a Win64 call.
- No `push 0` / `pop rbp`, so frame state is not corrupted.
- No `loop $`, so the program exits normally.

## Key Insight
This problem illustrates that in assembly, there are multiple ways to accomplish the same goal. The choice often depends on:
- **Code size**: Some instructions are shorter
- **Performance**: Different instructions have different latencies and throughput
- **Side effects**: Some instructions affect CPU flags, others don't
- **Dependency chains**: XOR breaks dependencies better than MOV on modern CPUs

## Common Practice
For zeroing registers, `xor reg, reg` is generally preferred because:
1. Smallest encoding for most registers
2. Recognized by modern CPUs as a zero idiom
3. Breaks register dependencies
4. Very low latency

The other methods shown here are educational but rarely preferred in practice for simply zeroing a register.
