#!/bin/bash

# Automated Test Runner Script
# Runs all tests for both backend and frontend

echo "🧪 Starting Automated Tests..."
echo ""

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Backend Tests
echo "${YELLOW}📦 Running Backend Tests...${NC}"
cd apps/api

if [ -d "venv" ]; then
    source venv/bin/activate
fi

if command -v pytest &> /dev/null; then
    pytest tests/test_revisions.py -v
    BACKEND_RESULT=$?
else
    echo "${RED}❌ pytest not found. Install with: pip install -e '.[dev]'${NC}"
    BACKEND_RESULT=1
fi

cd ../..

# Frontend Tests
echo ""
echo "${YELLOW}🌐 Running Frontend Tests...${NC}"
cd apps/web

if command -v npm &> /dev/null; then
    npm test -- --run
    FRONTEND_RESULT=$?
else
    echo "${RED}❌ npm not found. Install Node.js first.${NC}"
    FRONTEND_RESULT=1
fi

cd ../..

# Summary
echo ""
echo "================================"
if [ $BACKEND_RESULT -eq 0 ] && [ $FRONTEND_RESULT -eq 0 ]; then
    echo "${GREEN}✅ All tests passed!${NC}"
    exit 0
else
    echo "${RED}❌ Some tests failed${NC}"
    exit 1
fi

