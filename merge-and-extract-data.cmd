@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
echo === MTFR Pro : merge sample data parts and extract ===
echo.
set "FIRST="
for %%f in ("MTFR-data-*.zip.001") do set "FIRST=%%f"
if "%FIRST%"=="" goto :nofile
echo Parts found, starting with: %FIRST%
echo.
echo [1/2] merging parts ...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$d=Get-Location; $p=Get-ChildItem -LiteralPath $d -Filter 'MTFR-data-*.zip.*' | Where-Object { $_.Name -match '\.zip\.[0-9]{3}$' } | Sort-Object Name; if(-not $p){Write-Host 'no parts found'; exit 2}; $o=Join-Path $d 'data.zip'; if(Test-Path $o){Remove-Item $o -Force}; $fs=[IO.File]::Open($o,'Create','Write'); foreach($x in $p){$b=[IO.File]::ReadAllBytes($x.FullName); $fs.Write($b,0,$b.Length)}; $fs.Close(); Write-Host ('merged ' + $p.Count + ' parts -> ' + [math]::Round((Get-Item $o).Length/1MB,1) + ' MB')"
if errorlevel 1 goto :fail
echo [2/2] extracting ...
if exist "data" rd /s /q "data"
tar.exe -x -f data.zip
if errorlevel 1 goto :fail
del /q data.zip >nul 2>&1
echo.
if exist "data" (
  echo [ok] Extracted to: %~dp0data
  echo      Copy the .hst files into:  MTFR-Pro\resources\app\data\
  echo      Then restart the app and pick them from the data dropdown.
) else (
  echo [warn] Extraction finished but data folder not found.
)
goto :end
:nofile
echo [x] MTFR-data-*.zip.001 not found in this folder.
echo     Put ALL parts and this script in the SAME folder, then run again.
goto :end
:fail
echo [x] Failed. Make sure Windows PowerShell is allowed, or merge manually - see README.
:end
echo.
pause