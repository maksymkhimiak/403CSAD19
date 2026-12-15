@echo off
setlocal

cmake -S . -B build -G "Visual Studio 17 2022" -A x64 -DCMAKE_BUILD_TYPE=Release
if errorlevel 1 exit /b 1

cmake --build build --config Release
if errorlevel 1 exit /b 1

ctest --test-dir build -C Release --output-on-failure
if errorlevel 1 exit /b 1

set "HELLO_OUTPUT="
for /f "delims=" %%A in ('build\Release\hello.exe') do set "HELLO_OUTPUT=%%A"
if errorlevel 1 exit /b 1
if not "%HELLO_OUTPUT%"=="Hello World" (
    echo Expected "Hello World", got "%HELLO_OUTPUT%"
    exit /b 1
)

echo %HELLO_OUTPUT%
