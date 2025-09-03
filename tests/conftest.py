#!/usr/bin/env python3
"""
Pytest configuration and fixtures for the FastAPI microservice template.
"""
import pytest
from fastapi.testclient import TestClient
from httpx import AsyncClient, ASGITransport
from typing import AsyncGenerator

from app.main import app


@pytest.fixture
def client() -> TestClient:
    """Create a test client for the FastAPI app"""
    return TestClient(app)


@pytest.fixture
async def async_client() -> AsyncGenerator[AsyncClient, None]:
    """Create an async test client for the FastAPI app"""
    async with AsyncClient(
        transport=ASGITransport(app=app), base_url="http://test"
    ) as ac:
        yield ac


# Add additional fixtures here as needed
# Example:
# @pytest.fixture
# def mock_database():
#     """Mock database connection for testing"""
#     pass
