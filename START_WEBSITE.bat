@echo off
cd /d "%~dp0"
start "Creative Mill ERP Backend" cmd /k START_BACKEND.bat
timeout /t 8 /nobreak >nul
start http://127.0.0.1:8000
