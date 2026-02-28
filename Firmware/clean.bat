@echo off
REM Clean build artifacts

echo.
echo Cleaning build artifacts...
echo.

if exist "obj" (
    rmdir /s /q "obj"
    echo Removed obj directory
)

if exist "bin" (
    rmdir /s /q "bin"
    echo Removed bin directory
)

echo.
echo Clean complete.
echo.
