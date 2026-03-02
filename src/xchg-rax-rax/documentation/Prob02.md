# Problem 2: Boolean Normalize with NEG/SBB/NEG

## Overview
This snippet converts any integer in RAX into a strict boolean value:
- 0 stays 0
- any nonzero value becomes 1

Sequence:
- `neg rax`
- `sbb rax, rax`
- `neg rax`

## Instructions Breakdown

### `neg rax`
Computes `rax = 0 - rax` and updates flags.

Important flag behavior:
- CF is cleared only when input was 0
- CF is set when input was nonzero

That carry flag is the key signal used by the next instruction.

### `sbb rax, rax`
Subtract with borrow: `rax = rax - rax - CF`.

So result becomes:
- `0` when CF = 0
- `-1` when CF = 1

After this instruction, RAX is either `0` or `-1` (all bits set).

### `neg rax`
Final normalize step:
- `neg 0` -> `0`
- `neg -1` -> `1`

So final output is exactly `0` or `1`.

## Truth Table
- input `0` -> output `0`
- input `5` -> output `1`
- input `-7` -> output `1`

## C/C++ Equivalent

```cpp
std::uint64_t prob02_bool(std::int64_t x) {
    return (x != 0) ? 1u : 0u;
}
```

Equivalent shorthand:

```cpp
auto y = !!x;
```

## Safe Equivalent Snippet (Win64 ABI)

This is a runnable version of the same idea that follows Windows x64 calling-convention rules (stack alignment, shadow space, and safe API calling).

```asm
OPTION CASEMAP:NONE
EXTERN ExitProcess: PROC

.CODE
mainCRTStartup PROC
    sub rsp, 28h            ; 32-byte shadow space + alignment fix

    mov rax, 5              ; test input
    neg rax
    sbb rax, rax
    neg rax

    mov ecx, eax            ; return 0 or 1 as process exit code
    call ExitProcess
mainCRTStartup ENDP
END
```

## Key Insight
This is the assembly equivalent of C/C++ double-negation style normalization (`!!x`): collapse any nonzero value to 1 while keeping zero as 0, using only arithmetic and flags.

## Practical Workflow
- Use the C++ wrapper when you want quick input/output validation over many test values.
- Use the debugger when you want to watch flags (`CF`) and confirm exactly how `neg` drives `sbb`.
