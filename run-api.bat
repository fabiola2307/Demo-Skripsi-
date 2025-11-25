@echo off
echo ========================================
echo  Starting API Server
echo ========================================
echo.

:: Check if we're in the right directory
if not exist "apps\api" (
    echo ERROR: apps\api directory not found!
    echo Please run this script from the project root directory.
    pause
    exit /b 1
)

cd apps\api

:: Check if Python is available
where python >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python not found in PATH!
    echo Trying C:\Python312\python.exe...
    if not exist "C:\Python312\python.exe" (
        echo ERROR: Python not found!
        pause
        exit /b 1
    )
    set PYTHON_CMD=C:\Python312\python.exe
) else (
    set PYTHON_CMD=python
)

:: Check if MySQL is running and database exists
echo Checking MySQL and database...
cd ..\..
call ensure-database-exists.bat nopause >nul 2>&1
if %errorlevel% neq 0 (
    echo WARNING: Database check failed. Continuing anyway...
    echo Make sure MySQL is running and database 'rapor_ku' exists.
    echo.
)
cd apps\api

:: Start the API server
echo Starting API server...
echo API will be available at: http://localhost:8000
echo API docs will be available at: http://localhost:8000/docs
echo.
%PYTHON_CMD% -m uvicorn app.main:app --reload --host 0.0.0.0 --port 8000

pause





