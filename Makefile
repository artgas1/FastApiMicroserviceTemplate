.PHONY: help install test lint format clean docker-build docker-dev docker-dev-watch docker-prod docker-test docker-stop-prod docker-stop-dev docker-clean docker-clean-dev docker-logs docker-logs-dev check

# Default target
help:
	@echo "FastAPI Microservice - Available Commands:"
	@echo ""
	@echo "🛠️  Development:"
	@echo "  install     Install dependencies"
	@echo "  test       Run tests with coverage"
	@echo "  lint       Check code quality (lint + format check + types)"
	@echo "  format     Format code"
	@echo "  dev        Start development server with hot reload"
	@echo "  run        Run application"
	@echo ""
	@echo "🐳 Docker:"
	@echo "  docker-build       Build Docker images"
	@echo "  docker-dev         Development server in Docker"
	@echo "  docker-dev-watch   Development server with Docker Compose watch 🔥"
	@echo "  docker-prod        Production server in Docker"
	@echo "  docker-test        Run full test suite in Docker"
	@echo "  docker-logs        Show production container logs"
	@echo "  docker-logs-dev    Show development container logs"
	@echo "  docker-clean-dev   Clean up development resources"
	@echo ""
	@echo "🧹 Cleanup:"
	@echo "  clean          Clean local temp files"
	@echo "  docker-clean   Clean Docker resources"

# Install dependencies
install:
	uv sync --dev

# Run tests with coverage (combined test command)
test:
	uv run pytest --cov=. --cov-report=html --cov-report=term-missing -v

# Comprehensive code quality check
lint:
	@echo "🔍 Running code quality checks..."
	uv run black --check .
	uv run flake8 . --count --select=E9,F63,F7,F82 --show-source --statistics
	uv run flake8 . --count --exit-zero --max-complexity=10 --max-line-length=88 --statistics
	uv run mypy .
	@echo "✅ Code quality checks passed!"

# Format code
format:
	uv run black .

# Clean up local files
clean:
	find . -type f -name "*.pyc" -delete
	find . -type d -name "__pycache__" -delete
	find . -type d -name "*.egg-info" -exec rm -rf {} +
	find . -type d -name ".pytest_cache" -exec rm -rf {} +
	find . -type d -name ".mypy_cache" -exec rm -rf {} +
	rm -rf htmlcov/
	rm -f .coverage

# Docker: Build images
docker-build:
	docker compose build

# Docker: Development server
docker-dev:
	docker compose --profile dev up app-dev -d --build

# Docker: Development server with watch (auto-reload on file changes)
docker-dev-watch:
	./scripts/dev-watch.sh

# Docker: Production server
docker-prod:
	docker compose up -d --build app

# Docker: Run comprehensive test suite
docker-test:
	./scripts/test-docker.sh

# Docker: Stop production server
docker-stop-prod:
	docker compose down app

# Docker: Stop development server
docker-stop-dev:
	docker compose --profile dev down app-dev

# Docker: Clean up resources
docker-clean:
	docker compose down --volumes --remove-orphans

# Docker: Clean up resources development
docker-clean-dev:
	docker compose --profile dev down --volumes --remove-orphans

# Docker: Show production logs
docker-logs:
	docker compose logs -f app

# Docker: Show development logs
docker-logs-dev:
	docker compose --profile dev logs -f app-dev

# Quick pre-commit check (lint + test)
check: lint test
	@echo "🎉 All checks passed! Ready to commit." 