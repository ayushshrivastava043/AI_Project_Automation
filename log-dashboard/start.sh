#!/bin/bash

echo "🚀 Starting Futuristic Log Dashboard..."
echo "======================================"

# Check if we're in the right directory
if [ ! -f "package.json" ]; then
    echo "❌ Please run this script from the futuristic_log_dashboard directory"
    exit 1
fi

# Check if setup has been run
if [ ! -d "node_modules" ]; then
    echo "⚠️  Setup not completed. Running setup first..."
    ./setup.sh
fi

# Check if virtual environment exists
if [ ! -d "backend/venv" ]; then
    echo "⚠️  Virtual environment not found. Running setup first..."
    ./setup.sh
fi

# Function to cleanup background processes
cleanup() {
    echo ""
    echo "🛑 Stopping services..."
    kill $BACKEND_PID $FRONTEND_PID 2>/dev/null
    exit 0
}

# Set up signal handlers
trap cleanup SIGINT SIGTERM

# Start backend with virtual environment
echo "🐍 Starting backend server..."
cd backend
source venv/bin/activate
python3 app.py &
BACKEND_PID=$!
cd ..

# Wait a moment for backend to start
sleep 3

# Check if backend started successfully
if ! kill -0 $BACKEND_PID 2>/dev/null; then
    echo "❌ Backend failed to start"
    exit 1
fi

echo "✅ Backend started (PID: $BACKEND_PID)"

# Start frontend
echo "⚛️  Starting frontend server..."
npm start &
FRONTEND_PID=$!

# Wait a moment for frontend to start
sleep 5

# Check if frontend started successfully
if ! kill -0 $FRONTEND_PID 2>/dev/null; then
    echo "❌ Frontend failed to start"
    kill $BACKEND_PID 2>/dev/null
    exit 1
fi

echo "✅ Frontend started (PID: $FRONTEND_PID)"

echo ""
echo "🎉 Futuristic Log Dashboard is running!"
echo "======================================"
echo ""
echo "🌐 Frontend: http://localhost:3000"
echo "🔧 Backend:  http://localhost:5002"
echo ""
echo "📊 Make sure your chatbot services are running:"
echo "   Chatbot API: http://localhost:8080"
echo "   Web Interface: http://localhost:5001"
echo ""
echo "Press Ctrl+C to stop all services"
echo ""

# Wait for user to stop
wait 