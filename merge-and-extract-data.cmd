@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
cd /d "%~dp0"
echo === MTFR Pro: sample market data (XAUUSD + EURUSD, M1) ===
echo.
set "BASE="
for %%f in ("MTFR-data-*-.zip.001") do set "BASE=%%~nf"
if "%BASE%"=="" for %%f in ("MTFR-data-*.zip.001") do set "BASE=%%~nf"
if "%BASE%"=="" (
  echo [x] MTFR-data-*.zip.001 not found in this folder.
  pause
  exit /b 1
)
set "ZIP=%BASE:~0,-4%"
echo Found parts for: %ZIP%
if exist "%ZIP%" del /q "%ZIP%"
echo [1/2] merging...
for /f "delims=" %%f in ('dir /b /on "%BASE%*"') do (
  echo   + %%f
  copy /b "%ZIP%"+%%f "%ZIP%" >nul 2>&1 || ( echo [x] merge failed & pause & exit /b 1 )
)
echo [2/2] extracting...
tar.exe -x -f "%ZIP%"
if errorlevel 1 ( echo [x] extract failed & pause & exit /b 1 )
echo.
echo [ok] Done. Put the .hst files into:  MTFR-Pro\resources\app\data\
echo      then restart the app and pick them from the built-in data dropdown.
echo.
pause