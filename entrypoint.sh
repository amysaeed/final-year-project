#!/bin/bash
set -e

echo "🚀 Starting AWS Game Hub on port 80..."

# Function to clean up on exit
cleanup() {
    echo "🛑 Stopping Nginx..."
    nginx -s quit
    exit 0
}

# Trap SIGTERM and SIGINT
trap cleanup SIGTERM SIGINT

# Start Nginx in the background
nginx -g "daemon off;" &
NGINX_PID=$!

# Wait for Nginx to start
sleep 2

# Check if Nginx is running
if ps -p $NGINX_PID > /dev/null; then
    echo "✅ Nginx started successfully (PID: $NGINX_PID)"
    
    # Display game hub info
    echo "🎮 Available Games:"
    echo "   1. Click the Target - /click.html"
    echo "   2. Space Defender - /space.html"
    echo "   3. Jumpy Bird - /bird.html"
    echo "   4. Maze Runner 3D - /mazerunner.html"
    echo "   5. Snake Game - /snake.html"
    echo "   6. Game Hub - /index.html"
    
    echo ""
    echo "🌐 Game Hub is now running!"
    echo "📡 Access it at: http://localhost:80"
    echo ""
    echo "📊 Health check: http://localhost:80/health"
    echo "📈 Stats endpoint: http://localhost:80/api/stats"
    echo ""
    echo "Press Ctrl+C to stop the server"
else
    echo "❌ Failed to start Nginx"
    exit 1
fi

# Keep the container running
wait $NGINX_PID