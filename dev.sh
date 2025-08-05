#!/bin/bash

echo "🚀 Starting AI Chatbot Development Environment"
echo "📋 Running health checks..."

# First, make sure Docker is running
if ! docker info >/dev/null 2>&1; then
  echo "❌ Docker is not running. Please start Docker and try again."
  exit 1
fi

# Create necessary directories for images if they don't exist
mkdir -p ./ai_chatbot/static/img

# Check if image files exist, if not, create placeholders
if [ ! -f ./ai_chatbot/static/img/bot-avatar.png ]; then
  echo "🤖 Creating placeholder bot avatar..."
  echo "Placeholder" > ./ai_chatbot/static/img/bot-avatar.png
fi

if [ ! -f ./ai_chatbot/static/img/user-avatar.png ]; then
  echo "👤 Creating placeholder user avatar..."
  echo "Placeholder" > ./ai_chatbot/static/img/user-avatar.png
fi

# Navigate to Docker directory and start the services
cd "$(dirname "$0")/ai_docker"

echo "🔄 Starting services with Docker Compose..."
echo "⚙️  This will start:"
echo "   - Flask Backend: http://localhost:5000"
echo "   - Next.js Frontend: http://localhost:4000"
echo "   - MongoDB: localhost:27040"
echo ""
echo "⚠️  NOTE: You can access the backend API directly at http://localhost:5000"
echo "⚠️  NOTE: Frontend communicates with backend at http://localhost:5000"
echo ""

# Clean up any existing containers to avoid conflicts
docker-compose down

# Start the services with detailed logging
docker-compose up --build

# Handle exit properly
trap 'docker-compose down; exit 0' INT TERM
