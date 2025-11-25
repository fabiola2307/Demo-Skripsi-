@echo off
chcp 65001 >nul 2>&1
echo ========================================
echo  Seeding Database
echo  RaporKu Application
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

:: Check if virtual environment exists
if not exist "venv\Scripts\activate.bat" (
    echo ERROR: Virtual environment not found!
    echo Please run setup.bat or setup-mysql.bat first to set up the project.
    cd ..\..
    pause
    exit /b 1
)

:: Activate virtual environment
echo Activating virtual environment...
call venv\Scripts\activate.bat
if errorlevel 1 (
    echo ERROR: Failed to activate virtual environment!
    echo Try running: venv\Scripts\activate.bat manually
    cd ..\..
    pause
    exit /b 1
)

:: Check if database is accessible
echo.
echo Checking database connection...
echo.

:: First, reset passwords and cleanup duplicate accounts
echo ========================================
echo  Step 1: Resetting Passwords
echo ========================================
echo.
echo This will:
echo   - Reset all user passwords to "123456"
echo   - Ensure only 1 account per role exists
echo   - Remove duplicate accounts
echo.
python reset_passwords.py
if errorlevel 1 (
    echo.
    echo WARNING: Password reset failed, but continuing with seed...
    echo.
)

:: Run the seed script
echo.
echo ========================================
echo  Step 2: Seeding Database with Sample Data
echo ========================================
echo.
echo This will create:
echo   - 6 user accounts (1 per role)
echo   - 30 students
echo   - 3 classes
echo   - 12 subjects
echo   - Assessment scores
echo   - P5 projects
echo   - Attendance records
echo   - Sample report cards
echo.
echo NOTE: If data already exists, seeding will be skipped or updated.
echo.

python -m app.seed

if errorlevel 1 (
    echo.
    echo ========================================
    echo  ERROR: Seeding Failed
    echo ========================================
    echo.
    echo Possible causes:
    echo   1. Database is not running
    echo   2. Database connection failed
    echo   3. Migrations not applied (run: alembic upgrade head)
    echo.
    echo Please check the error messages above and try again.
    cd ..\..
    pause
    exit /b 1
)

echo.
echo ========================================
echo  Database Seeded Successfully!
echo ========================================
echo.
echo You can now login with these accounts:
echo.
echo Admin:
echo   Email: admin@sdn-tumaluntung.sch.id
echo   Password: 123456
echo.
echo Kepala Sekolah:
echo   Email: gerry@sdn-tumaluntung.sch.id
echo   Password: 123456
echo.
echo Wali Kelas:
echo   Email: walikelas@sdn-tumaluntung.sch.id
echo   Password: 123456
echo.
echo Guru Mapel:
echo   Email: gurumapel@sdn-tumaluntung.sch.id
echo   Password: 123456
echo.
echo Orang Tua:
echo   Email: orangtua@sdn-tumaluntung.sch.id
echo   Password: 123456
echo.
echo Siswa:
echo   Email: siswa@sdn-tumaluntung.sch.id
echo   Password: 123456
echo.
echo ========================================
echo  Access the application at:
echo  http://localhost:5173
echo ========================================
echo.

cd ..\..
pause
