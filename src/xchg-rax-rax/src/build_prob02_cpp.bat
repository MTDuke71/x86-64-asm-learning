@echo off
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsall.bat" x64

cd /d "%~dp0"

echo Building Prob02 C++ wrapper demo...
echo.

echo [1/3] Assembling Prob02_func.asm...
ml64 /c /Fo..\..\..\build\Prob02_func.obj Prob02_func.asm
if %errorlevel% neq 0 exit /b 1

echo [2/3] Compiling Prob02_test.cpp...
cl /c /EHsc /Fo..\..\..\build\Prob02_test.obj Prob02_test.cpp
if %errorlevel% neq 0 exit /b 1

echo [3/3] Linking...
link /OUT:..\..\..\build\Prob02_test.exe ..\..\..\build\Prob02_test.obj ..\..\..\build\Prob02_func.obj
if %errorlevel% neq 0 exit /b 1

echo.
echo Run output:
..\..\..\build\Prob02_test.exe
