@echo off
echo ========================================
echo  Ensure Database Exists Before API Start
echo ========================================
echo.

:: Set XAMPP path
set XAMPP_PATH=C:\xampp
if not exist "%XAMPP_PATH%\mysql\bin\mysql.exe" (
    if exist "C:\Program Files\xampp\mysql\bin\mysql.exe" (
        set XAMPP_PATH=C:\Program Files\xampp
    ) else (
        echo ERROR: XAMPP MySQL not found!
        if "%1" neq "nopause" pause
        exit /b 1
    )
)

set MYSQL_BIN=%XAMPP_PATH%\mysql\bin\mysql.exe

echo [1/3] Checking if MySQL is running...
netstat -ano | findstr ":3306" >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: MySQL is not running!
    echo Please start MySQL in XAMPP Control Panel first.
    if "%1" neq "nopause" pause
    exit /b 1
)
echo MySQL is running.
echo.

echo [2/3] Checking if database 'rapor_ku' exists...
"%MYSQL_BIN%" -u root -e "USE rapor_ku;" >nul 2>&1
if %errorlevel% equ 0 (
    echo Database 'rapor_ku' exists.
    goto :check_tables
) else (
    echo Database 'rapor_ku' does not exist.
    echo.
    echo [3/3] Creating database 'rapor_ku'...
    "%MYSQL_BIN%" -u root -e "CREATE DATABASE IF NOT EXISTS rapor_ku CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
    if %errorlevel% equ 0 (
        echo Database 'rapor_ku' created successfully!
    ) else (
        echo ERROR: Failed to create database.
        if "%1" neq "nopause" pause
        exit /b 1
    )
)

:check_tables
echo.
echo [3/3] Verifying database is ready...
"%MYSQL_BIN%" -u root -e "USE rapor_ku; SHOW TABLES;" >nul 2>&1
if %errorlevel% equ 0 (
    echo Database is ready.
) else (
    echo WARNING: Could not verify tables. Database may be empty.
    echo This is OK - the API will create tables on startup.
)
echo.

echo ========================================
echo  Database Check Complete
echo ========================================
echo.
echo Database 'rapor_ku' exists and is ready.
echo You can now start the API safely.
echo.
:: Only pause if run directly, not when called from another script
if "%1" neq "nopause" (
    pause
)

