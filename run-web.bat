@echo off
echo ========================================
echo  Starting Web Development Server
echo ========================================
echo.

:: Check if we're in the right directory
if not exist "apps\web" (
    echo ERROR: apps\web directory not found!
    echo Please run this script from the project root directory.
    pause
    exit /b 1
)

cd apps\web

:: Check if node_modules exists
if not exist "node_modules" (
    echo ERROR: node_modules not found!
    echo Please run setup.bat first to set up the project.
    pause
    exit /b 1
)

:: Start the development server
echo Starting web development server...
echo Web app will be available at: http://localhost:5173
echo.
npm run dev

pause





