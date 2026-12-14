@echo off
title J.A.R.V.I.S — Backend Server
cd /d "%~dp0backend"
echo ========================================================
echo   J.A.R.V.I.S — Starting Python Backend Neural Uplink...
echo ========================================================
python -m uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
pause
