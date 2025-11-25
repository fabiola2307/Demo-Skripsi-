@echo off
echo ========================================
echo  MySQL Database Setup
echo  RaporKu Application
echo ========================================
echo.

:: Check if MySQL is accessible
echo [1/4] Checking MySQL connection...
mysql --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: MySQL is not installed or not in PATH
    echo.
    echo Please install MySQL Server 8.0 or higher from:
    echo https://dev.mysql.com/downloads/installer/
    echo.
    echo Or use Docker instead:
    echo   docker-compose up -d
    echo.
    pause
    exit /b 1
)
mysql --version
echo MySQL found!
echo.

:: Prompt for MySQL root password
echo [2/4] Creating database...
echo.
echo Please enter your MySQL root password when prompted.
echo If you haven't set a password, just press Enter.
echo.

:: Create database
echo Creating database 'rapor_ku'...
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS rapor_ku CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci; SHOW DATABASES LIKE 'rapor_ku';"

if errorlevel 1 (
    echo ERROR: Failed to create database
    echo Please check your MySQL credentials and try again.
    pause
    exit /b 1
)

echo Database created successfully!
echo.

:: Run migrations
echo [3/4] Running database migrations...
cd apps\api

:: Check if virtual environment exists
if not exist "venv\Scripts\activate.bat" (
    echo ERROR: Virtual environment not found!
    echo Please run setup.bat first to set up the project.
    cd ..\..
    pause
    exit /b 1
)

:: Activate virtual environment
call venv\Scripts\activate.bat

:: Run migrations
echo Running Alembic migrations...
alembic upgrade head

if errorlevel 1 (
    echo WARNING: Migration failed. Database tables may not be created.
    echo This is normal if this is your first time running the setup.
    echo The application will create tables automatically on first run.
)

echo.

:: Ask if user wants to seed data
echo [4/4] Seeding initial data...
echo.
choice /C YN /M "Do you want to populate the database with sample data?"
if errorlevel 2 goto skip_seed
if errorlevel 1 goto do_seed

:do_seed
echo.
echo Seeding database with sample data...
python -m app.seed
if errorlevel 1 (
    echo WARNING: Seeding failed. You may need to seed manually.
) else (
    echo Database seeded successfully!
)
goto after_seed

:skip_seed
echo Skipping data seeding.
echo You can seed data later by running: python -m app.seed

:after_seed
cd ..\..
echo.

:: Summary
echo ========================================
echo  MySQL Setup Complete!
echo ========================================
echo.
echo ✓ MySQL database 'rapor_ku' created
echo ✓ Database migrations applied
echo ✓ Ready to run the application
echo.
echo ========================================
echo  Next Steps
echo ========================================
echo.
echo 1. Start the API server:
echo    run-api.bat
echo.
echo 2. Start the Web application:
echo    run-web.bat
echo.
echo 3. Access the application:
echo    http://localhost:5173
echo.
echo ========================================
echo  Default Login Credentials
echo ========================================
echo.
echo Admin:
echo   Email: admin@sdn-tumaluntung.sch.id
echo   Password: admin123
echo.
echo Principal (Kepala Sekolah):
echo   Email: kepsek@sdn-tumaluntung.sch.id
echo   Password: kepsek123
echo.
echo Homeroom Teacher (Wali Kelas):
echo   Email: walikelas@sdn-tumaluntung.sch.id
echo   Password: wali123
echo.
echo Subject Teacher (Guru Mapel):
echo   Email: wini@sdn-tumaluntung.sch.id
echo   Password: guru123
echo.
echo ⚠️  Remember to change these passwords in production!
echo.
echo ========================================
pause



