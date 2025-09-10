#!/bin/bash

echo "🚀 Launching Personal AI Command Center v2..."
echo "=============================================="
echo "🎨 Integrated with your website's space theme"
echo ""

# Check if we're in the right directory
if [ ! -f "personal_ai_portal_v2.py" ]; then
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
echo "🎯 Starting Personal AI Command Center v2..."
echo "🌐 Portal will be available at: http://localhost:3030"
echo "🔑 Health check: http://localhost:3030/api/health"
echo "🎨 Design: Your website's space theme integrated"
echo "🔗 Integrated services: All your AI projects"
echo ""
echo "✨ Features:"
echo "   - Space theme with cosmic elements"
echo "   - Orbitron & Poppins fonts"
echo "   - Glassmorphism effects"
echo "   - Smooth animations"
echo "   - Mobile responsive"
echo ""
echo "Press Ctrl+C to stop"
echo ""

# Start the portal
python3 personal_ai_portal_v2.py

