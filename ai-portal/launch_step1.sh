#!/bin/bash

echo "🚀 STEP 1: Launching Website Clone"
echo "=================================="
echo ""

# Check if the file exists
if [ ! -f "website_clone.py" ]; then
    echo "❌ Error: website_clone.py not found!"
    echo "   Make sure you're in the correct directory: AI_Portal - AI project management portal"
    exit 1
fi

echo "✅ Website clone file found: website_clone.py"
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
pip install flask flask-cors --quiet

echo "✅ Dependencies installed"
echo ""

# Launch the website clone
echo "🚀 Starting Website Clone - Step 1..."
echo "   This is an EXACT copy of your website UI/UX"
echo ""
echo "📋 STEP 1 FEATURES:"
echo "   ✅ Exact website HTML structure cloned"
echo "   ✅ All CSS styles copied"
echo "   ✅ JavaScript functionality preserved"
echo "   ✅ Responsive design maintained"
echo "   ✅ Theme toggle working"
echo "   ✅ Chatbot widget included"
echo "   ✅ Service integration ready"
echo ""
echo "🌐 Website will be available at: http://localhost:3030"
echo "🔑 Health check: http://localhost:3030/api/health"
echo ""
echo "Press Ctrl+C to stop"
echo ""

# Start the website clone
python3 website_clone.py

