@echo off
REM Rebuild script - clean and build

echo.
echo ========================================
echo Rebuilding MeeBlip Triode Firmware
echo ========================================
echo.

call clean.bat
call build.bat

if errorlevel 1 (
    echo Rebuild failed!
    exit /b 1
)

echo Rebuild successful!
