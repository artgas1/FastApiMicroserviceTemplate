#!/bin/bash
# Docker-based test runner for FastAPI microservice template

set -e  # Exit on any error

echo "========================================================"
echo "FastAPI Microservice Template - Docker Test Runner"
echo "========================================================"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

# Function to run a command and check if it succeeded
run_test() {
    local test_name="$1"
    local command="$2"
    
    print_status "Running: $test_name"
    echo "Command: $command"
    echo "--------------------------------------------------------"
    
    if eval $command; then
        print_success "$test_name completed successfully"
        return 0
    else
        print_error "$test_name failed"
        return 1
    fi
}

# Check if Docker and Docker Compose are available
print_status "Checking prerequisites..."

if ! command -v docker &> /dev/null; then
    print_error "Docker is not installed or not in PATH"
    exit 1
fi

if ! command -v docker &> /dev/null || ! docker compose version &> /dev/null; then
    print_error "Docker Compose is not available (ensure 'docker compose' command works)"
    exit 1
fi

print_success "Prerequisites check passed"

# Docker images will be built/rebuilt as needed with --build flag
print_status "Docker images will be built/updated as needed during testing..."
print_success "Proceeding with tests"

# Array to track failed tests
failed_tests=()

# Run tests
echo ""
echo "========================================================"
echo "Running Tests in Docker"
echo "========================================================"

# Unit tests with coverage
if ! run_test "Unit Tests with Coverage" "docker compose run --build --rm app-dev uv run pytest tests/ -v --cov=. --cov-report=term-missing"; then
    failed_tests+=("Unit Tests")
fi

# Linting and formatting checks
if ! run_test "Code Quality Checks" "docker compose run --build --rm app-dev sh -c \"uv run black --check . && uv run flake8 . && uv run mypy .\""; then
    failed_tests+=("Code Quality")
fi

# Test that the application starts successfully
echo ""
print_status "Testing application startup..."
if docker compose run --build --rm app-dev uv run python -c "
import sys
sys.path.append('/app')
try:
    from app.main import app
    print('✅ Application imports successfully')
    print('✅ FastAPI app created successfully')
except Exception as e:
    print(f'❌ Application startup failed: {e}')
    sys.exit(1)
"; then
    print_success "Application startup test passed"
else
    print_error "Application startup test failed"
    failed_tests+=("Application Startup")
fi

# Summary
echo ""
echo "========================================================"
echo "Test Summary"
echo "========================================================"

if [ ${#failed_tests[@]} -eq 0 ]; then
    print_success "All tests passed! 🎉"
    
    # Optional: Generate coverage report
    if [[ "$1" == "--coverage" ]]; then
        print_status "Generating HTML coverage report..."
        docker compose run --build --rm app-dev uv run pytest tests/ --cov=. --cov-report=html
        print_success "Coverage report generated in htmlcov/index.html"
    fi
    
    echo ""
    echo "Next steps:"
    echo "  - Run production build: make docker-prod"
    echo "  - Start development server: make docker-dev"
    echo "  - View coverage report: open htmlcov/index.html"
    
    exit 0
else
    print_error "${#failed_tests[@]} test(s) failed:"
    for test in "${failed_tests[@]}"; do
        echo "  - $test"
    done
    
    echo ""
    echo "To debug issues:"
    echo "  - Check individual tests: make docker-test"
    echo "  - Check code quality: make docker-lint"
    echo "  - Run in development mode: make docker-dev"
    
    exit 1
fi 