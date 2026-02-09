#!/bin/bash
set -e

# Rollback script
# Usage: ./scripts/rollback.sh [tag]

TAG=${1:-latest}
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

echo "⏮️  Rolling back to tag: $TAG"
echo ""

# Load environment variables
if [ -f "$PROJECT_ROOT/.env.production" ]; then
    export $(cat "$PROJECT_ROOT/.env.production" | grep -v '^#' | xargs)
fi

if [ -z "$DOCKER_HUB_USERNAME" ]; then
    echo "❌ Error: DOCKER_HUB_USERNAME not set"
    exit 1
fi

echo "📥 Pulling version $TAG from Docker Hub..."
docker pull "$DOCKER_HUB_USERNAME/taskflow-backend:$TAG"
docker pull "$DOCKER_HUB_USERNAME/taskflow-frontend:$TAG"

echo "🛑 Stopping current containers..."
docker-compose -f "$PROJECT_ROOT/docker-compose.prod.yml" down

echo "🚀 Starting containers with tag $TAG..."
TAG=$TAG docker-compose -f "$PROJECT_ROOT/docker-compose.prod.yml" up -d

echo "✅ Rollback complete!"
echo ""
echo "Services are now running version: $TAG"
