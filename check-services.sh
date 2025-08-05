#!/bin/bash

echo "🔍 Checking AI Chatbot Services..."

# Check backend API
echo "🧪 Testing Flask Backend..."
if curl -s "http://localhost:5000/api/v1/health" | grep -q "ok"; then
  echo "✅ Flask Backend is up and running at http://localhost:5000"
else
  echo "❌ Flask Backend is not responding at http://localhost:5000"
fi

# Check MongoDB connection through the backend
echo "🧪 Testing MongoDB connection..."
if docker exec ai_docker-mongodb-1 mongosh --quiet --eval "db.adminCommand('ping')" | grep -q "ok"; then
  echo "✅ MongoDB is connected and responding"
else
  echo "❌ MongoDB is not responding"
fi

# Check NextJS frontend
echo "🧪 Testing Next.js Frontend..."
if curl -s -I "http://localhost:4000" | grep -q "200 OK"; then
  echo "✅ Next.js Frontend is up and running at http://localhost:4000"
else
  echo "❌ Next.js Frontend is not responding at http://localhost:4000"
fi

echo ""
echo "📝 Development Notes:"
echo "1. Backend API endpoints are accessible at http://localhost:5000/api/v1/..."
echo "2. Frontend is running at http://localhost:4000"
echo "3. MongoDB is available at localhost:27040"
echo "4. To restart services, use: ./dev.sh"
echo ""
