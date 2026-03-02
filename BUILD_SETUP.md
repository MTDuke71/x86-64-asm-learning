# Build Setup and Configuration (x86-64)

## Prerequisites

To build and run x86-64 assembly programs in this workspace, you need:

1. **Microsoft Visual C++ Build Tools** or **Visual Studio**
   - Download from: https://visualstudio.microsoft.com/downloads/
   - Install with "Desktop development with C++" workload
   - This includes MASM (ml.exe and ml64.exe), link.exe, and other tools

2. **Windows SDK** (usually installed with Visual Studio)

## Environment Setup

After installing Visual Studio or Build Tools:

### Option 1: Use Developer Command Prompt
- Open "Developer Command Prompt for Visual Studio"
- Navigate to your project directory
- Run tasks from there

### Option 2: Add to PATH
1. Find your MASM installation:
   - Typically: `C:\Program Files (x86)\Microsoft Visual Studio\2022\Community\VC\Tools\MASM\bin\`
   - Or: `C:\Program Files (x86)\Microsoft Visual Studio\2019\Community\VC\Tools\MASM\bin\`

2. Add to Windows PATH environment variable

3. Verify installation:
   ```
   ml64.exe /?
   ```

## Build Configuration

The workspace includes VS Code tasks for:

- **assemble-64** - Compiles `.asm` files to `.obj` with `ml64`
- **link-64** - Links x64 object files to create `.exe`
- **build-and-run-64** - Full x64 build and execution
- **hello-build-and-run-64** - Dedicated build/run for `src/hello.asm` (links `user32.lib` + `kernel32.lib`)

## Running Tasks

1. Open any .asm file in the src/ directory
2. Press `Ctrl+Shift+B` (or use Task menu > Run Build Task)
3. Select the task you want to run:
   - "assemble-64" - Just compile (recommended to start)
   - "link-64" - Link the object file
   - "build-and-run-64" - Full build and execution

For `hello.asm` specifically, use `hello-build-and-run-64`.

## Troubleshooting

**"ml64.exe not found"**
- Ensure Visual Studio Build Tools is installed
- Verify MASM path is in your system PATH
- Restart terminal/VS Code after changes to PATH

**Link errors**
- Check that object file exists in build/ directory after assembly
- Verify dependency on "link" task in tasks.json

**Windows API link errors (e.g., MessageBoxA unresolved)**
- Ensure Windows SDK is installed
- Ensure correct libraries are included (e.g., `user32.lib`, `kernel32.lib`)
- Ensure entry point matches your subsystem (for raw assembly startup, use `/ENTRY:mainCRTStartup`)

## Architecture Notes

- **Primary workflow**: 64-bit (x86-64) with `ml64.exe`
- **Legacy option**: 32-bit tasks exist, but current `xchg rax,rax` exercises use x86-64

Current samples use Win64 calling convention (register args + shadow space).
