#!/usr/bin/env python3
"""
FastAPI Microservice Template Models Package

This package contains all the Pydantic models used throughout the application,
organized by functionality:

- base: Common base models and shared data structures
- requests: All API request models (add imports as needed)
- responses: All API response models

For backwards compatibility, all models are available through direct imports.
"""

# Base models
from .base import (
    BaseResponse,
    BaseModel,
)

# Request models
# from .requests import (
#     # Add request model imports here as they are created
#     # UserCreateRequest,
# )

# Response models
from .responses import (
    HealthCheckResponse,
    ApiInfoResponse,
)

# All models that should be available for import
__all__ = [
    # Base models
    "BaseResponse",
    "BaseModel",
    # Request models
    # Add request model exports here as they are created
    # "UserCreateRequest",
    # Response models
    "HealthCheckResponse",
    "ApiInfoResponse",
]
