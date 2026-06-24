@echo off
setlocal EnableExtensions

:: Driver Exporter - exports all installed drivers using DISM
:: Output is written to an "ExportedDrivers" folder next to this script.

set "SCRIPT_DIR=%~dp0"
set "OUT_DIR=%SCRIPT_DIR%ExportedDrivers"

echo ========================================
echo  Driver Exporter
echo ========================================
echo.
echo Script location : %SCRIPT_DIR%
echo Output folder   : %OUT_DIR%
echo Started at      : %DATE% %TIME%
echo.

:: DISM requires an elevated (Administrator) session
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Run this script as Administrator.
    echo        Right-click ExportDrivers.bat and choose "Run as administrator".
    echo.
    pause
    exit /b 1
)

if not exist "%OUT_DIR%" (
    echo Creating output directory...
    mkdir "%OUT_DIR%"
    if errorlevel 1 (
        echo ERROR: Could not create "%OUT_DIR%".
        pause
        exit /b 1
    )
    echo Created: %OUT_DIR%
) else (
    echo Using existing output directory.
)

echo.
echo Exporting all drivers from the online image...
echo This can take several minutes depending on how many drivers are installed.
echo.
echo   dism /online /export-driver /destination:"%OUT_DIR%"
echo.

dism /online /export-driver /destination:"%OUT_DIR%"

set "EXIT_CODE=%errorlevel%"
echo.
if %EXIT_CODE% equ 0 (
    echo ========================================
    echo  Export completed successfully.
    echo  Drivers saved to:
    echo  %OUT_DIR%
    echo  Finished at: %DATE% %TIME%
    echo ========================================
) else (
    echo ========================================
    echo  Export failed. DISM exit code: %EXIT_CODE%
    echo  Finished at: %DATE% %TIME%
    echo ========================================
)

echo.
pause
exit /b %EXIT_CODE%
