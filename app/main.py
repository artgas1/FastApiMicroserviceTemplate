#!/usr/bin/env python3
from contextlib import asynccontextmanager
from typing import AsyncGenerator
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
import logging

# Import local modules
from app.config.settings import settings
from app.models import (
    # Response models
    HealthCheckResponse,
    ApiInfoResponse,
)

# Configure logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)


@asynccontextmanager
async def lifespan(app: FastAPI) -> AsyncGenerator[None, None]:
    # Startup
    logger.info("Starting up Microservice")
    yield
    # Shutdown
    logger.info("Shutting down Microservice")


app = FastAPI(
    title="FastAPI Microservice Template",
    description="A template for FastAPI microservices with best practices",
    version="1.0.0",
    lifespan=lifespan,
)

# Add CORS middleware
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # Allows all origins
    allow_credentials=True,
    allow_methods=["*"],  # Allows all methods
    allow_headers=["*"],  # Allows all headers
)


@app.get("/")
async def root() -> ApiInfoResponse:
    """Root endpoint with API information"""
    return ApiInfoResponse(
        success=True,
        message="FastAPI Microservice Template",
        version="1.0.0",
        endpoints={"docs": "/docs", "health": "/health"},
    )


@app.get("/health")
async def health_check() -> HealthCheckResponse:
    """Health check endpoint"""
    try:
        # Add service health checks here as needed
        # - Database connectivity
        # - External service availability
        # - Memory/CPU usage

        return HealthCheckResponse(
            success=True,
            status="healthy",
            service="FastAPI Microservice Template",
            details={},
        )
    except Exception as e:
        logger.error(f"Health check failed: {str(e)}")
        return HealthCheckResponse(
            success=False,
            status="unhealthy",
            service="FastAPI Microservice Template",
            error=str(e),
        )


def main() -> None:
    """Main entry point for the application"""
    import uvicorn

    uvicorn.run(app, host="0.0.0.0", port=settings.port)


if __name__ == "__main__":
    main()
