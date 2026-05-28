@echo off
echo 🚀 MTBS Quick Start
echo ===================
echo.
echo This script will help you get started with MTBS
echo.

REM Check if g++ is available
where g++ >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ g++ compiler not found!
    echo.
    echo Please install MinGW-w64 first:
    echo 1. Download from: https://www.mingw-w64.org/downloads/
    echo 2. Add to your PATH
    echo 3. Restart this script
    echo.
    pause
    exit /b 1
)

echo ✅ Compiler found!
echo.
echo Building project...
call build.bat

if %errorlevel% equ 0 (
    echo.
    echo 🎉 Build successful! 
    echo.
    echo What would you like to do next?
    echo 1. Run the banking system
    echo 2. Open the web frontend
    echo 3. Exit
    echo.
    set /p choice="Enter your choice (1-3): "
    
    if "%choice%"=="1" (
        echo 🏦 Starting banking system...
        bin\bank_system.exe
    ) else if "%choice%"=="2" (
        echo 🌐 Opening frontend...
        start frontend\index.html
    ) else (
        echo 👋 Goodbye!
    )
) else (
    echo ❌ Build failed! Check the error messages above.
)

pause

