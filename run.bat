@echo off
title J.A.R.V.I.S — Master Launcher
cd /d "%~dp0"
echo ===================================================================
echo     J.A.R.V.I.S — Just A Rather Very Intelligent System
echo                      MARK VII INITIALIZATION
echo ===================================================================
echo.
echo [1/2] Initializing Backend Neural Link on port 8000...
start "JARVIS Backend Neural Core" cmd /k "cd /d %~dp0backend && python -m uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload"

timeout /t 2 /nobreak >nul

echo [2/2] Launching Futuristic Frontend HUD on port 5173...
start "JARVIS HUD Interface" cmd /k "cd /d %~dp0frontend && npm run dev"

timeout /t 3 /nobreak >nul

echo.
echo ===================================================================
echo   JARVIS is now online!
echo   HUD Interface: http://localhost:5173
echo   API Docs:      http://127.0.0.1:8000/docs
echo ===================================================================
echo.
pause
