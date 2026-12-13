@echo off
setlocal
cd /d "%~dp0"
if not exist "backend\\data" mkdir "backend\\data"
for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set STAMP=%%i
if exist "backend\\data\\creative_mill_erp.sqlite3" (
  copy /Y "backend\\data\\creative_mill_erp.sqlite3" "backend\\data\\creative_mill_erp_%STAMP%.sqlite3" >nul
  echo Database backup created in backend\data.
) else (
  echo Database file not found. Start and use the ERP once before backup.
)
pause
