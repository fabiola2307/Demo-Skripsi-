.PHONY: dev build test lint format seed clean install

# Development
dev:
	docker compose up -d db
	pnpm install
	pnpm dev

# Build
build:
	pnpm build

# Testing
test:
	pnpm test

# Linting
lint:
	pnpm lint

# Formatting
format:
	pnpm format

# Database
seed:
	docker compose exec api python -m app.seed

# Clean
clean:
	docker compose down -v
	docker system prune -f

# Install dependencies
install:
	pnpm install
	cd apps/api && pip install -r requirements.txt

# Full setup
setup: install
	docker compose up -d db
	sleep 10
	cd apps/api && alembic upgrade head
	make seed

# Production
prod:
	docker compose -f docker-compose.yml -f docker-compose.prod.yml up -d

# Help
help:
	@echo "Available commands:"
	@echo "  dev      - Start development environment"
	@echo "  build    - Build all applications"
	@echo "  test     - Run all tests"
	@echo "  lint     - Run linters"
	@echo "  format   - Format code"
	@echo "  seed     - Seed database with sample data"
	@echo "  clean    - Clean up containers and volumes"
	@echo "  install  - Install all dependencies"
	@echo "  setup    - Full setup (install + migrate + seed)"
	@echo "  prod     - Start production environment"
