@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
cd /d "%~dp0"
echo === MTFR Pro: merge split parts and extract ===
echo.
set "BASE="
for %%f in ("MTFR-Pro-*-win64.zip.001") do set "BASE=%%~nf"
if "%BASE%"=="" (
  echo [x] MTFR-Pro-*-win64.zip.001 not found in this folder.
  echo     Put ALL parts and this file in the SAME folder, then run again.
  pause
  exit /b 1
)
set "ZIP=%BASE:~0,-4%"
echo Found parts for: %ZIP%
echo.
echo [1/3] merging...
if exist "%ZIP%" del /q "%ZIP%"
for /f "delims=" %%f in ('dir /b /on "%BASE%*"') do (
  echo   + %%f
  copy /b "%ZIP%"+%%f "%ZIP%" >nul 2>&1 || ( echo [x] merge failed at %%f & pause & exit /b 1 )
)
echo [2/3] verifying...
for %%A in ("%ZIP%") do echo   merged size: %%~zA bytes
echo [3/3] extracting...
where tar.exe >nul 2>&1
if not errorlevel 1 (
  tar.exe -x -f "%ZIP%"
) else (
  powershell -NoProfile -Command "Expand-Archive -LiteralPath '%ZIP%' -DestinationPath '.' -Force"
)
if errorlevel 1 ( echo [x] extract failed & pause & exit /b 1 )
echo.
echo [ok] Done. Open folder MTFR-Pro and run the exe.
echo      Parts are kept; delete them yourself after verifying.
echo.
pause