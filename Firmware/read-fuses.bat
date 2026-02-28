@echo off
REM Read MCU fuse settings

set MCU=atmega644
set PROGRAMMER=usbtiny
set PORT=
set BAUD=115200

set TOOLS=D:\Tools\avrdude

echo.
echo ========================================
echo Reading fuse settings for %MCU%
echo ========================================
echo.

if "%PROGRAMMER%"=="usbtiny" (
   %TOOLS%\avrdude -c %PROGRAMMER% -p %MCU% -n -v -U hfuse:r:-:h -U lfuse:r:-:h -U efuse:r:-:h
) else (
   %TOOLS%\avrdude -c %PROGRAMMER% -p %MCU% -P %PORT% -b %BAUD% -n -v -U hfuse:r:-:h -U lfuse:r:-:h -U efuse:r:-:h
)

if errorlevel 1 (
    echo.
    echo ERROR: Failed to read fuses!
    exit /b 1
)

echo.
echo Fuses read successfully.
echo.
