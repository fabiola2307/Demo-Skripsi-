@echo off
echo ========================================
echo  RaporKu - Quick Start
echo  MySQL Database Version
echo ========================================
echo.

echo Checking setup...
echo.

:: Check if virtual environment exists
if not exist "apps\api\venv\Scripts\python.exe" (
    echo ERROR: Python virtual environment not found!
    echo.
    echo Please run: setup.bat first
    echo.
    pause
    exit /b 1
)

:: Check if node_modules exists
if not exist "apps\web\node_modules" (
    echo Installing web dependencies...
    cd apps\web
    call npm install
    cd ..\..
)

echo.
echo ========================================
echo  Starting Application
echo ========================================
echo.
echo Opening 2 terminal windows:
echo   1. API Server (http://localhost:8000)
echo   2. Web Application (http://localhost:5173)
echo.
echo Press any key to start...
pause > nul

:: Start API in new window
start "RaporKu API" cmd /k "cd /d "%CD%\apps\api" && venv\Scripts\activate.bat && echo. && echo API Server Starting... && echo. && uvicorn app.main:app --reload --host 0.0.0.0 --port 8000"

:: Wait a moment for API to start
timeout /t 3 /nobreak > nul

:: Start Web in new window
start "RaporKu Web" cmd /k "cd /d "%CD%\apps\web" && echo. && echo Web Application Starting... && echo. && npm run dev"

echo.
echo ========================================
echo  Application Started!
echo ========================================
echo.
echo API Server:  http://localhost:8000
echo API Docs:    http://localhost:8000/docs
echo Web App:     http://localhost:5173
echo.
echo Login with:
echo   Email:    admin@sdn-tumaluntung.sch.id
echo   Password: admin123
echo.
echo Note: Wait a few seconds for servers to start
echo Then open: http://localhost:5173
echo.
echo Press any key to open browser...
pause > nul
start http://localhost:5173

echo.
echo To stop the servers, close both terminal windows
echo.
pause


