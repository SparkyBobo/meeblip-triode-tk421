@echo off
REM Help file for MeeBlip Triode build scripts

echo.
echo ========================================
echo MeeBlip Triode Firmware Build System
echo ========================================
echo.
echo Available batch files:
echo.
echo   build.bat            - Build the firmware (assemble and link)
echo   rebuild.bat          - Clean and rebuild from scratch
echo   clean.bat            - Remove all build artifacts
echo   flash-verify.bat     - Flash firmware with verification
echo   read-fuses.bat       - Read MCU fuse settings
echo   set-fuses.bat        - Set fuses for 20MHz external crystal
echo   help.bat             - Display this help text
echo.
echo Configuration:
echo   MCU:         ATMega644
echo   F_CPU:       16000000 Hz (16 MHz)
echo   Programmer:  usbtiny (edit batch files to change)
echo.
echo Quick Start:
echo   1. Run: build.bat
echo   2. Run: set-fuses.bat
echo   3. Run: flash-verify.bat
echo.
echo Note: Edit the batch files to configure:
echo   - PROGRAMMER (avrisp2, usbtiny, dragon, etc.)
echo   - PORT (COM port or USB device)
echo   - BAUD (serial baud rate)
echo   - TOOLS (AVRASM2 and AVRDUDE locations)
echo.
