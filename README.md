# x86-64 Assembly Language Development Workspace

A Visual Studio Code workspace for learning and working through x86-64 assembly language programs.

## Project Structure

- **src/** - Assembly source files (.asm)
- **build/** - Compiled output files (.obj, .exe)
- **.vscode/** - VS Code configuration files
- **.github/** - GitHub-specific configuration

## Requirements

- **MASM / ml64** (Microsoft Macro Assembler for x64) - For 64-bit assembly compilation
- **Visual Studio Build Tools** or **Visual Studio** - For compiler and linker
- **Windows 10/11** - For Windows API and debugging

## Getting Started

1. Create a new `.asm` file in the `src/` directory
2. Write your assembly program
3. Use the build tasks in VS Code to assemble and link

## Available Tasks

- **assemble-64** - Compile x86-64 assembly files to object files (`ml64`)
- **link-64** - Link x86-64 object files to create executables
- **build-and-run-64** - Assemble, link, and execute x86-64 programs

Note: 32-bit tasks are available, but current `xchg rax,rax` exercises are x86-64 and should use the `*-64` tasks.

## Assembly Syntax

This workspace uses MASM (Microsoft Macro Assembler) syntax. Programs can use:

- 64-bit (x86-64) architecture (primary)
- Windows API calls
- Standard library functions
- Inline comments with `;`

## Example Program

See `src/hello.asm` for a simple program that displays a message box using the Windows API.

## Debugging

Use VS Code's debugging features with the appropriate debugger extension to step through assembly code.

## References

- [MASM Documentation](https://docs.microsoft.com/en-us/cpp/assembler/masm/masm-for-x64-reference)
- [x86-64 Cheat Sheet](https://cs.brown.edu/courses/cs033/docs/guides/x64_cheatsheet.pdf)
- Windows API Reference
