#!/bin/bash

echo "🚀 Launching Personal AI Command Center - EXACT TEMPLATE..."
echo "=========================================================="
echo "🎨 EXACT match to your website's design system"
echo ""

# Check if we're in the right directory
if [ ! -f "personal_ai_portal_exact.py" ]; then
    echo "❌ Please run this script from the AI_Portal directory"
    exit 1
fi

# Check if virtual environment exists
if [ ! -d "venv" ]; then
    echo "⚠️  Virtual environment not found. Creating one..."
    python3 -m venv venv
    source venv/bin/activate
    pip install flask flask-cors requests
else
    echo "✅ Virtual environment found"
    source venv/bin/activate
fi

# Check if required packages are installed
echo "📦 Checking dependencies..."
python3 -c "import flask, flask_cors, requests" 2>/dev/null
if [ $? -ne 0 ]; then
    echo "📥 Installing required packages..."
    pip install flask flask-cors requests
fi

echo ""
echo "🎯 Starting Personal AI Command Center - EXACT TEMPLATE..."
echo "🌐 Portal will be available at: http://localhost:3030"
echo "🔑 Health check: http://localhost:3030/api/health"
echo "🎨 Design: EXACT match to your website"
echo "🔗 Integrated services: All your AI projects"
echo ""
echo "✨ EXACT FEATURES:"
echo "   - 🌍 Same planet system (Earth, Jupiter, Saturn)"
echo "   - 🌙 Same moon positioning and interactions"
echo "   - 🎨 Same colors (#00ffee accent)"
echo "   - 🔤 Same fonts (Orbitron + Poppins)"
echo "   - ✨ Same glassmorphism effects"
echo "   - 🚀 Same animations and hover effects"
echo "   - 📱 Same responsive design"
echo "   - 🎯 Same CSS variables and styling"
echo ""
echo "Press Ctrl+C to stop"
echo ""

# Start the portal
python3 personal_ai_portal_exact.py

