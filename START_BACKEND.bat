@echo off
title Creative Mill ERP Pro - Backend
cd /d "%~dp0backend"
if not exist ".venv\Scripts\python.exe" (
  echo Creating Python virtual environment...
  py -3 -m venv .venv
)
call .venv\Scripts\activate.bat
echo Installing / checking required packages...
python -m pip install --upgrade pip
pip install -r requirements.txt
echo.
echo Starting Creative Mill Costing ERP Pro...
echo Website: http://127.0.0.1:8000
echo API Docs: http://127.0.0.1:8000/docs
echo Keep this window open while using the website.
python -m uvicorn app.main:app --host 127.0.0.1 --port 8000
pause
