#!/bin/bash

# Development script with Docker Compose watch
# This script starts the FastAPI microservice in development mode with automatic reloading

set -e

echo "🚀 Starting FastAPI Microservice Template in development mode with watch..."
echo "📝 Files will be watched for changes and automatically synced"
echo "🔄 Dependencies changes will trigger rebuilds"
echo ""

# Check if .env file exists
if [ ! -f .env ]; then
    echo "⚠️  Warning: .env file not found. Creating a basic one..."
    cat > .env << EOF
PORT=8000
LOG_LEVEL=DEBUG
SERVICE_NAME=fastapi-microservice-template
SERVICE_VERSION=1.0.0
EOF
    echo "✅ Created basic .env file. You may want to customize it."
    echo ""
fi

# Start the development service with watch
echo "🔍 Starting with Docker Compose watch..."
echo "Press Ctrl+C to stop"
echo ""

docker compose --profile dev up --watch

echo ""
echo "👋 Development server stopped" 