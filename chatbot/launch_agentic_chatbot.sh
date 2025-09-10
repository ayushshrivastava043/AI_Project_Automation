#!/bin/bash
# 🚀 Launch Script for Agentic Chatbot
# Transforms your reactive chatbot into an autonomous agent

echo "🤖 AGENTIC CHATBOT LAUNCHER"
echo "================================"
echo ""

# Check if we're in the right directory
if [ ! -f "core_system - main chatbot logic and services/agentic_chatbot.py" ]; then
    echo "❌ Error: Please run this script from the Chatbot directory"
    echo "   Current directory: $(pwd)"
    echo "   Expected: Chatbot/"
    exit 1
fi

echo "📍 Current directory: $(pwd)"
echo "✅ Found agentic chatbot files"
echo ""

# Check Python version
PYTHON_VERSION=$(python3 --version 2>&1)
echo "🐍 Python version: $PYTHON_VERSION"

# Check if virtual environment exists
if [ -d "venv - Python virtual environment" ]; then
    echo "🔧 Found existing virtual environment"
    echo "   Activating virtual environment..."
    source "venv - Python virtual environment/bin/activate"
    echo "✅ Virtual environment activated"
else
    echo "⚠️  No virtual environment found"
    echo "   Creating new virtual environment..."
    python3 -m venv venv_agentic
    source venv_agentic/bin/activate
    echo "✅ New virtual environment created and activated"
fi

echo ""

# Install required packages
echo "📦 Installing required packages..."
pip install flask flask-cors requests

# Check if additional packages are needed
if ! python3 -c "import transformers" 2>/dev/null; then
    echo "🔧 Installing transformers for local LLM support..."
    pip install transformers torch sentence-transformers
fi

echo "✅ Package installation completed"
echo ""

# Check for configuration
echo "⚙️  Checking configuration..."
if [ -f "config.yaml" ]; then
    echo "✅ Found config.yaml"
else
    echo "⚠️  No config.yaml found, using defaults"
fi

echo ""

# Launch the agentic chatbot
echo "🚀 Launching Agentic Chatbot..."
echo "================================"
echo "🌐 Web Interface: http://localhost:5000"
echo "🔧 API Endpoints:"
echo "   POST /chat - Send message"
echo "   GET  /status - System status"
echo "   GET  /tools - Available tools"
echo "   GET  /session/<id> - Session info"
echo ""
echo "💡 Try these example commands:"
echo "   • 'Hello' (simple conversation)"
echo "   • 'Search for AI chatbot trends and analyze the results' (complex task)"
echo "   • 'List files in the current directory' (file operations)"
echo "   • 'What can you do?' (capabilities overview)"
echo ""
echo "Press Ctrl+C to stop the chatbot"
echo "================================"

# Change to core system directory and run
cd "core_system - main chatbot logic and services"
python3 agentic_chatbot.py
