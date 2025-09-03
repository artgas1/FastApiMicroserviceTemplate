#!/usr/bin/env python3
"""
Base models and shared data structures for the FastAPI Microservice Template.
"""
from pydantic import BaseModel as PydanticBaseModel
from typing import Optional


class BaseModel(PydanticBaseModel):
    """Enhanced base model with common configuration"""

    class Config:
        extra = "allow"
        use_enum_values = True
        validate_assignment = True


class BaseResponse(BaseModel):
    """Base response model for all API responses"""

    success: bool
    error: Optional[str] = None
    message: Optional[str] = None
