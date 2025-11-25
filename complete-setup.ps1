# Complete MySQL Setup for RaporKu
# Run this after database has been created

Write-Host "========================================" -ForegroundColor Cyan
Write-Host " Completing MySQL Setup" -ForegroundColor Cyan
Write-Host " RaporKu Application" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Navigate to API directory
Set-Location "apps\api"

# Remove old venv if exists
if (Test-Path "venv") {
    Write-Host "Removing old virtual environment..." -ForegroundColor Yellow
    Remove-Item -Recurse -Force venv
}

# Create new virtual environment
Write-Host "Creating virtual environment..." -ForegroundColor Green
& C:\Python312\python.exe -m venv venv

if (-not (Test-Path "venv\Scripts\python.exe")) {
    Write-Host "ERROR: Failed to create virtual environment!" -ForegroundColor Red
    Set-Location "..\..\"
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "✓ Virtual environment created" -ForegroundColor Green
Write-Host ""

# Install dependencies
Write-Host "Installing dependencies..." -ForegroundColor Green
& .\venv\Scripts\python.exe -m pip install --upgrade pip --quiet
& .\venv\Scripts\python.exe -m pip install -r requirements.txt --quiet

if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Failed to install dependencies!" -ForegroundColor Red
    Set-Location "..\..\"
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "✓ Dependencies installed" -ForegroundColor Green
Write-Host ""

# Run migrations
Write-Host "Running database migrations..." -ForegroundColor Green
& .\venv\Scripts\python.exe -c "from alembic.config import Config; from alembic import command; cfg = Config('alembic.ini'); command.upgrade(cfg, 'head')"

if ($LASTEXITCODE -ne 0) {
    Write-Host "⚠ Migration warning (this may be normal for first run)" -ForegroundColor Yellow
} else {
    Write-Host "✓ Migrations completed" -ForegroundColor Green
}
Write-Host ""

# Seed database
Write-Host "Seeding database with sample data..." -ForegroundColor Green
& .\venv\Scripts\python.exe -m app.seed

if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Failed to seed database!" -ForegroundColor Red
    Set-Location "..\..\"
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host " Setup Complete!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Default Login Credentials:" -ForegroundColor Cyan
Write-Host ""
Write-Host "Admin:" -ForegroundColor Blue
Write-Host "  Email: admin@sdn-tumaluntung.sch.id"
Write-Host "  Password: 123456"
Write-Host ""
Write-Host "Kepala Sekolah:" -ForegroundColor Magenta
Write-Host "  Email: gerry@sdn-tumaluntung.sch.id"
Write-Host "  Password: 123456"
Write-Host ""
Write-Host "Wali Kelas:" -ForegroundColor Green
Write-Host "  Email: walikelas@sdn-tumaluntung.sch.id"
Write-Host "  Password: 123456"
Write-Host ""
Write-Host "Guru Mapel:" -ForegroundColor Yellow
Write-Host "  Email: gurumapel@sdn-tumaluntung.sch.id"
Write-Host "  Password: 123456"
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host " Next Steps:" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Start API: run-api.bat"
Write-Host "2. Start Web: run-web.bat"
Write-Host "3. Visit: http://localhost:5173"
Write-Host ""

Set-Location "..\..\"
Read-Host "Press Enter to exit"











