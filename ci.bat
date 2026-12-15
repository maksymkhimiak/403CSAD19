@echo off
setlocal

cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
if errorlevel 1 exit /b 1

cmake --build build --config Release
if errorlevel 1 exit /b 1

ctest --test-dir build -C Release --output-on-failure
if errorlevel 1 exit /b 1

build\Release\hello.exe > build\hello-output.txt
if errorlevel 1 exit /b 1
set "HELLO_OUTPUT="
set /p "HELLO_OUTPUT="<build\hello-output.txt
if not "%HELLO_OUTPUT%"=="Hello World" (
    echo Expected "Hello World", got "%HELLO_OUTPUT%"
    exit /b 1
)

echo %HELLO_OUTPUT%
