#!/bin/bash

echo "🚀 LAUNCHING PERSONAL AI COMMAND CENTER - REAL PORTAL"
echo "=================================================="
echo ""

# Check if the portal file exists
if [ ! -f "personal_ai_portal_real.py" ]; then
    echo "❌ Error: personal_ai_portal_real.py not found!"
    echo "   Make sure you're in the correct directory: AI_Portal - AI project management portal"
    exit 1
fi

echo "✅ Portal file found: personal_ai_portal_real.py"
echo ""

# Check if virtual environment exists, create if not
if [ ! -d "venv" ]; then
    echo "🔧 Creating virtual environment..."
    python3 -m venv venv
    echo "✅ Virtual environment created"
else
    echo "✅ Virtual environment already exists"
fi

echo ""

# Activate virtual environment and install dependencies
echo "📦 Installing/updating dependencies..."
source venv/bin/activate
pip install flask flask-cors requests --quiet

echo "✅ Dependencies installed"
echo ""

# Check if port 3030 is available
echo "🔍 Checking port availability..."
if lsof -Pi :3030 -sTCP:LISTEN -t >/dev/null ; then
    echo "⚠️  Port 3030 is already in use"
    echo "   The portal will try to use an alternative port"
else
    echo "✅ Port 3030 is available"
fi

echo ""

# Launch the REAL PORTAL
echo "🚀 Starting Personal AI Command Center - REAL PORTAL..."
echo "   This is NOT a website copy - this is a REAL PORTAL!"
echo ""
echo "✨ PORTAL FEATURES:"
echo "   - 🌟 Portal-style background with animated stars"
echo "   - 🌍 Real planet images from your assets"
echo "   - 🎯 Interactive planet cards with stats"
echo "   - ⚡ Command center with hover effects"
echo "   - 🚀 Portal sidebar with quick actions"
echo "   - ✨ Animated portal scanning effects"
echo "   - 📱 Responsive portal design"
echo "   - 🎨 Portal-specific UI/UX patterns"
echo ""
echo "🌐 Portal will be available at: http://localhost:3030"
echo "🔑 Health check: http://localhost:3030/api/health"
echo ""
echo "Press Ctrl+C to stop the portal"
echo ""

# Start the portal
python3 personal_ai_portal_real.py

