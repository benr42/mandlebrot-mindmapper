#!/bin/bash

# Development script for Mandlebrot application
# This script starts all services for local development

echo "🚀 Starting Mandlebrot Development Environment"
echo "=============================================="

# Function to check if a port is in use
check_port() {
    if lsof -Pi :$1 -sTCP:LISTEN -t >/dev/null ; then
        echo "⚠️  Port $1 is already in use"
        return 1
    else
        return 0
    fi
}

# Function to start service in background
start_service() {
    local service_name=$1
    local port=$2
    local command=$3
    
    echo "Starting $service_name on port $port..."
    if check_port $port; then
        $command &
        echo "✅ $service_name started (PID: $!)"
    else
        echo "❌ Failed to start $service_name - port $port is busy"
    fi
}

# Create .env files if they don't exist
if [ ! -f "backend/nodejs/.env" ]; then
    echo "Creating Node.js .env file..."
    cat > backend/nodejs/.env << EOF
NODE_ENV=development
PORT=3001
FRONTEND_URL=http://localhost:3000
EOF
fi

if [ ! -f "backend/python/.env" ]; then
    echo "Creating Python .env file..."
    cat > backend/python/.env << EOF
DEBUG=true
PORT=8000
FRONTEND_URL=http://localhost:3000
EOF
fi

# Install dependencies if needed
echo "📦 Checking dependencies..."

# Frontend dependencies
if [ ! -d "frontend/node_modules" ]; then
    echo "Installing frontend dependencies..."
    cd frontend && npm install && cd ..
fi

# Node.js backend dependencies
if [ ! -d "backend/nodejs/node_modules" ]; then
    echo "Installing Node.js backend dependencies..."
    cd backend/nodejs && npm install && cd ../..
fi

# Python backend dependencies
if [ ! -d "backend/python/venv" ]; then
    echo "Creating Python virtual environment..."
    cd backend/python
    python3 -m venv venv
    source venv/bin/activate
    pip install -r requirements.txt
    cd ../..
fi

echo ""
echo "🌐 Starting services..."
echo "======================"

# Start Python backend
cd backend/python
source venv/bin/activate
start_service "Python Backend" 8000 "python src/main.py"
cd ../..

# Start Node.js backend
cd backend/nodejs
start_service "Node.js Backend" 3001 "npm run dev"
cd ../..

# Start React frontend
cd frontend
start_service "React Frontend" 3000 "npm start"
cd ..

echo ""
echo "🎉 All services started!"
echo "======================="
echo "Frontend:     http://localhost:3000"
echo "Node.js API:  http://localhost:3001"
echo "Python API:   http://localhost:8000"
echo ""
echo "Health checks:"
echo "- Node.js:    http://localhost:3001/health"
echo "- Python:     http://localhost:8000/health"
echo ""
echo "Press Ctrl+C to stop all services"

# Wait for user to stop
wait 