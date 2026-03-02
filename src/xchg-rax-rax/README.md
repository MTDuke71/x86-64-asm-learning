# xchg rax,rax - Working Through the Book

This folder contains snippets and exercises from the book "xchg rax,rax" by xorpd.

## About the Book

"xchg rax,rax" is a collection of 0x40 (64) assembly language snippets presented as riddles/puzzles. Each snippet is a short, elegant piece of x86-64 assembly code that demonstrates interesting patterns, tricks, or behaviors.

## How to Use This Workspace

1. **Create a new file** for each snippet (e.g., `snippet_00.asm`, `snippet_01.asm`)
2. **Type or study the snippet** from the book
3. **Analyze what it does** - the goal is to understand each snippet
4. **Build and test** using the 64-bit tasks

## Building 64-bit Assembly

Since the book uses x86-64 (64-bit) assembly:

1. Open your `.asm` file
2. Press **Ctrl+Shift+P** → **Tasks: Run Task**
3. Select **"build-and-run-64"** for 64-bit assembly

Or use the individual tasks:
- **assemble-64** - Compile with ml64.exe
- **link-64** - Link for 64-bit executable
- **build-and-run-64** - Full build and execute

## 64-bit Register Overview

- **RAX, RBX, RCX, RDX** - 64-bit general purpose registers
- **RSI, RDI** - 64-bit source/destination index
- **RBP, RSP** - 64-bit base/stack pointer
- **R8-R15** - Additional 64-bit registers

Lower 32-bit portions: EAX, EBX, ECX, EDX, etc.
Lower 16-bit portions: AX, BX, CX, DX, etc.
Lower 8-bit portions: AL, BL, CL, DL, etc.

## Tips for Understanding Snippets

1. **Run the code** - See what registers contain after execution
2. **Step through with debugger** - Watch each instruction
3. **Draw diagrams** - Visualize bit manipulations
4. **Try variations** - Modify values to test understanding
5. **Add comments** - Document what you learn

## Documentation

- [Documentation Index](documentation/README.md)
- [Problem 00 Notes](documentation/Prob00.md)
- [Problem 01 Notes](documentation/Prob01.md)
- [Problem 02 Notes](documentation/Prob02.md)

## Resources

- Intel x86-64 Manual
- AMD64 Architecture Programmer's Manual
- Online disassemblers and visualization tools
