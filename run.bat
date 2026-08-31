@echo off
color 0A
cls

echo ===================================================
echo     YOUSEF Bot - Complete Startup Script
echo ===================================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python is not installed
    pause
    exit /b 1
)

echo [OK] Python found

REM Create virtual environment if it doesn't exist
if not exist "venv" (
    echo [INFO] Creating virtual environment...
    python -m venv venv
)

REM Activate virtual environment
echo [INFO] Activating virtual environment...
call venv\Scripts\activate.bat

REM Install requirements
echo [INFO] Installing requirements...
pip install --upgrade pip
pip install -r requirements.txt
pip install -r backend\requirements.txt

echo [OK] Dependencies installed
echo.

REM Start backend in background
echo [INFO] Starting Backend API...
start "YOUSEF Backend" cmd /k "cd backend && python -m uvicorn app.main:app --reload --host 0.0.0.0 --port 8000"
timeout /t 3 /nobreak
echo [OK] Backend started (Check new window)
echo     API: http://localhost:8000
echo     Docs: http://localhost:8000/docs
echo.

REM Start bot
echo [INFO] Starting Telegram Bot...
start "YOUSEF Bot" cmd /k "python main.py"
echo [OK] Bot started (Check new window)
echo.

echo ===================================================
echo     YOUSEF Bot is running!
echo ===================================================
echo.
echo [INFO] You can close this window, services run independently
echo.
pause
