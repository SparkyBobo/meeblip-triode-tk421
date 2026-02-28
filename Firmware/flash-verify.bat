@echo off
REM Flash firmware with verification

setlocal enabledelayedexpansion

set PROJECT=triode
set MCU=atmega644
set BIN_DIR=bin
set PROGRAMMER=usbtiny
set PORT=
set BAUD=115200

if not exist "%BIN_DIR%\%PROJECT%.hex" (
    echo ERROR: %BIN_DIR%\%PROJECT%.hex not found!
    echo Please run build.bat first.
    exit /b 1
)

set TOOLS=D:\Tools\avrdude

echo.
echo ========================================
echo Flashing and Verifying %PROJECT%.hex
echo ========================================
echo.

if "%PROGRAMMER%"=="usbtiny" (
    %TOOLS%\avrdude -c %PROGRAMMER% -p %MCU% -U flash:w:"%BIN_DIR%\%PROJECT%.hex":i
    if errorlevel 1 (
        echo.
        echo ERROR: Flash operation failed!
        exit /b 1
    )
) else (
    %TOOLS%\avrdude -c %PROGRAMMER% -p %MCU% -P %PORT% -b %BAUD% -U flash:w:"%BIN_DIR%\%PROJECT%.hex":i
    if errorlevel 1 (
        echo.
        echo ERROR: Flash operation failed!
        exit /b 1
    )
)

echo.
echo ========================================
echo Flash and verify successful!
echo ========================================
echo.
