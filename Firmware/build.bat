@echo off
REM Build script for MeeBlip Triode firmware
REM Targets: ATMega644
REM Build tools: GreatCowBASIC/AVRASM2, https://github.com/GreatCowBASIC/AVRASM2

setlocal enabledelayedexpansion

set PROJECT=triode
set MCU=atmega644

set BIN_DIR=bin
set OBJ_DIR=obj

set TOOLS=..\..\AVRASM2\avrassembler

if not exist "%BIN_DIR%" mkdir "%BIN_DIR%"
if not exist "%OBJ_DIR%" mkdir "%OBJ_DIR%"

echo.
echo ========================================
echo Building MeeBlip Triode Firmware
echo ========================================
echo.

REM Assemble the ASM file
echo Assembling src\%PROJECT%.asm...
%TOOLS%\avrasm2.exe -I %TOOLS%\include -i m644def.inc -fI -o "%BIN_DIR%\%PROJECT%.hex" "src\%PROJECT%.asm"
if errorlevel 1 (
    echo ERROR: Assembly failed!
    exit /b 1
)

echo.
echo ========================================
echo Build successful!
echo Hex file: %BIN_DIR%\%PROJECT%.hex
echo ========================================
echo.
