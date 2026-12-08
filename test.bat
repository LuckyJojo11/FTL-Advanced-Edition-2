@echo off
setlocal
cd /d "%~dp0"

title FTL AEII - Build and Run

echo [1/3] Building AEII...

powershell -NoProfile -Command "Compress-Archive -Path 'AE2\*' -DestinationPath 'FTLAEII.zip' -Force -ErrorAction Stop"

if errorlevel 1 goto error

move /Y "FTLAEII.zip" "Slipstream\mods\FTLAEII.ftl" >nul

if errorlevel 1 goto error

echo [2/3] Patching FTL...

cd /d "%~dp0Slipstream"

java -jar modman.jar --patch Hyperspace.ftl FTLAEII.ftl

if errorlevel 1 goto error

echo [3/3] Launching FTL...

cd /d "%~dp0Instance"

if not exist "FTLGame.exe" goto error

start "" /wait "FTLGame.exe"

set "FTL_EXIT_CODE=%errorlevel%"

if "%FTL_EXIT_CODE%"=="0" exit /b 0

echo.
echo FTL CLOSED WITH AN ERROR!
echo FTL exit code: %FTL_EXIT_CODE%
pause

exit /b %FTL_EXIT_CODE%

:error
echo.
echo BUILD, PATCH OR LAUNCH FAILED!
pause
exit /b 1