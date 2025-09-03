# FastAPI Microservice Template

A production-ready template for FastAPI microservices with best practices, proper structure, and comprehensive tooling.

## ✨ Features

- **FastAPI** - Modern, fast web framework for building APIs
- **Pydantic** - Data validation using Python type annotations
- **UV** - Ultra-fast Python package installer and resolver
- **Docker** - Containerization with multi-stage builds
- **Testing** - Comprehensive test suite with pytest
- **Code Quality** - Black formatting, MyPy type checking, Flake8 linting
- **Health Checks** - Built-in health check endpoints
- **Logging** - Structured logging configuration
- **Environment Configuration** - Pydantic Settings for environment management
- **CORS Support** - Cross-Origin Resource Sharing middleware
- **Service Pattern** - Clean separation of concerns with service layer
- **Async Support** - Full async/await support throughout

## 🚀 Quick Start

### Prerequisites

- Python 3.11+
- UV (https://docs.astral.sh/uv/)
- Docker (optional)

### Installation

1. **Clone the template**
   ```bash
   git clone <repository-url>
   cd FastApiMicroserviceTemplate
   ```

2. **Install dependencies**
   ```bash
   uv sync --dev
   ```

3. **Set up environment variables**
   ```bash
   cp .env.example .env
   # Edit .env file with your configuration
   ```

4. **Run the application**
   ```bash
   uv run python main.py
   ```

The API will be available at `http://localhost:8000` with automatic documentation at `http://localhost:8000/docs`.

### Using Docker

#### Quick Start with Docker

1. **Run comprehensive test suite in Docker**
   ```bash
   make docker-test-all
   ```

2. **Start development server with Docker (with hot reload)**
   ```bash
   make docker-dev
   ```

3. **Start production server with Docker**
   ```bash
   make docker-prod
   ```

#### Docker Development Workflow

1. **Build all Docker images**
   ```bash
   make docker-build
   ```

2. **Run tests in Docker**
   ```bash
   # Run all tests and quality checks
   make docker-test-all
   
   # Run tests with coverage report
   make docker-test-coverage
   
   # Run only unit tests
   make docker-test
   
   # Run only linting
   make docker-lint
   ```

3. **Development server with hot reload**
   ```bash
   make docker-dev
   # Your code changes will automatically reload the server
   ```

4. **Production deployment**
   ```bash
   make docker-prod
   ```

## 📁 Project Structure

```
FastApiMicroserviceTemplate/
├── config/                 # Configuration management
│   ├── __init__.py
│   └── settings.py        # Pydantic settings
├── models/                # Pydantic models
│   ├── __init__.py
│   ├── base.py           # Base models
│   ├── requests.py       # Request models
│   └── responses.py      # Response models
├── services/              # Business logic layer
│   └── __init__.py       # Add your services here
├── utils/                 # Utility functions
│   └── __init__.py       # Add your utilities here
├── tests/                 # Test suite
│   ├── __init__.py
│   ├── conftest.py       # Pytest configuration
│   └── test_main.py      # API endpoint tests
├── main.py               # FastAPI application
├── Dockerfile            # Docker configuration
├── docker-compose.yaml   # Docker Compose configuration (use 'docker compose' command)
├── pyproject.toml        # Poetry configuration
├── .env.example          # Environment variables example
├── .gitignore           # Git ignore rules
├── .dockerignore        # Docker ignore rules
└── README.md            # This file
```

## 🔧 Configuration

### Environment Variables

Copy `.env.example` to `.env` and configure the following variables:

| Variable | Description | Default |
|----------|-------------|---------|
| `PORT` | Server port | `8000` |
| `LOG_LEVEL` | Logging level | `INFO` |
| `SERVICE_NAME` | Service name | `fastapi-microservice-template` |
| `SERVICE_VERSION` | Service version | `1.0.0` |

Add your own environment variables as needed for external APIs, databases, etc.

### Settings Management

The application uses Pydantic Settings for configuration management. See `config/settings.py` for the configuration structure.

## 🏗️ Architecture

### Service Layer Pattern

The template follows a service layer pattern:

- **Controllers (main.py)** - Handle HTTP requests and responses
- **Services** - Contain business logic and external API calls
- **Models** - Define data structures and validation
- **Utils** - Common utility functions

### Key Components

- **Lifespan Management** - Proper startup and shutdown handling
- **Error Handling** - Comprehensive error handling with logging
- **Health Checks** - Built-in health check endpoints
- **Concurrency Control** - Semaphore-based concurrency limiting
- **HTTP Client Management** - Proper async HTTP client lifecycle

## 🧪 Testing

Run the test suite:

#### Local Testing
```bash
# Run all tests
uv run pytest

# Run with coverage
uv run pytest --cov=. --cov-report=html

# Run specific test file
uv run pytest tests/test_main.py -v
```

#### Docker Testing (Recommended)
```bash
# Run comprehensive test suite in Docker
make docker-test-all

# Run tests with HTML coverage report
make docker-test-coverage

# Run only unit tests using app-dev container
make docker-test

# Run only code quality checks using app-dev container
make docker-lint
```

## 🔥 Development with Docker Compose Watch

Docker Compose watch enables automatic file synchronization and container rebuilding during development. This provides a seamless development experience without manual container restarts.

### Quick Start with Watch

```bash
# Start development with watch (recommended for development)
make docker-dev-watch

# Or use the direct command
docker compose --profile dev up --watch

# Or use the convenience script
./scripts/dev-watch.sh
```

### How Watch Works

The watch configuration provides three types of automatic updates:

1. **File Sync** - Python source files are automatically synced to the container
   - Changes in `.py`, `.json`, `.yaml` files trigger immediate sync
   - FastAPI's `--reload` flag detects changes and restarts the server
   - No container rebuild needed for code changes

2. **Container Rebuild** - Dependency changes trigger full rebuilds
   - Changes to `pyproject.toml` or `uv.lock` rebuild the container
   - Ensures new dependencies are properly installed

3. **Smart Ignoring** - Common files are ignored to avoid unnecessary syncs
   - Git files, cache directories, logs, and temporary files
   - Optimizes performance by only watching relevant files

### Watch vs Regular Development

| Feature | Regular Docker Dev | Docker Compose Watch |
|---------|-------------------|---------------------|
| Code changes | Manual container restart | Automatic sync + reload |
| Dependency changes | Manual rebuild | Automatic rebuild |
| Performance | Slower iteration | Fast iteration |
| Setup complexity | Simple | Minimal extra setup |

### Watch Configuration Details

The watch configuration in `docker-compose.yaml`:

```yaml
develop:
  watch:
    # Sync source code changes
    - action: sync
      path: ./
      target: /app
      ignore:
        - .git/
        - __pycache__/
        - .pytest_cache/
        # ... other ignored patterns
    
    # Rebuild on dependency changes
    - action: rebuild
      path: ./pyproject.toml
    - action: rebuild
      path: ./uv.lock
```

### Test Structure

- **Unit Tests** - Test individual components in isolation
- **Integration Tests** - Test component interactions
- **API Tests** - Test HTTP endpoints
- **Service Tests** - Test business logic layer

## 🔍 Code Quality

### Linting and Formatting

```bash
# Format code with Black
uv run black .

# Lint with Flake8
uv run flake8

# Type checking with MyPy
uv run mypy .
```

### Pre-commit Setup

For consistent code quality, consider setting up pre-commit hooks:

```bash
pip install pre-commit
pre-commit install
```

## 📊 Monitoring and Observability

### Health Checks

- `GET /health` - Application health status
- `GET /` - API information and available endpoints

### Logging

The application uses Python's built-in logging with structured log formatting. Logs are written to:
- Console (stdout) - Docker best practice
- Use `docker logs <container_name>` to view logs

## 🚀 Deployment

### Docker Deployment

The included Dockerfile and docker-compose.yaml provide production-ready containerization (use `docker compose` command):

- Multi-stage builds for smaller images
- Non-root user for security
- Health checks
- Proper signal handling

### Environment-Specific Configuration

Use different `.env` files for different environments:

- `.env.development`
- `.env.staging`
- `.env.production`

## 🔐 Security Considerations

- Environment variables for secrets
- Non-root Docker user
- CORS configuration
- Input validation with Pydantic
- Error message sanitization

## 📝 API Documentation

FastAPI automatically generates interactive API documentation:

- **Swagger UI** - `http://localhost:8000/docs`
- **ReDoc** - `http://localhost:8000/redoc`
- **OpenAPI JSON** - `http://localhost:8000/openapi.json`

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new functionality
5. Ensure all tests pass
6. Submit a pull request

## 📄 License

This template is released under the MIT License. See LICENSE file for details.

## 🆘 Support

For questions and support:

1. Check the documentation
2. Search existing issues
3. Create a new issue with detailed information

## 🔄 Customization

To customize this template for your specific use case:

1. **Update configuration** - Modify `config/settings.py`
2. **Add models** - Create new Pydantic models in `models/`
3. **Implement services** - Add business logic in `services/`
4. **Create endpoints** - Add new API endpoints in `main.py`
5. **Add tests** - Write tests for new functionality
6. **Update documentation** - Keep README and API docs current

## 🏷️ Version History

- **1.0.0** - Initial template with core features
- **Future** - Planned features:
  - Database integration examples
  - Authentication middleware
  - Caching layer
  - Message queue integration
  - Monitoring and metrics 