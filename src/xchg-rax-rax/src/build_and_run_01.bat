@echo off
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsall.bat" x64

cd /d "%~dp0"

echo Building Prob01 Fibonacci demonstration...
echo.

echo [1/3] Assembling Prob01_func.asm...
ml64 /c /Fo..\..\..\build\Prob01_func.obj Prob01_func.asm
if %errorlevel% neq 0 (
    echo Assembly failed!
    pause
    exit /b 1
)

echo [2/3] Compiling Prob01_test.cpp...
cl /c /EHsc /Fo..\..\..\build\Prob01_test.obj Prob01_test.cpp
if %errorlevel% neq 0 (
    echo Compilation failed!
    pause
    exit /b 1
)

echo [3/3] Linking...
link /OUT:..\..\..\build\Prob01_test.exe ..\..\..\build\Prob01_test.obj ..\..\..\build\Prob01_func.obj
if %errorlevel% neq 0 (
    echo Linking failed!
    pause
    exit /b 1
)

echo.
echo Build successful! Running program...
echo.
..\..\..\build\Prob01_test.exe
