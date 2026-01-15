@echo off
TITLE Shai-Hulud 2.0 Scanner — Full System Scan (All Users)

:: Ensure Node.js is available
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo [X] Error: Node.js is not installed or not in your PATH.
    echo     Please install Node.js to run this scanner.
    pause
    exit /b
)

echo [*] Launching Full System Scan (including other user profiles)...
node "%~dp0scan.js" --full-scan --scan-all-users %*

echo.
echo ========================================================
echo  Scan Complete. Check shai-hulud-report.csv for details.
echo ========================================================
echo.
pause
