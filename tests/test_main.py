#!/usr/bin/env python3
"""
Tests for the main FastAPI application endpoints.
"""
import pytest
from fastapi.testclient import TestClient
from httpx import AsyncClient


def test_root_endpoint(client: TestClient):
    """Test the root endpoint returns API information"""
    response = client.get("/")
    assert response.status_code == 200

    data = response.json()
    assert data["success"] is True
    assert data["message"] == "FastAPI Microservice Template"
    assert data["version"] == "1.0.0"
    assert "endpoints" in data


def test_health_endpoint(client: TestClient):
    """Test the health check endpoint"""
    response = client.get("/health")
    assert response.status_code == 200

    data = response.json()
    assert data["success"] is True
    assert data["status"] in ["healthy", "unhealthy"]
    assert data["service"] == "FastAPI Microservice Template"


@pytest.mark.asyncio
async def test_async_health_endpoint(async_client: AsyncClient):
    """Test the health endpoint using async client"""
    response = await async_client.get("/health")
    assert response.status_code == 200

    data = response.json()
    assert data["success"] is True
    assert data["status"] in ["healthy", "unhealthy"]
