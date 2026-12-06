@echo off
setlocal
title Smart Crash & Traffic Management System

rem Resolve the repository root (this launcher is inside scripts\).
set "PROJECT_ROOT=%~dp0.."
for %%I in ("%PROJECT_ROOT%") do set "PROJECT_ROOT=%%~fI"
cd /d "%PROJECT_ROOT%"

echo ============================================================
echo   SMART CRASH ^& TRAFFIC MANAGEMENT SYSTEM
echo ============================================================
echo.

if exist "%PROJECT_ROOT%\backend\app.py" (
    echo Starting Backend API Server (Port 5000)...
    start "Smart Traffic Backend" cmd /k "cd /d ""%PROJECT_ROOT%\backend"" && python app.py"
) else (
    echo [WARNING] Backend not found: backend\app.py
    echo           Restore the backend files to enable API services.
)

if exist "%PROJECT_ROOT%\src\main.jsx" (
    echo Starting React + Vite Frontend (Port 3000)...
    start "Smart Traffic Frontend" cmd /k "cd /d ""%PROJECT_ROOT%"" && npm run dev"
    timeout /t 3 /nobreak >nul
    start http://localhost:3000/
) else (
    echo [WARNING] Frontend entry not found: src\main.jsx
    echo           Restore the React source files before launching the app.
)

echo.
echo Launcher checks completed. Review any warnings above.
echo.
pause
