@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
echo === MTFR Pro : merge split parts and extract ===
echo.
set "FIRST="
for %%f in ("MTFR-Pro-*.zip.001") do set "FIRST=%%f"
if "%FIRST%"=="" goto :nofile
echo Parts found, starting with: %FIRST%
echo.
echo [1/3] merging parts ...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$d=Get-Location; $p=Get-ChildItem -LiteralPath $d -Filter 'MTFR-Pro-*.zip.*' | Where-Object { $_.Name -match '\.zip\.[0-9]{3}$' } | Sort-Object Name; if(-not $p){Write-Host 'no parts found'; exit 2}; $o=Join-Path $d 'merged.zip'; if(Test-Path $o){Remove-Item $o -Force}; $fs=[IO.File]::Open($o,'Create','Write'); foreach($x in $p){$b=[IO.File]::ReadAllBytes($x.FullName); $fs.Write($b,0,$b.Length)}; $fs.Close(); Write-Host ('merged ' + $p.Count + ' parts -> ' + [math]::Round((Get-Item $o).Length/1MB,1) + ' MB')"
if errorlevel 1 goto :fail
echo [2/3] extracting ...
if exist "MTFR-Pro" rd /s /q "MTFR-Pro"
tar.exe -x -f merged.zip
if errorlevel 1 goto :fail
echo [3/3] cleaning up ...
del /q merged.zip >nul 2>&1
echo.
if exist "MTFR-Pro" (
  echo [ok] Extracted to: %~dp0MTFR-Pro
  echo      Next: open that folder and run the exe.
  echo      You can delete the zip.001 .. parts now.
) else (
  echo [warn] Extraction finished but MTFR-Pro folder not found. Try extracting merged.zip manually.
)
goto :end
:nofile
echo [x] MTFR-Pro-*.zip.001 not found in this folder.
echo     Put ALL parts and this script in the SAME folder, then run again.
goto :end
:fail
echo [x] Failed. Make sure Windows PowerShell is allowed, or merge manually - see README.
:end
echo.
pause