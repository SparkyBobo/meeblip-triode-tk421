@echo off
REM Set fuses for 20MHz external crystal on ATMega644
REM Low Fuse:  0xFF (Enable external crystal oscillator, no divide by 8)
REM High Fuse: 0xD9 (Enable SPI programming, preserve EEPROM on chip erase)
REM Ext Fuse:  0xFF

setlocal enabledelayedexpansion

set MCU=atmega644
set PROGRAMMER=usbtiny
set PORT=
set BAUD=115200

set TOOLS=D:\Tools\avrdude

echo.
echo ========================================
echo Setting fuses for 16MHz external crystal
echo ========================================
echo MCU: %MCU%
echo Low Fuse:  0xFF // 16MHz external crystal, no divide by 8
echo High Fuse: 0xD9 // SPI programming, preserve EEPROM
echo Ext Fuse:  0xFD // Brown-out enabled at 2.7V
echo.
echo WARNING: Incorrect fuse settings may render the MCU unable to reprogram!
echo Press Ctrl+C to cancel, or press any key to continue...
pause

if "%PROGRAMMER%"=="usbtiny" (
    %TOOLS%\avrdude -c %PROGRAMMER% -p %MCU% -U lfuse:w:0xff:m -U hfuse:w:0xd9:m -U efuse:w:0xfd:m
) else (
    %TOOLS%\avrdude -c %PROGRAMMER% -p %MCU% -P %PORT% -b %BAUD% -U lfuse:w:0xff:m -U hfuse:w:0xd9:m -U efuse:w:0xfd:m
)

if errorlevel 1 (
    echo.
    echo ERROR: Failed to set fuses!
    exit /b 1
)

echo.
echo ========================================
echo Fuses set successfully!
echo ========================================
echo.
