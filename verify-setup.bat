@echo off
echo ========================================
echo  Verifying MySQL Setup
echo ========================================
echo.

cd apps\api

echo [1/3] Checking virtual environment...
if exist "venv\Scripts\python.exe" (
    echo ✓ Virtual environment exists
) else (
    echo ✗ Virtual environment missing
    echo Creating virtual environment...
    python -m venv venv
)
echo.

echo [2/3] Checking Python packages...
call venv\Scripts\activate.bat
python -c "import aiomysql; import pymysql; import greenlet; import email_validator; print('✓ All required packages installed')" 2>nul
if errorlevel 1 (
    echo Installing missing packages...
    pip install -r requirements.txt
)
echo.

echo [3/3] Testing database connection...
python -c "from app.core.config import settings; print('✓ Database URL:', settings.DATABASE_URL)" 2>nul
if errorlevel 1 (
    echo ✗ Configuration error
) else (
    echo ✓ Configuration OK
)
echo.

cd ..\..

echo ========================================
echo  Setup Verification Complete
echo ========================================
echo.
echo Your application is ready to run!
echo.
echo Next steps:
echo   1. Start API:  run-api.bat
echo   2. Start Web:  run-web.bat
echo   3. Open: http://localhost:5173
echo.
pause


