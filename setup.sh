#!/bin/bash

# Setup script for SIM Penilaian Siswa SD Negeri Tumaluntung
# Run with: bash setup.sh

echo "========================================"
echo "SIM Penilaian Siswa - Setup Script"
echo "SD Negeri Tumaluntung"
echo "========================================"
echo ""

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 is not installed. Please install Python 3.8 or higher."
    exit 1
fi

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js 18 or higher."
    exit 1
fi

# Check if PostgreSQL is installed
if ! command -v psql &> /dev/null; then
    echo "⚠️  PostgreSQL is not installed. Please install PostgreSQL 12 or higher."
    echo "   Continue anyway? (y/n)"
    read -r response
    if [[ ! "$response" =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

echo "✅ Prerequisites check passed"
echo ""

# Setup Backend
echo "📦 Setting up backend..."
cd apps/api || exit

# Create virtual environment
echo "Creating Python virtual environment..."
python3 -m venv venv

# Activate virtual environment
echo "Activating virtual environment..."
source venv/bin/activate || . venv/Scripts/activate

# Install dependencies
echo "Installing Python dependencies..."
pip install --upgrade pip
pip install -r requirements.txt

echo "✅ Backend setup complete"
echo ""

# Setup Frontend
echo "📦 Setting up frontend..."
cd ../web || exit

# Install dependencies
echo "Installing Node.js dependencies..."
npm install

echo "✅ Frontend setup complete"
echo ""

# Go back to root
cd ../.. || exit

echo "========================================"
echo "✅ Setup completed successfully!"
echo "========================================"
echo ""
echo "Next steps:"
echo "1. Configure your database:"
echo "   - Create PostgreSQL database: sim_penilaian"
echo "   - Update DATABASE_URL in apps/api/app/core/config.py"
echo ""
echo "2. Initialize database:"
echo "   cd apps/api"
echo "   source venv/bin/activate  # or: . venv/Scripts/activate"
echo "   alembic upgrade head"
echo "   python -m app.seed"
echo ""
echo "3. Start backend server:"
echo "   uvicorn app.main:app --reload"
echo ""
echo "4. In a new terminal, start frontend:"
echo "   cd apps/web"
echo "   npm run dev"
echo ""
echo "5. Access the application:"
echo "   Frontend: http://localhost:5173"
echo "   Backend API: http://localhost:8000"
echo "   API Docs: http://localhost:8000/docs"
echo ""
echo "Default login credentials:"
echo "   Admin: admin / admin123"
echo "   Kepala Sekolah: gerry / kepsek123"
echo "   Wali Kelas: winipesik / guru123"
echo ""
echo "For more information, see:"
echo "   - README.md (complete documentation)"
echo "   - QUICK_START.md (quick start guide)"
echo "   - DEPLOYMENT.md (deployment guide)"
echo ""
echo "========================================"


