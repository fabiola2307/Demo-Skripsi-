# Seeding Database Script
# RaporKu Application
# PowerShell Version

Write-Host "========================================" -ForegroundColor Cyan
Write-Host " Seeding Database" -ForegroundColor Cyan
Write-Host " RaporKu Application" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if we're in the right directory
if (-not (Test-Path "apps\api")) {
    Write-Host "ERROR: apps\api directory not found!" -ForegroundColor Red
    Write-Host "Please run this script from the project root directory." -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

Set-Location "apps\api"

# Check if virtual environment exists
if (-not (Test-Path "venv\Scripts\activate.ps1")) {
    Write-Host "ERROR: Virtual environment not found!" -ForegroundColor Red
    Write-Host "Please run setup.bat or setup-mysql.bat first to set up the project." -ForegroundColor Yellow
    Set-Location "..\.."
    Read-Host "Press Enter to exit"
    exit 1
}

# Activate virtual environment
Write-Host "Activating virtual environment..." -ForegroundColor Green
& "venv\Scripts\activate.ps1"

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host " Seeding Database with Sample Data" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "This will create:" -ForegroundColor Yellow
Write-Host "  - 12 user accounts (all roles)"
Write-Host "  - 30 students"
Write-Host "  - 3 classes"
Write-Host "  - 12 subjects"
Write-Host "  - Assessment scores"
Write-Host "  - P5 projects"
Write-Host "  - Attendance records"
Write-Host "  - Sample report cards"
Write-Host ""
Write-Host "NOTE: If data already exists, seeding will be skipped." -ForegroundColor Yellow
Write-Host ""

# Run the seed script
python -m app.seed

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Red
    Write-Host " ERROR: Seeding Failed" -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "Possible causes:" -ForegroundColor Yellow
    Write-Host "  1. Database is not running"
    Write-Host "  2. Database connection failed"
    Write-Host "  3. Migrations not applied (run: alembic upgrade head)"
    Write-Host ""
    Write-Host "Please check the error messages above and try again." -ForegroundColor Yellow
    Set-Location "..\.."
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host " Database Seeded Successfully!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "You can now login with these demo accounts:" -ForegroundColor Cyan
Write-Host ""
Write-Host "Admin:" -ForegroundColor Blue
Write-Host "  Email: admin@sdn-tumaluntung.sch.id"
Write-Host "  Password: admin123"
Write-Host ""
Write-Host "Kepala Sekolah:" -ForegroundColor Magenta
Write-Host "  Email: gerry@sdn-tumaluntung.sch.id"
Write-Host "  Password: kepsek123"
Write-Host ""
Write-Host "Wali Kelas:" -ForegroundColor Green
Write-Host "  Email: walikelas@sdn-tumaluntung.sch.id"
Write-Host "  Password: wali123"
Write-Host ""
Write-Host "Guru Mapel:" -ForegroundColor Yellow
Write-Host "  Email: wini@sdn-tumaluntung.sch.id"
Write-Host "  Password: guru123"
Write-Host ""
Write-Host "Orang Tua:" -ForegroundColor DarkYellow
Write-Host "  Email: orangtua@sdn-tumaluntung.sch.id"
Write-Host "  Password: ortu123"
Write-Host ""
Write-Host "Siswa:" -ForegroundColor Red
Write-Host "  Email: siswa@sdn-tumaluntung.sch.id"
Write-Host "  Password: siswa123"
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host " Access the application at:" -ForegroundColor Cyan
Write-Host " http://localhost:5173" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Set-Location "..\.."
Read-Host "Press Enter to exit"









