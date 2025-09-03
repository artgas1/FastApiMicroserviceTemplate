#!/usr/bin/env python3
"""
Response models for the FastAPI Microservice Template.
"""
from typing import Optional, Dict, Any
from .base import BaseResponse


class HealthCheckResponse(BaseResponse):
    """Health check response model"""

    status: str
    service: str
    details: Optional[Dict[str, Any]] = None

    model_config = {
        "json_schema_extra": {
            "example": {
                "success": True,
                "status": "healthy",
                "service": "FastAPI Microservice Template",
                "details": {"uptime": "1d 2h 3m", "database": "connected"},
            }
        }
    }


class ApiInfoResponse(BaseResponse):
    """Response model for root API information endpoint"""

    version: str
    endpoints: Dict[str, str]

    model_config = {
        "json_schema_extra": {
            "example": {
                "success": True,
                "message": "FastAPI Microservice Template",
                "version": "1.0.0",
                "endpoints": {
                    "docs": "/docs",
                    "health": "/health",
                },
            }
        }
    }
