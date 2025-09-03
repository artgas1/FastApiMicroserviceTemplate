# Multi-stage Dockerfile for FastAPI microservice template
# Stage 1: Base image with system dependencies
FROM python:3.11-slim AS base

# Set working directory
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    gcc \
    curl \
    git \
    && rm -rf /var/lib/apt/lists/*

# Install uv
RUN pip install uv

# Create a non-root user
RUN groupadd -r appuser && useradd -r -g appuser -m -d /home/appuser appuser

# Set ownership of app directory
RUN chown -R appuser:appuser /app /home/appuser

# Copy project files
COPY pyproject.toml uv.lock* ./
RUN chown -R appuser:appuser /app

# Switch to non-root user for dependency installation
USER appuser

# Stage 2: Development image with all dependencies including dev tools
FROM base AS development

# Install all dependencies including dev dependencies
RUN uv sync --frozen --no-cache

# Copy application code
COPY --chown=appuser:appuser . .

# Ensure UV_PROJECT_ENVIRONMENT is set so uv commands work properly
ENV UV_PROJECT_ENVIRONMENT=/app/.venv

# Default command for development (can be overridden)
CMD ["uv", "run", "python", "-m", "app.main"]

# Stage 3: Production image with only runtime dependencies
FROM base AS production

# Install only production dependencies
RUN uv sync --frozen --no-cache --no-dev

# Copy application code
COPY --chown=appuser:appuser . .

# Ensure UV_PROJECT_ENVIRONMENT is set so uv commands work properly
ENV UV_PROJECT_ENVIRONMENT=/app/.venv

# Health check
HEALTHCHECK --interval=30s --timeout=30s --start-period=5s --retries=3 \
    CMD curl -f http://localhost:8000/health || exit 1

# Expose port
EXPOSE 8000

# Run the application
CMD ["uv", "run", "python", "-m", "app.main"] 