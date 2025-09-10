#!/bin/bash

echo "🚀 Launching Ultra Architecture Diagram Server..."
echo "================================================"

# Check if Python is available
if ! command -v python3 &> /dev/null; then
    echo "❌ Python3 is not installed or not in PATH"
    echo "   Please install Python3 and try again"
    exit 1
fi

# Check if Flask is installed
if ! python3 -c "import flask" &> /dev/null; then
    echo "⚠️  Flask is not installed. Installing now..."
    pip3 install flask flask-cors
fi

# Check if the Python script exists
if [ ! -f "launch_ultra_architecture.py" ]; then
    echo "❌ launch_ultra_architecture.py not found in current directory"
    echo "   Please run this script from the directory containing the Python file"
    exit 1
fi

echo "✅ All requirements met!"
echo "🌐 Starting server on port 6005..."
echo "📊 Ultra Architecture Diagram will be available at: http://localhost:6005/ultra_arch.html"
echo ""

# Start the server
python3 launch_ultra_architecture.py
