@echo off
setlocal
cd /d "%~dp0"

title FTL Advanced Edition II - Builder

echo ========================================
echo   FTL Advanced Edition II - Builder
echo ========================================
echo.

if not exist "AE2\" (
    echo ERROR: AE2 folder not found!
    pause
    exit /b 1
)

if not exist "Slipstream\mods\" (
    mkdir "Slipstream\mods"
)

echo Building FTLAEII.ftl...

powershell -NoProfile -Command "Compress-Archive -Path 'AE2\*' -DestinationPath 'FTLAEII.zip' -Force -ErrorAction Stop"

if errorlevel 1 (
    echo ERROR: Build failed!
    pause
    exit /b 1
)

move /Y "FTLAEII.zip" "Slipstream\mods\FTLAEII.ftl" >nul

if errorlevel 1 (
    echo ERROR: Could not move mod file!
    pause
    exit /b 1
)

echo.
echo Build successful!
echo Output: Slipstream\mods\FTLAEII.ftl
echo.
pause