#!/bin/bash
# deploy.sh

PORT=${1:-8080}

echo "🚀 Starting Docker Deployment..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Cleanup
echo "📦 Cleaning up old container..."
docker stop my-container 2>/dev/null
docker rm my-container 2>/dev/null

# Build
echo "🔨 Building Docker image..."
docker build -t my-web-app .

# Run
echo "🏃 Running container on port $PORT..."
docker run -d -p ${PORT}:80 --name my-container2 my-web-app

# Verify
if docker ps | grep -q my-container; then
    echo -e "✅ Container started successfully!"
    echo -e "🌐 Application available at: http://localhost:$PORT"
    
    # Open in browser
    if command -v xdg-open &> /dev/null; then
        xdg-open "http://localhost:$PORT"
    elif command -v open &> /dev/null; then
        open "http://localhost:$PORT"
    fi
else
    echo -e "❌ Container failed to start. Check logs:"
    docker logs my-container
fi