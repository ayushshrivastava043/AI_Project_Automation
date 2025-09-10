#!/bin/bash

echo "🚀 Launching Personal AI Command Center..."
echo "=========================================="

# Check if we're in the right directory
if [ ! -f "personal_ai_portal.py" ]; then
    echo "❌ Please run this script from the AI_Portal directory"
    exit 1
fi

# Check if virtual environment exists
if [ ! -d "venv" ]; then
    echo "⚠️  Virtual environment not found. Creating one..."
    python3 -m venv venv
    source venv/bin/activate
    pip install flask flask-cors flask-socketio requests
else
    echo "✅ Virtual environment found"
    source venv/bin/activate
fi

# Check if required packages are installed
echo "📦 Checking dependencies..."
python3 -c "import flask, flask_cors, flask_socketio, requests" 2>/dev/null
if [ $? -ne 0 ]; then
    echo "📥 Installing required packages..."
    pip install flask flask-cors flask-socketio requests
fi

echo ""
echo "🎯 Starting Personal AI Command Center..."
echo "🌐 Portal will be available at: http://localhost:3030"
echo "🔑 Health check: http://localhost:3030/api/health"
echo "🎨 Available themes: Space, Ocean, Forest, Sky"
echo "🔗 Integrated services: All your AI projects"
echo ""
echo "✨ Features:"
echo "   - Unified AI workspace"
echo "   - Multiple themes"
echo "   - Service integration"
echo "   - Real-time communication"
echo "   - Mobile responsive"
echo ""
echo "Press Ctrl+C to stop"
echo ""

# Start the portal
python3 personal_ai_portal.py

