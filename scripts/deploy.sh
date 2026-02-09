#!/bin/bash
set -e

# Deployment script for production
# Usage: ./scripts/deploy.sh [environment] [tag]

ENVIRONMENT=${1:-production}
TAG=${2:-latest}
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

echo "🚀 Starting deployment..."
echo "Environment: $ENVIRONMENT"
echo "Tag: $TAG"
echo ""

# Load environment variables
if [ -f "$PROJECT_ROOT/.env.$ENVIRONMENT" ]; then
    echo "📋 Loading environment variables from .env.$ENVIRONMENT"
    export $(cat "$PROJECT_ROOT/.env.$ENVIRONMENT" | grep -v '^#' | xargs)
else
    echo "⚠️  Warning: .env.$ENVIRONMENT not found, using defaults"
fi

# Check if Docker Hub username is set
if [ -z "$DOCKER_HUB_USERNAME" ]; then
    echo "❌ Error: DOCKER_HUB_USERNAME not set"
    echo "Please set it in .env.$ENVIRONMENT or export it:"
    echo "export DOCKER_HUB_USERNAME=your-username"
    exit 1
fi

echo "🐳 Docker Hub Username: $DOCKER_HUB_USERNAME"
echo ""

# Pull latest images
echo "📥 Pulling images from Docker Hub..."
docker pull "$DOCKER_HUB_USERNAME/taskflow-backend:$TAG"
docker pull "$DOCKER_HUB_USERNAME/taskflow-frontend:$TAG"
echo "✅ Images pulled successfully"
echo ""

# Stop existing containers
echo "🛑 Stopping existing containers..."
docker-compose -f "$PROJECT_ROOT/docker-compose.prod.yml" down || true
echo "✅ Containers stopped"
echo ""

# Start new containers
echo "🚀 Starting new containers..."
TAG=$TAG docker-compose -f "$PROJECT_ROOT/docker-compose.prod.yml" up -d
echo "✅ Containers started"
echo ""

# Wait for services to be healthy
echo "⏳ Waiting for services to be healthy..."
sleep 10

# Check backend health
if curl -f http://localhost:8000/health > /dev/null 2>&1; then
    echo "✅ Backend is healthy"
else
    echo "⚠️  Backend health check failed"
fi

# Check frontend
if curl -f http://localhost:3000 > /dev/null 2>&1; then
    echo "✅ Frontend is healthy"
else
    echo "⚠️  Frontend health check failed"
fi

echo ""
echo "🎉 Deployment complete!"
echo ""
echo "Services:"
echo "  - Backend:  http://localhost:8000"
echo "  - Frontend: http://localhost:3000"
echo ""
echo "To view logs:"
echo "  docker-compose -f docker-compose.prod.yml logs -f"
echo ""
echo "To stop services:"
echo "  docker-compose -f docker-compose.prod.yml down"
