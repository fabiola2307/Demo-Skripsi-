#!/bin/bash

echo "🚀 Starting RaporKu Development Environment..."

echo ""
echo "1. Starting Database..."
docker compose up -d db

echo ""
echo "2. Waiting for database to be ready..."
sleep 10

echo ""
echo "3. Setting up database..."
cd apps/api
python -m alembic upgrade head
python -m app.seed

echo ""
echo "4. Starting API server..."
cd ../..
gnome-terminal -- bash -c "cd apps/api && python -m uvicorn app.main:app --reload --host 0.0.0.0 --port 8000; exec bash"

echo ""
echo "5. Starting Frontend server..."
gnome-terminal -- bash -c "cd apps/web && npm run dev; exec bash"

echo ""
echo "✅ RaporKu is starting up!"
echo ""
echo "🌐 Frontend: http://localhost:5173"
echo "🔧 Backend API: http://localhost:8000"
echo "📚 API Docs: http://localhost:8000/docs"
echo ""
echo "👤 Demo Login:"
echo "   Admin: admin@rapor-ku.com / admin123"
echo "   Kepsek: kepsek@rapor-ku.com / kepsek123"
echo ""
