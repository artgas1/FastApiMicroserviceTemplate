#!/usr/bin/env python3
from pydantic import Field
from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    """Application configuration with required environment variables"""

    model_config = SettingsConfigDict(case_sensitive=False, extra="ignore")

    # Required environment variables - no defaults
    # example_api_key: str = Field(
    #     ..., description="External API key - REQUIRED", min_length=1
    # )

    # Optional environment variables with defaults
    port: int = Field(default=8000, description="Server port")
    log_level: str = Field(default="INFO", description="Logging level")

    # Service-specific settings
    service_name: str = Field(
        default="fastapi-microservice-template", description="Service name"
    )
    service_version: str = Field(default="1.0.0", description="Service version")

    # External service configurations
    # external_service_base_url: str = Field(
    #     default="https://api.example.com", description="External service base URL"
    # )
    # timeout_seconds: int = Field(default=30, description="HTTP request timeout")
    # concurrency_limit: int = Field(default=10, description="Concurrent request limit")


# Global settings instance - will raise ValidationError if required env vars are missing
try:
    settings = Settings()  # type: ignore
except Exception as e:
    print(f"❌ Configuration Error: {e}")
    print("💡 Make sure to set the following required environment variables:")
    # print("   - EXAMPLE_API_KEY")
    raise SystemExit(1) from e
