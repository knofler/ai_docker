#!/bin/bash

# Define environment variables with defaults
MODE=${1:-dev}
REBUILD=${2:-false}

echo "🚀 Starting AI Chatbot and SPA application with MongoDB..."
echo "🔧 This will start the following services:"
echo "   - AI Chatbot Backend (Python Flask with RAG & MCP): http://localhost:5000"
echo "   - AI SPA Frontend (Next.js): http://localhost:4000"
echo "   - MongoDB Vector Database: localhost:27040"
echo ""

if [ "$MODE" = "prod" ]; then
    echo "🏭 Running in PRODUCTION mode"
    BUILD_ARG="--build-arg NODE_ENV=production"
    TARGET_ARG="--target production"
else
    echo "🛠️ Running in DEVELOPMENT mode with hot-reloading"
    BUILD_ARG="--build-arg NODE_ENV=development"
    TARGET_ARG="--target development"
fi

echo "ℹ️  Press Ctrl+C to stop all services"
echo ""

cd "$(dirname "$0")"

# Navigate to the docker directory and start all services
cd ai_docker

# Build command with conditional rebuild flag
if [ "$REBUILD" = "true" ]; then
    echo "🔄 Rebuilding all containers..."
    docker-compose build --no-cache $BUILD_ARG
fi

# Start services
docker-compose up $([[ "$REBUILD" = "true" ]] && echo "--build")

# Exit gracefully
trap 'docker-compose down; exit 0' INT TERM
